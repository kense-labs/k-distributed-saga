# k-distributed-saga

K0795 · 补偿事务编排 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Saga 补偿事务编排器，顺序执行步骤并在任一步失败时严格逆序补偿已提交前缀，保证最终净副作用清零。

## 架构与安装

根门面 [`distributed_saga.k`](distributed_saga.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import distributed_saga;`：

```sh
k add kense-labs/k-distributed-saga --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](distributed_saga.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：总步数 1..4 与失败位置掩码共 32 组 Saga 前向执行与逆序补偿。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
