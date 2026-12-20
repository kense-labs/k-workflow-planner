# k-workflow-planner

K0944 · 依赖阶段规划 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

工作流依赖阶段规划器，校验作业依赖（needs）无环性并按最长依赖链计算并行执行阶段波次数。

## 架构与安装

根门面 [`workflow_planner.k`](workflow_planner.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import workflow_planner;`：

```sh
k add kense-labs/k-workflow-planner --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](workflow_planner.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：3 作业依赖拓扑（并行/链式/自环/二元环/悬空依赖）共 24 组阶段规划验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
