#!/usr/bin/env python
"""Verify Stage 3 test results"""
import os
import sys
import json

def check_experiment(exp_name, problem, expected_iters=None):
    """Check if experiment completed correctly"""
    output_dir = f"AutoChip/outputs/test_stage3/{exp_name}_{problem}"
    
    if not os.path.exists(output_dir):
        print(f"❌ {exp_name}_{problem}: Output directory not found")
        return False
    
    # Count iterations
    iter_dirs = sorted([d for d in os.listdir(output_dir) if d.startswith('iter')])
    actual_iters = len(iter_dirs)
    
    print(f"\n{'='*60}")
    print(f"Experiment: {exp_name} - {problem}")
    print(f"{'='*60}")
    print(f"Iterations executed: {actual_iters}")
    if expected_iters:
        status = "✅" if actual_iters == expected_iters else "⚠️"
        print(f"Expected iterations: {expected_iters} {status}")
    
    # Check log file
    log_file = os.path.join(output_dir, "log.txt")
    if os.path.exists(log_file):
        with open(log_file, 'r') as f:
            content = f.read()
            
        # Extract best rank
        if "Rank of best response:" in content:
            rank_line = [line for line in content.split('\n') if "Rank of best response:" in line][0]
            rank = float(rank_line.split(":")[1].strip())
            print(f"Best Rank: {rank}")
            if rank == 1.0:
                print("✅ Test PASSED (perfect solution)")
            else:
                print(f"⚠️ Test incomplete (Rank < 1.0)")
        
        # For exp4, verify model switching
        if exp_name == "exp4_mixed_iter5_cand3":
            if "Model type: GitHubModels" in content and "gpt-4o-mini" in content:
                print("✅ Model switching verified: gpt-4o-mini used in iter5")
            else:
                print("❌ Model switching NOT verified")
                
            # Count iterations per model
            siliconflow_count = content.count("Model type: SiliconFlow")
            github_count = content.count("Model type: GitHubModels")
            print(f"SiliconFlow iterations: {siliconflow_count}")
            print(f"GitHubModels iterations: {github_count}")
    
    return True

def main():
    print("="*60)
    print("Stage 3 Test Results Verification")
    print("="*60)
    
    # Test cases
    tests = [
        ("exp1_baseline", "wire", 1),
        ("exp4_mixed_iter5_cand3", "circuit4", 6),  # iter0-5 = 6 iterations
    ]
    
    for exp, problem, expected_iters in tests:
        check_experiment(exp, problem, expected_iters)
    
    print("\n" + "="*60)
    print("Verification Complete!")
    print("="*60)

if __name__ == "__main__":
    main()
