# clash-party-overrides

Personal Clash Party overrides for consistent routing across machines.

个人 Clash Party 覆写配置：通过 Git 管理，在多台机器上复用，切换订阅后保持相同的分流偏好。

## 现有规则

| 文件 | 用途 | 适用范围 |
| --- | --- | --- |
| [overrides/zoom-direct.yaml](overrides/zoom-direct.yaml) | Zoom 优先直连（`DIRECT`） | macOS 的 Zoom 主程序及应用包内辅助进程，同时覆盖列出的 Zoom 域名 |
| [overrides/notion-proxy.yaml](overrides/notion-proxy.yaml) | Notion 桌面端统一走订阅的「🔰 手动选择」组 | macOS 的 Notion 主程序及应用包内辅助进程，覆盖它们访问的所有域名 |
| [overrides/dumbo-direct.yaml](overrides/dumbo-direct.yaml) | 飞象及视频会议等相关应用直连（`DIRECT`） | macOS 的 Dumbo、DumboMeeting、Dumbo Computer Use、旧版大象及各应用包内辅助进程 |

规则不包含订阅地址、凭据和个人目录路径。Zoom 和飞象覆写使用内置 `DIRECT`，不依赖订阅代理组；Notion 覆写要求订阅中存在名称完全一致的 `🔰 手动选择` 组。macOS 进程路径匹配不限定 `/Applications`，也适用于用户目录等其他安装位置。Windows、Linux 的进程规则尚未适配和验证。

Zoom 的域名规则包含 `zoom.us`、`zoom.com`、`zoomgov.com`、`zoomcdn.net` 及其子域名，也会让浏览器等其他应用访问这些域名时直连。

## 官方导入说明

- [Clash Party 官方：覆写功能与导入方法](https://clashparty.org/docs/guide/override)
- [Clash Party 官方：YAML 覆写语法](https://clashparty.org/docs/guide/override/yaml)
- [Mihomo 官方：路由规则](https://wiki.metacubex.one/config/rules/)

官方支持通过链接或本地文件导入覆写，既可全局启用，也可绑定某条订阅。下面按本仓库“所有订阅中的 Zoom 和飞象都直连、Notion 桌面端都走代理”的需求说明操作；不同版本的按钮名称可能略有差异。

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

[Notion 代理覆写 Raw 地址](https://raw.githubusercontent.com/shymonk/clash-party-overrides/main/overrides/notion-proxy.yaml)：

```text
https://raw.githubusercontent.com/shymonk/clash-party-overrides/main/overrides/notion-proxy.yaml
```

[飞象直连覆写 Raw 地址](https://raw.githubusercontent.com/shymonk/clash-party-overrides/main/overrides/dumbo-direct.yaml)：

```text
https://raw.githubusercontent.com/shymonk/clash-party-overrides/main/overrides/dumbo-direct.yaml
```

三份覆写可同时全局启用。Notion 会跟随现有 `🔰 手动选择` 组的节点选择，不新增代理组。

远程导入要求客户端能够读取对应地址。如果仓库为私有，或网络无法访问 Raw 地址，请使用下面的本地导入方式。

### 备选：从本地文件导入

1. 克隆本仓库，或下载需要的 `overrides/zoom-direct.yaml`、`overrides/notion-proxy.yaml`、`overrides/dumbo-direct.yaml`。
2. 在 Clash Party 的「覆写」页面，选择本地文件导入该 YAML。
3. 开启该覆写的「全局启用」，并保持「规则」模式和进程查找开启。

```bash
git clone git@github.com:shymonk/clash-party-overrides.git
```

本地导入会将文件复制到 Clash Party 的配置目录，并不会自动跟踪 Git 工作区中的源文件。

### 仅绑定某个订阅时

如果以后某份覆写只需要作用于单个订阅，可关闭它的全局启用，在「订阅管理 → 对应订阅的菜单 → 编辑信息 → 覆写」中选择它并保存。这是官方说明中的订阅绑定方式；本仓库的三份规则应使用全局启用以满足跨订阅需求。

## 更新与跨机器同步

1. 修改仓库中的 YAML，提交并推送到 `main`。
2. 远程导入的机器：在 Clash Party 中刷新这份覆写，确认更新成功并重新应用配置。不要假设推送 Git 后所有客户端会立即自动同步。
3. 本地导入的机器：执行 `git pull --ff-only`，再用最新内容更新客户端里的同一份覆写，或重新导入并移除旧副本。
4. 原先已经本地导入、现在改用远程导入的机器，应停用或删除旧副本，每种覆写只保留一份全局启用。

正常更新订阅不会删除这份独立覆写。更换电脑后仍需要重新导入和开启全局启用。

## 生效条件与检查

- **使用规则模式。** “全局启用覆写”和代理的“全局模式”是两回事；全局代理模式不按这里的分流规则选择出口。
- **保留进程查找。** 进程规则依赖内核识别本机进程；域名规则作为补充，不能替代对所有 Zoom 连接的进程识别。
- **检查规则顺序。** 三份覆写均使用 `+rules` 把规则插到订阅规则前面，保留原有规则。路由按从上到下首次匹配决定。在已核对的 Clash Party 1.8.9 中，订阅「编辑规则」里的普通前置规则可以排到覆写规则前面；请移除或调整与 Zoom / 飞象直连或 Notion 代理冲突的规则。其他覆写也可能改变最终顺序。
- **检查运行时配置。** 确认 Zoom 和飞象规则的目标为 `DIRECT`，Notion 进程规则的目标为 `🔰 手动选择`，且均排在会与它们冲突的规则之前。
- **检查真实连接。** 使用 Zoom 后，在「连接」中按 Zoom 进程或相关域名筛选，确认出口为 `DIRECT`。已有长连接可能沿用旧出口，可在方便时重启 Zoom 后验证。

该配置已在 macOS 的 Clash Party 1.8.9 上通过内核配置校验，并确认运行中的内核加载了对应直连规则；尚未进行实际会议音视频流量验证。

## Notion 代理组说明

`notion-proxy.yaml` 使用进程路径匹配 Notion 应用包内的所有进程，因此 Notion 访问第三方图片、登录、遥测等域名时也会走订阅中现有的 `🔰 手动选择` 组，无需逐个维护域名列表。浏览器中的 Notion 网页继续遵循原来的订阅规则。

本覆写只有 `+rules`，不新增代理组。Notion 与订阅中的 `🔰 手动选择` 共用同一个节点选择；切换该组节点后，新建的 Notion 连接会跟随切换。该组应选择远程代理节点；如果它允许并选择了直连，Notion 也会跟随直连。

**跨订阅和跨机器要求：代理组名称完全一致，包括 `🔰` 和空格。** 当前 CNIX 订阅提供 `🔰 手动选择`。如果其他订阅使用不同名称，请将 YAML 中两条规则最后的目标统一改为该订阅已有的组名；不存在对应组时配置校验会失败。全局启用代表应用到所有订阅，并不自动适配不同的代理组名称。

已导入旧版的机器刷新并重新应用这份覆写后，原来的 `Notion Proxy` 组会被移除。

**覆盖范围：进入 Clash 并成功识别进程的连接。** 当前本机通过系统 PAC 接管流量，TUN 关闭；绕过系统代理的连接不会被这份 YAML 接管，PAC 本身也保留了直连回退。因此它不是系统级“禁止 Notion 任何流量直连”的防火墙。需要覆盖忽略系统代理的流量时，还需另行配置 TUN 等接管方式。

规则生效后，可在「连接」中按 Notion 进程筛选，确认命中 `ProcessPathRegex` 或 `ProcessName`，代理链包含 `🔰 手动选择` 和实际远程节点。

相关字段见 [Mihomo 官方代理组文档](https://wiki.metacubex.one/config/proxy-groups/)。

## 飞象及视频会议直连

`dumbo-direct.yaml` 通过应用包路径覆盖本机发现的飞象组件：

- `Dumbo.app`：飞象主程序及 Electron 辅助进程。
- `DumboMeeting.app`：飞象视频会议；本机主进程名为 `DXMeetingApp_arm`。
- 会议包内的 `airhost`、`aomhost`、`caphost`、`CptHost`、`SDK_Transcode`、`ZMScreenshot` 等辅助进程。
- `Dumbo Computer Use.app` 及其 `ComputerUseHelper`。
- 旧版 `大象.app`，以及使用 `飞象.app` 名称的应用包。

路径规则不限定安装目录，也覆盖独立安装的 DumboMeeting。对于会议 SDK 中与其他应用重名的辅助进程，使用所属应用包路径匹配，不添加会影响其他应用的通用进程名规则。规则使用内置 `DIRECT`，不添加代理组，也不依赖订阅的组名。

保持规则模式和进程查找开启。在「连接」中按 Dumbo 或视频会议进程筛选，确认命中进程规则且代理链为 `DIRECT`。规则覆盖进入 Clash 且可识别进程的流量；本身不修改系统代理、TUN 或其他 VPN 的配置。
