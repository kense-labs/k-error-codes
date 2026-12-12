# k-error-codes

K 语言的错误码注册库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

固定容量的唯一正整数错误码注册表，拒绝冲突且保留已有名称。

## 使用

```k
import error_codes from "kense-labs/k-error-codes@main";
```

[实际接口](error_codes.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为为 1..8 的任一预置码注册 0..9 的候选码。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
