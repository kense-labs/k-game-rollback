# k-game-rollback

K1539 · 网络状态回滚 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 网络状态回滚环形快照恢复器，校验目标帧处于保留窗口 [latest-window+1, latest] 内并计算需重仿真的帧数。

## 架构与安装

根门面 [`game_rollback.k`](game_rollback.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import game_rollback;`：

```sh
k add kense-labs/k-game-rollback --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](game_rollback.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：最新帧号、窗口大小与目标回滚帧号共 24 组回滚验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
