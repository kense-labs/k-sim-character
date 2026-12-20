# k-sim-character

K1509 · 角色移动控制 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 角色运动学移动控制器，执行最大爬坡角与台阶跨越高度判定，超坡角时阻止爬升并保持贴地。

## 架构与安装

根门面 [`sim_character.k`](sim_character.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import sim_character;`：

```sh
k add kense-labs/k-sim-character --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](sim_character.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：地面坡角(0..90°)、最大爬坡角、台阶高度与最大跨步高共 24 组角色控制验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
