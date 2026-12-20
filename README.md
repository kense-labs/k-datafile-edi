# k-datafile-edi

K1937 · 电子业务单据 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

X12 EDI 电子业务单据段解析器，按 "~" 切分交换段并严格校验 ISA 信封起止 (ISA...IEA) 与段计数，截断时报告最后有效段。

## 架构与安装

根门面 [`datafile_edi.k`](datafile_edi.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import datafile_edi;`：

```sh
k add kense-labs/k-datafile-edi --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](datafile_edi.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：合法 X12 信封、缺失 ISA/IEA 与无终止符截断共 16 组 EDI 解析验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
