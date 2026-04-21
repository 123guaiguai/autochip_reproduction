#!/usr/bin/env python
"""Test script to verify mixed model configuration"""
import json
import sys
import os

# Add current directory to path
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

import config_handler as c

def test_exp4_config():
    """Test exp4 mixed model configuration"""
    print("=" * 60)
    print("Testing EXP4 Mixed Model Configuration")
    print("=" * 60)
    
    # Load config
    config_file = "config_exp4_mixed.json"
    if not os.path.exists(config_file):
        print(f"ERROR: Config file {config_file} not found!")
        return False
    
    try:
        config_values, mixed_model_config = c.load_config(config_file)
        
        print("\n1. General Configuration:")
        print(f"   - iterations: {config_values['iterations']}")
        print(f"   - num_candidates: {config_values['num_candidates']}")
        print(f"   - mixed-models: {config_values['mixed-models']}")
        
        print("\n2. Mixed Model Configuration:")
        for model_name, model_info in mixed_model_config.items():
            print(f"   - {model_name}:")
            print(f"       start_iteration: {model_info['start_iteration']}")
            print(f"       model_family: {model_info['model_family']}")
            print(f"       model_id: {model_info['model_id']}")
        
        # Validate configuration
        print("\n3. Validating Configuration...")
        max_iterations = config_values['iterations']
        validated_config = c.validate_mixed_model_config(mixed_model_config, max_iterations)
        
        print("   ✓ Configuration is valid!")
        
        # Check start_iteration values
        print("\n4. Iteration Schedule:")
        sorted_models = sorted(validated_config.values(), key=lambda x: x['start_iteration'])
        for model_name, model_info in validated_config.items():
            start_iter = model_info['start_iteration']
            end_iter = max_iterations if start_iter == max_iterations else (
                next((m['start_iteration'] for m in validated_config.values() 
                      if m['start_iteration'] > start_iter), max_iterations + 1) - 1
            )
            print(f"   - {model_name} ({model_info['model_id']}): iter {start_iter} to {end_iter}")
        
        # Verify the fix: strong model should start at iteration 5, not 4
        strong_model = validated_config.get('strong_model', {})
        if strong_model.get('start_iteration') == 5:
            print("\n✅ CORRECT: Strong model starts at iteration 5 (not 4)")
            print("   This means:")
            print("   - iter0-iter4: Use Qwen (基础模型)")
            print("   - iter5: Use gpt-4o-mini (强模型，仅在最后一次迭代)")
            return True
        else:
            print(f"\n❌ ERROR: Strong model starts at iteration {strong_model.get('start_iteration')}, expected 5")
            return False
            
    except Exception as e:
        print(f"\n❌ ERROR: {e}")
        import traceback
        traceback.print_exc()
        return False

if __name__ == "__main__":
    success = test_exp4_config()
    sys.exit(0 if success else 1)
