#!/bin/bash
# Stage 3: Small-scale functional testing

set -e

echo "=========================================="
echo "Stage 3: Small-scale Functional Testing"
echo "=========================================="
echo ""

# Activate conda environment
source ~/miniconda3/etc/profile.d/conda.sh
conda activate autochip

# Clean proxy settings
unset http_proxy https_proxy all_proxy HTTP_PROXY HTTPS_PROXY ALL_PROXY

cd AutoChip/autochip_scripts

# Define test problems
SIMPLE_PROBLEMS="wire andgate notgate"
COMPLEX_PROBLEMS="circuit4 timer"

echo "📋 Test Problems:"
echo "   Simple: $SIMPLE_PROBLEMS"
echo "   Complex (for exp4): $COMPLEX_PROBLEMS"
echo ""

# Function to run single experiment
run_experiment() {
    local exp_name=$1
    local config_file=$2
    local problem=$3
    
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "Running: $exp_name - $problem"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    
    # Check if already completed
    if [ -f "../outputs/${exp_name}/${problem}/result_log.txt" ]; then
        echo "⚠️  Already completed, skipping..."
        return 0
    fi
    
    # Get prompt and testbench paths
    local prompt_file="../verilogeval_prompts_tbs/ve_testbenches_human/${problem}/${problem}.sv"
    local tb_file="../verilogeval_prompts_tbs/ve_testbenches_human/${problem}/${problem}_tb.sv"
    
    if [ ! -f "$prompt_file" ] || [ ! -f "$tb_file" ]; then
        echo "❌ Missing prompt or testbench files for $problem"
        return 1
    fi
    
    # Run the experiment
    python generate_verilog.py \
        --config "$config_file" \
        --prompt "$prompt_file" \
        --name "top_module" \
        --testbench "$tb_file" \
        --outdir "../outputs/${exp_name}/${problem}" \
        --log "log.txt"
    
    echo "✅ Completed: $exp_name - $problem"
    echo ""
}

# Test exp1_baseline on simple problems
echo "🧪 Testing exp1_baseline (Iter=1, Cand=1)..."
for problem in $SIMPLE_PROBLEMS; do
    run_experiment "exp1_baseline" "config_exp1.json" "$problem"
done

# Test exp2_iter5_cand1 on simple problems
echo "🧪 Testing exp2_iter5_cand1 (Iter=5, Cand=1)..."
for problem in $SIMPLE_PROBLEMS; do
    run_experiment "exp2_iter5_cand1" "config_exp2.json" "$problem"
done

# Test exp3_iter5_cand3 on simple problems
echo "🧪 Testing exp3_iter5_cand3 (Iter=5, Cand=3)..."
for problem in $SIMPLE_PROBLEMS; do
    run_experiment "exp3_iter5_cand3" "config_exp3.json" "$problem"
done

# Test exp4_mixed on complex problems (to verify model switching)
echo "🧪 Testing exp4_mixed_iter5_cand3 on complex problems..."
for problem in $COMPLEX_PROBLEMS; do
    run_experiment "exp4_mixed_iter5_cand3" "config_exp4_mixed.json" "$problem"
done

echo ""
echo "=========================================="
echo "✅ All tests completed!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Check result_log.txt files for correctness"
echo "2. Verify iteration counts match expectations"
echo "3. For exp4, verify iter5 uses gpt-4o-mini"
