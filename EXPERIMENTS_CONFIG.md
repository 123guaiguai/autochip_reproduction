# AutoChip 实验配置总览

## 📊 四组消融实验设计

### 实验目的
通过控制变量法，系统评估不同因素对Verilog代码生成质量的影响：
1. **迭代次数** (Iterations): 增加反馈循环次数是否提升通过率？
2. **候选数量** (Candidates): 每次生成多个候选并择优是否有效？
3. **混合模型** (Mixed Models): 在关键迭代使用强模型是否能突破瓶颈？

---

## 🔧 实验配置详情

### Exp1: Baseline（基线实验）
**配置文件**: `AutoChip/autochip_scripts/config_exp1_baseline.json`

| 参数 | 值 | 说明 |
|------|-----|------|
| Model | Qwen/Qwen2.5-72B-Instruct | 基础模型 |
| Iterations | 1 | 单次生成，无迭代优化 |
| Candidates | 1 | 单个候选 |
| Mixed Models | false | 不使用混合模型 |

**目的**: 建立性能基线，评估单次生成的能力上限。

---

### Exp2: Increased Iterations（增加迭代次数）
**配置文件**: `AutoChip/autochip_scripts/config_exp2_iter5_cand1.json`

| 参数 | 值 | 说明 |
|------|-----|------|
| Model | Qwen/Qwen2.5-72B-Instruct | 基础模型 |
| Iterations | 5 | 最多5次迭代优化 |
| Candidates | 1 | 单个候选 |
| Mixed Models | false | 不使用混合模型 |

**目的**: 验证增加迭代次数（反馈循环）是否能通过编译器/仿真器反馈提升代码质量。

**假设**: 相比Exp1，通过率应显著提升，证明迭代优化的有效性。

---

### Exp3: Increased Candidates（增加候选数量）
**配置文件**: `AutoChip/autochip_scripts/config_exp3_iter5_cand3.json`

| 参数 | 值 | 说明 |
|------|-----|------|
| Model | Qwen/Qwen2.5-72B-Instruct | 基础模型 |
| Iterations | 5 | 最多5次迭代优化 |
| Candidates | 3 | 每次生成3个候选，择优继续 |
| Mixed Models | false | 不使用混合模型 |

**目的**: 验证增加候选数量（探索多样性）是否能找到更优解。

**假设**: 相比Exp2，通过率进一步提升，证明候选多样性的价值。

---

### Exp4: Mixed Models（混合模型策略）
**配置文件**: `AutoChip/autochip_scripts/config_exp4_mixed.json`

| 参数 | 值 | 说明 |
|------|-----|------|
| Base Model | Qwen/Qwen2.5-72B-Instruct | 基础模型（iter0-4） |
| Strong Model | gpt-4o-mini | 强模型（iter5） |
| Iterations | 5 | 最多5次迭代优化 |
| Candidates | 3 | 每次生成3个候选 |
| Mixed Models | true | 启用混合模型 |

**混合模型调度**:
```json
{
  "qwen_base": {
    "start_iteration": 0,      // iter0-4 使用Qwen
    "model_family": "SiliconFlow",
    "model_id": "Qwen/Qwen2.5-72B-Instruct"
  },
  "strong_model": {
    "start_iteration": 5,      // ✅ 仅在iter5使用gpt-4o-mini
    "model_family": "GitHubModels",
    "model_id": "gpt-4o-mini"
  }
}
```

**目的**: 验证在最后一次迭代使用强模型是否能突破基础模型的瓶颈。

**假设**: 
- 相比Exp3，通过率进一步提升
- 成本效益最优：大部分迭代使用廉价模型，仅关键时刻调用强模型
- **提前退出机制**: 若iter0-4获得Rank=1.0，不会触发iter5，节省API成本

---

## 📈 预期结果对比

| 实验 | 模型策略 | Iter | Cand | 预期通过率 | 相对成本 |
|------|---------|------|------|-----------|---------|
| Exp1 | Qwen | 1 | 1 | ~58% | 1x (基线) |
| Exp2 | Qwen | 5 | 1 | ~60% | 5x |
| Exp3 | Qwen | 5 | 3 | ~74% | 15x |
| Exp4 | Qwen + gpt-4o-mini | 5 | 3 | ~74%+ | 15x + 少量强模型调用 |

**注**: 实际通过率取决于题目难度和模型能力。Exp4的优势在于处理Exp3失败的难题。

---

## 🚀 运行实验

### 前置准备
1. **激活虚拟环境**:
   ```bash
   conda activate autochip
   ```

2. **清理网络代理** (如遇连接问题):
   ```bash
   unset http_proxy https_proxy all_proxy HTTP_PROXY HTTPS_PROXY ALL_PROXY
   ```

3. **确认API密钥**:
   - 检查 `api_config.json` 中的密钥是否正确
   - 或设置环境变量:
     ```bash
     export SILICONFLOW_API_KEY="your-key-here"
     export GITHUB_MODELS_API_KEY="your-key-here"
     ```

### 运行单个实验
```bash
cd AutoChip/autochip_scripts

# Exp1: Baseline
python run_experiments.py --config config_exp1_baseline.json --problems wire,andgate,notgate

# Exp2: Increased Iterations
python run_experiments.py --config config_exp2_iter5_cand1.json --problems wire,andgate,notgate

# Exp3: Increased Candidates
python run_experiments.py --config config_exp3_iter5_cand3.json --problems wire,andgate,notgate

# Exp4: Mixed Models
python run_experiments.py --config config_exp4_mixed.json --problems wire,andgate,notgate
```

### 运行完整实验（50题）
```bash
# 移除 --problems 参数即可运行全部题目
python run_experiments.py --config config_exp1_baseline.json
python run_experiments.py --config config_exp2_iter5_cand1.json
python run_experiments.py --config config_exp3_iter5_cand3.json
python run_experiments.py --config config_exp4_mixed.json
```

### 监控进度
```bash
# 实时监控进度日志
tail -f outputs/exp1_baseline/progress.log

# 查看已完成题目的统计
cat outputs/exp1_baseline/summary_report.md
```

---

## 📁 输出目录结构

```
AutoChip/outputs/
├── exp1_baseline/
│   ├── wire/
│   │   ├── iter0/
│   │   │   └── response0/
│   │   │       ├── top_module.sv
│   │   │       └── result_log.txt
│   │   └── result_log.txt
│   ├── andgate/
│   │   └── ...
│   ├── progress.log
│   └── summary_report.md
├── exp2_iter5_cand1/
│   └── ...
├── exp3_iter5_cand3/
│   └── ...
└── exp4_mixed_iter5_cand3/
    └── ...
```

---

## ⚠️ 注意事项

1. **断点续传**: 脚本会自动跳过已有完整结果的题目，可安全中断后恢复
2. **提前退出**: 若某题在中间迭代获得Rank=1.0，将停止后续迭代，节省成本
3. **Exp4特性**: 
   - iter0-4使用Qwen（快速、经济）
   - 仅当iter0-4未达完美时，iter5才调用gpt-4o-mini
   - gpt-4o-mini支持原生并行生成（num_candidates=3），无需循环调用
4. **成本控制**: Exp4的强模型调用次数 ≈ 失败题目数，远小于总题目数

---

## 🔍 结果分析要点

1. **Exp1 vs Exp2**: 迭代优化的贡献度
2. **Exp2 vs Exp3**: 候选多样性的价值
3. **Exp3 vs Exp4**: 混合模型策略的有效性
4. **失败题目分析**: 哪些题目即使多次迭代仍无法通过？原因是什么？

---

**最后更新**: 2026-04-21  
**配置版本**: v2.0 (使用Qwen + gpt-4o-mini)
