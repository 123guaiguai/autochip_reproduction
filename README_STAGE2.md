# AutoChip 阶段2完成说明

## 📌 当前状态

✅ **阶段2已完成**：实验配置与模型支持全部就绪

- ✅ 新增SiliconFlow和GitHubModels模型类
- ✅ 创建4组实验配置文件
- ✅ 修复混合模型配置（start_iteration: 5）
- ✅ 优化依赖导入（解决循环依赖）
- ✅ 所有配置验证通过

## 🚀 快速开始

### 1. 环境准备

```bash
# 激活虚拟环境
conda activate autochip

# 清理网络代理（如遇连接问题）
unset http_proxy https_proxy all_proxy HTTP_PROXY HTTPS_PROXY ALL_PROXY

# 进入脚本目录
cd AutoChip/autochip_scripts
```

### 2. 验证配置

```bash
# 运行配置验证脚本
python validate_all_configs.py
```

预期输出：
```
OVERALL RESULT: ALL CONFIGURATIONS VALID
```

### 3. 小规模测试

```bash
# 测试exp1基线（3道简单题）
python run_experiments.py \
  --config config_exp1_baseline.json \
  --problems wire,andgate,notgate

# 测试exp4混合模型
python run_experiments.py \
  --config config_exp4_mixed.json \
  --problems wire,andgate,notgate
```

### 4. 监控进度

```bash
# 新开一个终端，实时监控
tail -f outputs/exp1_baseline/progress.log
```

## 📊 实验配置总览

| 实验 | 配置文件 | 模型策略 | Iter | Cand |
|------|---------|---------|------|------|
| Exp1 | config_exp1_baseline.json | Qwen | 1 | 1 |
| Exp2 | config_exp2_iter5_cand1.json | Qwen | 5 | 1 |
| Exp3 | config_exp3_iter5_cand3.json | Qwen | 5 | 3 |
| Exp4 | config_exp4_mixed.json | Qwen + gpt-4o-mini | 5 | 3 |

## 🔧 关键特性

### Exp4混合模型调度
- **iter0-4**: 使用Qwen/Qwen2.5-72B-Instruct（基础模型）
- **iter5**: 使用gpt-4o-mini（强模型）
- **提前退出**: 若iter0-4获得Rank=1.0，不会触发iter5

### 模型能力对比
- **SiliconFlow (Qwen)**: 
  - 需要循环调用生成多个候选
  - 成本较低，速度快
  
- **GitHubModels (gpt-4o-mini)**:
  - 原生支持并行生成（num_candidates > 1）
  - 性能更强，适合关键时刻调用

## ⚠️ 注意事项

1. **必须使用autochip虚拟环境**
   ```bash
   conda run --no-capture-output -n autochip python <script.py>
   ```

2. **API密钥配置**
   - 检查 `api_config.json` 中的密钥是否正确
   - 或设置环境变量：
     ```bash
     export SILICONFLOW_API_KEY="your-key"
     export GITHUB_MODELS_API_KEY="your-key"
     ```

3. **断点续传**
   - 脚本会自动跳过已有结果的题目
   - 可安全中断后恢复运行

4. **成本控制**
   - Exp4仅在必要时调用gpt-4o-mini
   - 大部分题目在iter0-4即可完成

## 📁 重要文件

### 配置文件
- `config_exp1_baseline.json` - Exp1配置
- `config_exp2_iter5_cand1.json` - Exp2配置
- `config_exp3_iter5_cand3.json` - Exp3配置
- `config_exp4_mixed.json` - Exp4配置（混合模型）

### 核心代码
- `languagemodels.py` - 模型接口（含SiliconFlow和GitHubModels）
- `verilog_handling.py` - Verilog编译和仿真
- `run_experiments.py` - 批量实验入口

### 文档
- `EXPERIMENTS_CONFIG.md` - 详细实验配置说明
- `STAGE2_FINAL_SUMMARY.md` - 阶段2完成总结
- `validate_all_configs.py` - 配置验证工具

## 🔍 下一步

**阶段3**: 运行小规模功能测试
- 选择3-5道简单题目
- 分别运行4组实验
- 验证模型切换和迭代逻辑
- 确认结果保存正确

---

**最后更新**: 2026-04-21  
**状态**: ✅ 阶段2完成，准备进入阶段3
