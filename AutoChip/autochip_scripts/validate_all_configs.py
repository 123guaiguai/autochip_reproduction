#!/usr/bin/env python
"""Validate all experiment configurations"""
import sys
import os
import json

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import config_handler as c

def validate_config(config_file, expected_settings):
    """Validate a single configuration file"""
    print("\n" + "="*70)
    print("Validating: {}".format(config_file))
    print("="*70)
    
    if not os.path.exists(config_file):
        print("ERROR: File not found!")
        return False
    
    try:
        config_values, mixed_model_config = c.load_config(config_file)
        
        # Check general settings
        checks = []
        
        # Model family
        if not mixed_model_config:
            actual_family = config_values.get('model_family', '')
            expected_family = expected_settings.get('model_family', '')
            if actual_family == expected_family:
                checks.append(("Model Family", actual_family, "PASS"))
            else:
                checks.append(("Model Family", "{} (expected {})".format(actual_family, expected_family), "FAIL"))
        
        # Iterations
        actual_iter = config_values.get('iterations', 0)
        expected_iter = expected_settings.get('iterations', 0)
        if actual_iter == expected_iter:
            checks.append(("Iterations", str(actual_iter), "PASS"))
        else:
            checks.append(("Iterations", "{} (expected {})".format(actual_iter, expected_iter), "FAIL"))
        
        # Candidates
        actual_cand = config_values.get('num_candidates', 0)
        expected_cand = expected_settings.get('num_candidates', 0)
        if actual_cand == expected_cand:
            checks.append(("Candidates", str(actual_cand), "PASS"))
        else:
            checks.append(("Candidates", "{} (expected {})".format(actual_cand, expected_cand), "FAIL"))
        
        # Mixed models flag
        actual_mixed = config_values.get('mixed-models', False)
        expected_mixed = expected_settings.get('mixed-models', False)
        if actual_mixed == expected_mixed:
            checks.append(("Mixed Models", str(actual_mixed), "PASS"))
        else:
            checks.append(("Mixed Models", "{} (expected {})".format(actual_mixed, expected_mixed), "FAIL"))
        
        # Print results
        for check_name, value, status in checks:
            symbol = "PASS" if status == "PASS" else "FAIL"
            icon = "OK" if status == "PASS" else "ERROR"
            print("  [{:<5}] {:<20} : {}".format(icon, check_name, value))
        
        # Validate mixed model config if applicable
        if mixed_model_config and expected_settings.get('mixed-models'):
            print("\n  Mixed Model Schedule:")
            validated = c.validate_mixed_model_config(mixed_model_config, config_values['iterations'])
            for model_name, model_info in sorted(validated.items(), key=lambda x: x[1]['start_iteration']):
                start_iter = model_info['start_iteration']
                model_id = model_info['model_id']
                print("    - iter{}+: {} ({})".format(start_iter, model_name, model_id))
            
            # Check strong model start iteration
            strong_model = validated.get('strong_model', {})
            if strong_model.get('start_iteration') == 5:
                print("  [OK   ] Strong model starts at iter 5 (correct)")
            else:
                print("  [ERROR] Strong model starts at iter {} (expected 5)".format(
                    strong_model.get('start_iteration')))
                return False
        
        # Overall result
        all_pass = all(status == "PASS" for _, _, status in checks)
        if all_pass:
            print("\n  RESULT: ALL CHECKS PASSED")
            return True
        else:
            print("\n  RESULT: SOME CHECKS FAILED")
            return False
            
    except Exception as e:
        print("  ERROR: {}".format(e))
        import traceback
        traceback.print_exc()
        return False

def main():
    """Main validation function"""
    print("="*70)
    print("AutoChip Experiment Configuration Validation")
    print("="*70)
    
    configs = {
        "config_exp1_baseline.json": {
            "model_family": "SiliconFlow",
            "iterations": 1,
            "num_candidates": 1,
            "mixed-models": False
        },
        "config_exp2_iter5_cand1.json": {
            "model_family": "SiliconFlow",
            "iterations": 5,
            "num_candidates": 1,
            "mixed-models": False
        },
        "config_exp3_iter5_cand3.json": {
            "model_family": "SiliconFlow",
            "iterations": 5,
            "num_candidates": 3,
            "mixed-models": False
        },
        "config_exp4_mixed.json": {
            "iterations": 5,
            "num_candidates": 3,
            "mixed-models": True
        }
    }
    
    results = {}
    for config_file, expected in configs.items():
        results[config_file] = validate_config(config_file, expected)
    
    # Summary
    print("\n" + "="*70)
    print("VALIDATION SUMMARY")
    print("="*70)
    
    all_passed = True
    for config_file, passed in results.items():
        status = "PASS" if passed else "FAIL"
        icon = "OK" if passed else "ERROR"
        print("  [{:<5}] {}".format(icon, config_file))
        if not passed:
            all_passed = False
    
    print("="*70)
    if all_passed:
        print("OVERALL RESULT: ALL CONFIGURATIONS VALID")
        return 0
    else:
        print("OVERALL RESULT: SOME CONFIGURATIONS INVALID")
        return 1

if __name__ == "__main__":
    sys.exit(main())
