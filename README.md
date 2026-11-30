# clash-party-overrides

Personal Clash Party overrides for consistent routing across machines.

个人 Clash Party 覆写配置：通过 Git 管理，在多台机器上复用，切换订阅后保持相同的分流偏好。

## 现有规则

| 文件 | 用途 | 适用范围 |
| --- | --- | --- |
| [overrides/zoom-direct.yaml](overrides/zoom-direct.yaml) | Zoom 优先直连（`DIRECT`） | macOS 的 Zoom 主程序及应用包内辅助进程，同时覆盖列出的 Zoom 域名 |

规则不依赖订阅中的节点或代理组名称，不包含订阅地址、凭据和个人目录路径。macOS 进程路径匹配不限定 `/Applications`，也适用于用户目录等其他安装位置。Windows、Linux 的进程规则尚未适配和验证。

域名规则包含 `zoom.us`、`zoom.com`、`zoomgov.com`、`zoomcdn.net` 及其子域名，也会让浏览器等其他应用访问这些域名时直连。

## 官方导入说明

- [Clash Party 官方：覆写功能与导入方法](https://clashparty.org/docs/guide/override)
- [Clash Party 官方：YAML 覆写语法](https://clashparty.org/docs/guide/override/yaml)
- [Mihomo 官方：路由规则](https://wiki.metacubex.one/config/rules/)

官方支持通过链接或本地文件导入覆写，既可全局启用，也可绑定某条订阅。下面按本仓库“所有订阅中的 Zoom 都直连”的需求说明操作；不同版本的按钮名称可能略有差异。

### 推荐：通过远程链接导入

1. 打开 Clash Party，进入左侧「覆写」页面。
2. 在链接导入入口粘贴下方 Raw 地址，导入为 YAML 覆写。
3. 在该覆写的卡片或菜单中开启「全局启用」。不需要逐个绑定订阅。
4. 保持代理模式为「规则」，并在内核设置中将「查找进程」设为 `strict` 或 `always`。
5. 在每台机器上重复这些操作；“全局启用”属于客户端本地设置，不会随 YAML 文件一起同步。

[Zoom 直连覆写 Raw 地址](https://raw.githubusercontent.com/shymonk/clash-party-overrides/main/overrides/zoom-direct.yaml)：

```text
https://raw.githubusercontent.com/shymonk/clash-party-overrides/main/overrides/zoom-direct.yaml
```

远程导入要求客户端能够读取该地址。如果仓库为私有，或网络无法访问 Raw 地址，请使用下面的本地导入方式。

### 备选：从本地文件导入

1. 克隆本仓库，或下载 `overrides/zoom-direct.yaml`。
2. 在 Clash Party 的「覆写」页面，选择本地文件导入该 YAML。
3. 开启该覆写的「全局启用」，并保持「规则」模式和进程查找开启。

```bash
git clone git@github.com:shymonk/clash-party-overrides.git
```

本地导入会将文件复制到 Clash Party 的配置目录，并不会自动跟踪 Git 工作区中的源文件。

### 仅绑定某个订阅时

如果以后某份覆写只需要作用于单个订阅，可关闭它的全局启用，在「订阅管理 → 对应订阅的菜单 → 编辑信息 → 覆写」中选择它并保存。这是官方说明中的订阅绑定方式；本仓库的 Zoom 规则应使用全局启用以满足跨订阅需求。

## 更新与跨机器同步

1. 修改仓库中的 YAML，提交并推送到 `main`。
2. 远程导入的机器：在 Clash Party 中刷新这份覆写，确认更新成功并重新应用配置。不要假设推送 Git 后所有客户端会立即自动同步。
3. 本地导入的机器：执行 `git pull --ff-only`，再用最新内容更新客户端里的同一份覆写，或重新导入并移除旧副本。
4. 原先已经本地导入、现在改用远程导入的机器，应停用或删除旧副本，只保留一份 Zoom 覆写全局启用。

正常更新订阅不会删除这份独立覆写。更换电脑后仍需要重新导入和开启全局启用。

## 生效条件与检查

- **使用规则模式。** “全局启用覆写”和代理的“全局模式”是两回事；全局代理模式不按这里的分流规则选择出口。
- **保留进程查找。** 进程规则依赖内核识别本机进程；域名规则作为补充，不能替代对所有 Zoom 连接的进程识别。
- **检查规则顺序。** 本文件使用 `+rules` 把规则插到订阅规则前面，保留原有规则。路由按从上到下首次匹配决定。在已核对的 Clash Party 1.8.9 中，订阅「编辑规则」里的普通前置规则可以排到覆写规则前面；请移除或调整与 Zoom 直连冲突的规则。其他覆写也可能改变最终顺序。
- **检查运行时配置。** 确认 Zoom 的进程和域名规则位于前部，目标为 `DIRECT`。
- **检查真实连接。** 使用 Zoom 后，在「连接」中按 Zoom 进程或相关域名筛选，确认出口为 `DIRECT`。已有长连接可能沿用旧出口，可在方便时重启 Zoom 后验证。

该配置已在 macOS 的 Clash Party 1.8.9 上通过内核配置校验，并确认运行中的内核加载了对应直连规则；尚未进行实际会议音视频流量验证。
