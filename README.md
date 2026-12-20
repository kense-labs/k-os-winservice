# k-os-winservice

K1073 · 服务管理器适配 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Windows SCM 服务管理器适配器，在非 Windows 宿主报告不可用，校验 SCM 1..7 状态码与退出码。

## 架构与安装

根门面 [`os_winservice.k`](os_winservice.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import os_winservice;`：

```sh
k add kense-labs/k-os-winservice --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](os_winservice.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：Windows 平台标志、权限、SCM 状态码 0..8 共 36 组服务查询。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
