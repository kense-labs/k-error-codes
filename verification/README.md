# 有限域契约验证

- 实现提交 `2b6c604a8dc41e2987bce473f2c47b73808f9bce`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为固定容量的唯一正整数错误码注册表，拒绝冲突且保留已有名称。
- [独立判据及枚举](model.k) 生成 82 个观察值，期望为真的有 66 个，为假的有 16 个。
- 输入边界为为 1..8 的任一预置码注册 0..9 的候选码。
- 契约文件 SHA-256 为 `5ecaef49da26ef63aa8c4fda492ec64f0f889a01035e48622c0a77ca47e58de1`。

## 结果

```text
states: 163 generated, 82 distinct, 0 left on queue, depth 2
actions (times enabled): Done=81 Evaluate=81
VERDICT: PASS
states: 165 generated, 83 distinct, 0 left on queue, depth 2
actions (times enabled): Done=82 Evaluate=82
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if id <= 0 || name.len == 0 || name.len > 80 || r.n >= 64 || contains(r, id) { return false; }` 改为 `if id < 0 || name.len == 0 || name.len > 80 || r.n >= 64 || contains(r, id) { return false; }` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
