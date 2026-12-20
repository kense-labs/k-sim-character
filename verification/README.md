# 有限域契约验证

- 实现提交 `8ee1a57f0dc2bd522b874e8b29f99c3ac02b4786`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 角色运动学移动控制器，执行最大爬坡角与台阶跨越高度判定，超坡角时阻止爬升并保持贴地。
- [独立判据及枚举](model.k) 生成 8 个观察值，期望为真的有 4 个，为假的有 4 个。
- 输入边界为地面坡角(0..90°)、最大爬坡角、台阶高度与最大跨步高共 24 组角色控制验证。
- 契约文件 SHA-256 为 `03665c800a4e06bf7cd7c836a21120436decc4f88e246342bd829e9598a88c92`。

## 结果

```text
states: 15 generated, 8 distinct, 0 left on queue, depth 2
actions (times enabled): Done=7 Evaluate=7
VERDICT: PASS
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let blocked = (req.slope_deg > req.max_slope_deg) || (req.step_height > req.max_step_height);` 改为 `    let blocked = req.step_height > req.max_step_height;` 后，第 4 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
