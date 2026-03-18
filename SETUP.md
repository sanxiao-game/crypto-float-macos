# Crypto Float 安装指南

## 方法一：使用 Xcode（推荐）

1. **创建 Xcode 项目**
   ```bash
   open -a Xcode .
   ```
   
2. **在 Xcode 中：**
   - File → New → Project
   - 选择 macOS → App
   - Product Name: CryptoFloat
   - Interface: SwiftUI
   - Language: Swift
   - 取消勾选 "Use Core Data" 和 "Include Tests"

3. **替换生成的文件：**
   - 将 `Sources/CryptoFloatApp.swift` 复制到项目根目录
   - 将 `Sources/ContentView.swift` 复制到项目根目录
   - 将 `Sources/CryptoViewModel.swift` 复制到项目根目录
   - 将 `Sources/FloatingWindow.swift` 复制到项目根目录

4. **配置 Info.plist（重要）**
   在项目设置中添加：
   ```
   Application is agent (UIElement) = YES
   ```
   这样应用会在菜单栏运行，不会出现在 Dock

5. **构建和运行**
   - 选择 "My Mac" 作为运行目标
   - 点击 Run 或按 ⌘R

## 方法二：使用命令行

```bash
swift build
swift run CryptoFloat
```

## 权限设置

应用需要网络权限来获取加密货币价格：
- 在项目的 "Signing & Capabilities" 标签中
- 确保 "App Sandbox" 已启用
- 勾选 "Outgoing Connections (Client)"

## 自定义配置

### 修改刷新间隔
在 `CryptoViewModel.swift` 中修改：
```swift
timer = Timer.scheduledTimer(withTimeInterval: 60, repeats: true)  // 改为 60 秒
```

### 修改显示币种数量
在 `CryptoViewModel.swift` 中修改 API URL：
```swift
let urlString = "...&per_page=20..."  // 改为 20 个币
```

## 构建发布版本

```bash
# 在 Xcode 中
Product → Archive
然后 Distribute App
```

## 系统要求

- macOS 12.0 Monterey 或更高版本
- Xcode 14.0 或更高版本（用于开发）
