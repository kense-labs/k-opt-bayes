# k-opt-bayes

K1678 · 贝叶斯调参 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

贝叶斯优化上置信界（UCB = mu + kappa * sigma）采集函数候选推荐器，校验标准差与探索系数非负。

## 架构与安装

根门面 [`opt_bayes.k`](opt_bayes.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import opt_bayes;`：

```sh
k add kense-labs/k-opt-bayes --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](opt_bayes.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：候选数、探索系数 kappa 与不确定度非负性共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
