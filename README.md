# k-time-rfc3339

K 语言的网络时间格式库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

解析公历日期、秒、最多 9 位小数及显式时区，返回 Unix 秒及纳秒。拒绝闰秒。

## 使用

```k
import time_rfc3339 from "kense-labs/k-time-rfc3339@main";
```

[实际接口](time_rfc3339.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为1996..2003 年的 2 月日期 0..31，对照 1996、2000 两个闰年。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
