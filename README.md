# k-datafile-jsonld

K1935 · 链接数据展开 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

JSON-LD 链接数据文档展开校验器，检查 @context 与 @id 必填键并统计展开后的语义属性节点数。

## 架构与安装

根门面 [`datafile_jsonld.k`](datafile_jsonld.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import datafile_jsonld;`：

```sh
k add kense-labs/k-datafile-jsonld --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](datafile_jsonld.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：包含/缺失 @context/@id 与非法空文档共 16 组 JSON-LD 展开验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
