#!/usr/bin/env python
"""
AutoChip Batch Experiment Runner
Supports 4 ablation experiments with parameterized interfaces.
Reads problems list from JSON file and supports resuming from checkpoints.
"""
import os
import sys
import json
import argparse
import subprocess
import time
from datetime import datetime

# Add current directory to path
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))


def load_problems_list(problems_file=None):
    """Load problems list from JSON file"""
    if problems_file is None:
        script_dir = os.path.dirname(os.path.abspath(__file__))
        project_root = os.path.dirname(script_dir)
        problems_file = os.path.join(project_root, "problems_list.json")
    
    if not os.path.exists(problems_file):
        raise FileNotFoundError(f"Problems list file not found: {problems_file}")
    
    with open(problems_file, 'r', encoding='utf-8') as f:
        data = json.load(f)
    
    return data.get("problems", [])


def load_api_config(config_file=None):
    """Load API configuration from JSON file"""
    if config_file is None:
        script_dir = os.path.dirname(os.path.abspath(__file__))
        project_root = os.path.dirname(script_dir)
        config_file = os.path.join(project_root, "api_config.json")
    
    if not os.path.exists(config_file):
        raise FileNotFoundError(f"API config file not found: {config_file}")
    
    with open(config_file, 'r', encoding='utf-8') as f:
        config = json.load(f)
    
    return config


def setup_environment(api_config):
    """Setup environment variables from API config"""
    # Set SiliconFlow API key
    if 'siliconflow' in api_config:
        os.environ['SILICONFLOW_API_KEY'] = api_config['siliconflow']['api_key']
    
    # Set GitHub Models API key
    if 'github_models' in api_config:
        os.environ['GITHUB_MODELS_API_KEY'] = api_config['github_models']['api_key']
    
    # Clear proxy environment variables
    for var in ['http_proxy', 'https_proxy', 'all_proxy', 
                'HTTP_PROXY', 'HTTPS_PROXY', 'ALL_PROXY']:
        os.environ.pop(var, None)


def get_problem_paths(problem_name, base_dir=None):
    """Get prompt and testbench paths for a problem"""
    if base_dir is None:
        script_dir = os.path.dirname(os.path.abspath(__file__))
        base_dir = os.path.join(os.path.dirname(script_dir), "verilogeval_prompts_tbs", 
                               "ve_testbenches_human")
    
    problem_dir = os.path.join(base_dir, problem_name)
    prompt_file = os.path.join(problem_dir, f"{problem_name}.sv")
    testbench_file = os.path.join(problem_dir, f"{problem_name}_tb.sv")
    
    if not os.path.exists(prompt_file):
        raise FileNotFoundError(f"Prompt file not found: {prompt_file}")
    if not os.path.exists(testbench_file):
        raise FileNotFoundError(f"Testbench file not found: {testbench_file}")
    
    return prompt_file, testbench_file


def check_checkpoint(output_dir, problem_name, max_iterations):
    """Check if a problem has been completed (has result_log.txt with final rank)"""
    result_log = os.path.join(output_dir, problem_name, "result_log.txt")
    
    if not os.path.exists(result_log):
        return False
    
    # Check if the log contains completion information
    try:
        with open(result_log, 'r') as f:
            content = f.read()
            if "Best ranked response" in content and "Rank of best response" in content:
                return True
    except:
        pass
    
    return False


def run_single_problem(problem_name, config_file, output_dir, verbose=False):
    """Run generate_verilog.py for a single problem"""
    script_dir = os.path.dirname(os.path.abspath(__file__))
    generate_script = os.path.join(script_dir, "generate_verilog.py")
    
    prompt_file, testbench_file = get_problem_paths(problem_name)
    
    cmd = [
        sys.executable, generate_script,
        "-c", config_file,
        "-p", prompt_file,
        "-n", "top_module",
        "-t", testbench_file,
        "-o", os.path.join(output_dir, problem_name)
    ]
    
    if verbose:
        print(f"  Running: {' '.join(cmd)}")
    
    try:
        result = subprocess.run(
            cmd,
            cwd=script_dir,
            capture_output=True,
            text=True,
            timeout=3600  # 1 hour timeout per problem
        )
        
        if result.returncode != 0:
            print(f"  ❌ Error (return code {result.returncode})")
            if verbose and result.stderr:
                print(f"     stderr: {result.stderr[:500]}")
            return False
        
        return True
        
    except subprocess.TimeoutExpired:
        print(f"  ⏱️  Timeout after 1 hour")
        return False
    except Exception as e:
        print(f"  ❌ Exception: {e}")
        return False


def run_experiment(exp_name, exp_config, problems, output_base_dir, 
                   resume=True, verbose=False, specific_problems=None):
    """Run a complete experiment across multiple problems"""
    
    # Create experiment output directory
    exp_output_dir = os.path.join(output_base_dir, exp_name)
    os.makedirs(exp_output_dir, exist_ok=True)
    
    # Filter problems if specific ones are requested
    if specific_problems:
        problems_to_run = [p for p in problems if p in specific_problems]
        print(f"\n📋 Running on {len(problems_to_run)} specific problems: {specific_problems}")
    else:
        problems_to_run = problems
        print(f"\n📋 Running on all {len(problems_to_run)} problems")
    
    # Load API config and setup environment
    api_config = load_api_config()
    setup_environment(api_config)
    
    # Create experiment config file
    script_dir = os.path.dirname(os.path.abspath(__file__))
    exp_config_file = os.path.join(script_dir, f"config_{exp_name}.json")
    
    with open(exp_config_file, 'w', encoding='utf-8') as f:
        json.dump(exp_config, f, indent=2)
    
    print(f"\n🔧 Experiment: {exp_name}")
    print(f"   Config: {exp_config_file}")
    print(f"   Output: {exp_output_dir}")
    print(f"   Iterations: {exp_config['general']['iterations']}")
    print(f"   Candidates: {exp_config['general']['num_candidates']}")
    print(f"   Mixed models: {exp_config['general'].get('mixed-models', False)}")
    
    # Progress tracking
    progress_log = os.path.join(exp_output_dir, "progress.log")
    start_time = time.time()
    completed = 0
    failed = 0
    skipped = 0
    
    for idx, problem in enumerate(problems_to_run, 1):
        print(f"\n[{idx}/{len(problems_to_run)}] Processing: {problem}")
        
        # Check checkpoint
        if resume and check_checkpoint(exp_output_dir, problem, 
                                       exp_config['general']['iterations']):
            print(f"  ⏭️  Skipping (already completed)")
            skipped += 1
            continue
        
        # Run the problem
        success = run_single_problem(problem, exp_config_file, exp_output_dir, verbose)
        
        if success:
            completed += 1
            print(f"  ✅ Completed")
        else:
            failed += 1
            print(f"  ❌ Failed")
        
        # Update progress log
        elapsed = time.time() - start_time
        avg_time = elapsed / (completed + failed + skipped) if (completed + failed + skipped) > 0 else 0
        remaining = (len(problems_to_run) - idx) * avg_time
        
        with open(progress_log, 'a') as f:
            f.write(f"[{datetime.now().strftime('%Y-%m-%d %H:%M:%S')}] "
                   f"{problem}: {'SUCCESS' if success else 'FAILED'} | "
                   f"Completed: {completed}, Failed: {failed}, Skipped: {skipped} | "
                   f"Elapsed: {elapsed:.1f}s, ETA: {remaining:.1f}s\n")
    
    # Summary
    total_time = time.time() - start_time
    print(f"\n{'='*60}")
    print(f"📊 Experiment Summary: {exp_name}")
    print(f"{'='*60}")
    print(f"   Total problems: {len(problems_to_run)}")
    print(f"   Completed: {completed}")
    print(f"   Failed: {failed}")
    print(f"   Skipped: {skipped}")
    print(f"   Total time: {total_time:.1f}s ({total_time/60:.1f} min)")
    print(f"{'='*60}\n")
    
    return completed, failed, skipped


def create_exp_configs():
    """Create configurations for 4 ablation experiments"""
    
    configs = {}
    
    # EXP1: Baseline (Iter=1, Cand=1, Single model)
    configs['exp1_baseline'] = {
        "general": {
            "model_family": "GitHubModels",
            "model_id": "gpt-4o-mini",
            "num_candidates": 1,
            "iterations": 1,
            "mixed-models": False
        }
    }
    
    # EXP2: Increased iterations (Iter=5, Cand=1, Single model)
    configs['exp2_iter5_cand1'] = {
        "general": {
            "model_family": "GitHubModels",
            "model_id": "gpt-4o-mini",
            "num_candidates": 1,
            "iterations": 5,
            "mixed-models": False
        }
    }
    
    # EXP3: Increased candidates (Iter=5, Cand=3, Single model)
    configs['exp3_iter5_cand3'] = {
        "general": {
            "model_family": "GitHubModels",
            "model_id": "gpt-4o-mini",
            "num_candidates": 3,
            "iterations": 5,
            "mixed-models": False
        }
    }
    
    # EXP4: Mixed models (Iter=5, Cand=3, Qwen + gpt-4o-mini)
    configs['exp4_mixed_iter5_cand3'] = {
        "general": {
            "model_family": "",
            "model_id": "",
            "num_candidates": 3,
            "iterations": 5,
            "mixed-models": True
        },
        "mixed-models": {
            "qwen_base": {
                "start_iteration": 0,
                "model_family": "SiliconFlow",
                "model_id": "Qwen/Qwen2.5-72B-Instruct"
            },
            "strong_model": {
                "start_iteration": 5,
                "model_family": "GitHubModels",
                "model_id": "gpt-4o-mini"
            }
        }
    }
    
    return configs


def main():
    parser = argparse.ArgumentParser(
        description='AutoChip Batch Experiment Runner',
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
Examples:
  # Run all experiments on all problems
  python run_experiments.py --all
  
  # Run specific experiment on specific problems
  python run_experiments.py --exp exp1_baseline --problems wire,andgate,gates
  
  # Run small-scale validation (first 3 problems)
  python run_experiments.py --exp exp1_baseline --problems wire,andgate,gates --verbose
  
  # Resume interrupted experiment
  python run_experiments.py --exp exp4_mixed_iter5_cand3 --resume
        """
    )
    
    parser.add_argument('--all', action='store_true', 
                       help='Run all 4 experiments')
    parser.add_argument('--exp', type=str, default=None,
                       help='Run specific experiment (exp1_baseline, exp2_iter5_cand1, etc.)')
    parser.add_argument('--problems', type=str, default=None,
                       help='Comma-separated list of problems to run')
    parser.add_argument('--output-dir', type=str, default=None,
                       help='Output directory (default: ../outputs)')
    parser.add_argument('--no-resume', action='store_true',
                       help='Do not resume from checkpoints (re-run all)')
    parser.add_argument('--verbose', action='store_true',
                       help='Verbose output')
    
    args = parser.parse_args()
    
    # Load problems list
    problems = load_problems_list()
    print(f"✅ Loaded {len(problems)} problems from problems_list.json")
    
    # Determine output directory
    if args.output_dir:
        output_base_dir = args.output_dir
    else:
        script_dir = os.path.dirname(os.path.abspath(__file__))
        output_base_dir = os.path.join(os.path.dirname(script_dir), "outputs")
    
    os.makedirs(output_base_dir, exist_ok=True)
    print(f"📁 Output directory: {output_base_dir}")
    
    # Parse specific problems
    specific_problems = None
    if args.problems:
        specific_problems = [p.strip() for p in args.problems.split(',')]
        print(f"🎯 Target problems: {specific_problems}")
    
    # Get experiment configurations
    all_configs = create_exp_configs()
    
    # Determine which experiments to run
    experiments_to_run = []
    if args.all:
        experiments_to_run = list(all_configs.keys())
    elif args.exp:
        if args.exp not in all_configs:
            print(f"❌ Unknown experiment: {args.exp}")
            print(f"   Available: {', '.join(all_configs.keys())}")
            sys.exit(1)
        experiments_to_run = [args.exp]
    else:
        print("❌ Please specify --all or --exp <experiment_name>")
        parser.print_help()
        sys.exit(1)
    
    # Run experiments
    resume = not args.no_resume
    
    for exp_name in experiments_to_run:
        exp_config = all_configs[exp_name]
        
        try:
            run_experiment(
                exp_name=exp_name,
                exp_config=exp_config,
                problems=problems,
                output_base_dir=output_base_dir,
                resume=resume,
                verbose=args.verbose,
                specific_problems=specific_problems
            )
        except Exception as e:
            print(f"\n❌ Experiment {exp_name} failed with error: {e}")
            import traceback
            traceback.print_exc()
            continue
    
    print("\n🎉 All experiments completed!")


if __name__ == "__main__":
    main()
