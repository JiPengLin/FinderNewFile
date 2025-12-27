## FinderNewFile - Native macOS "New File" Extension

A native macOS Finder extension built with **Finder Sync Extension** API. It adds a "New File" option to the right-click context menu in specific folders (e.g., Downloads, Projects), allowing users to quickly create `.txt`, `.md`, `.yaml`, and `.xml` files.

### Features
- **100% Native**: Built using Swift and Finder Sync API, no Automator or AppleScript required.
- **Modern UI**: Supports context menus in Icon, List, and Column views.
- **Sandbox Compliant**: Uses temporary-exception entitlements for secure file system access.
- **Automatic Renaming**: Handles file name conflicts (e.g., "New File 2.txt").
- **Low Overhead**: Lightweight background process with minimal CPU/RAM usage.

### Prerequisites
- macOS 14 (Sonoma) or macOS 15 (Sequoia)
- Xcode 15.0+
- Apple Developer Account (Personal/Free Team is fine)

### Manual Setup & Installation
1. **Clone the project** and open in Xcode.
2. **Set Team**: Under `Signing & Capabilities`, select your development team for both the Host App and the Extension target.
3. **Entitlements**:
   - The extension uses `com.apple.security.temporary-exception.files.absolute-path.read-write` to access specific paths like `/Users/yourname/Project`.
4. **Build & Deploy**:
   - Select the `FinderNewFile` (Host App) scheme.
   - Press `Cmd + B` to build.
   - Drag the built `.app` to your `/Applications` folder.
5. **Activation**:
   - Run the app once.
   - Go to `System Settings` -> `Login & Extesion` -> `Extesion` -> `APP`.
   - Enable `FinderNewFile`.
   - Relaunch Finder: `killall Finder`.

---

<a name="chinese-description"></a>

## FinderNewFile - 原生 macOS “新建文件” 访达扩展

这是一个基于 **Finder Sync Extension** API 开发的原生 macOS 扩展。它通过在访达右键菜单中注入选项，实现在指定文件夹（如下载、项目目录）中快速新建 `.txt`、`.md`、`.yaml` 和 `.xml` 文件。

### 功能特性
- **纯原生开发**: 使用 Swift 和 Finder Sync API，无 Automator 或 快捷指令 延迟。
- **全视图支持**: 完美适配访达的 图标、列表、分栏 视图。
- **符合沙盒规范**: 使用临时例外权限（Entitlements）实现受控的文件系统访问。
- **自动重命名**: 自动处理同名冲突（例如：“新建文件 2.txt”）。
- **极低功耗**: 后台事件驱动，仅在触发右键或进入目录时工作。

### 开发与环境要求
- macOS 14 (Sonoma) 或 macOS 15 (Sequoia)
- Xcode 15.0+
- 苹果开发者账号（免费个人账号即可）

### 手动安装与配置步骤
1. **配置签名**: 在 `Signing & Capabilities` 中，为主 App 和 Extension 目标选择你的开发团队（Team）。
2. **权限配置**:
   - 扩展在 `.entitlements` 文件中配置了 `absolute-path.read-write` 例外，以访问 `/Users/你的用户名/Project` 等自定义路径。
3. **编译与部署**:
   - 选择 `FinderNewFile` (主 App) 方案。
   - 按下 `Cmd + B` 进行编译。
   - 将生成的 `.app` 移动到 `/Applications`（应用程序）文件夹。
4. **激活插件**:
   - 运行一次主 App。
   - 前往 `系统设置` -> `登录项与扩展` -> `扩展` -> `按APP`。
   - 开启 `FinderNewFile` 开关。
   - 重启访达：在终端执行 `killall Finder`。

### 核心代码说明 (Core Logic)
- **`init()`**: 初始化监控路径列表（`directoryURLs`）。
- **`menu(for:)`**: 在 `.contextualMenuForContainer` 和 `.contextualMenuForItems` 场景下注入菜单。
- **`createFile(ext:)`**: 通过 `targetedURL()` 获取路径，并使用 `Data().write(to:)` 写入空文件。
