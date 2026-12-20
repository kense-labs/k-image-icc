# 有限域契约验证

- 实现提交 `eb694d8337653b723d5dee70e0c4b7517cf338fc`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K ICC v2/v4 色彩配置文件校验与 sRGB->XYZ 定点 3x3 矩阵色彩转换器，校验 acsp 签名、渲染意图(0..3)与色彩空间。
- [独立判据及枚举](model.k) 生成 40 个观察值，期望为真的有 4 个，为假的有 36 个。
- 输入边界为acsp 签名、渲染意图 0..4、色彩空间与 RGB 通道输入共 40 组 ICC 转换验证。
- 契约文件 SHA-256 为 `3501d4797d0fd5b67a790762e2a156cd8e22d580ab5f680cf914b386e2f3a569`。

## 结果

```text
states: 79 generated, 40 distinct, 0 left on queue, depth 2
actions (times enabled): Done=39 Evaluate=39
VERDICT: PASS
states: 81 generated, 41 distinct, 0 left on queue, depth 2
actions (times enabled): Done=40 Evaluate=40
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if req.intent < 0 || req.intent > 3 {` 改为 `    if req.intent < 0 || req.intent > 4 {` 后，第 19 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
