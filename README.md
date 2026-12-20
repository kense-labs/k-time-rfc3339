# k-time-rfc3339

K0044 · 网络时间格式 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

解析公历日期、秒、最多 9 位小数及显式时区，返回 Unix 秒及纳秒。拒绝闰秒。

## 架构与安装

公开接口与实现位于 [`time_rfc3339.k`](time_rfc3339.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import time_rfc3339;`：

```sh
k add kense-labs/k-time-rfc3339 --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](time_rfc3339.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：1996..2003 年的 2 月日期 0..31，对照 1996、2000 两个闰年。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
