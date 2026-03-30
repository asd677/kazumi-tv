# Kazumi TV - Android TV 适配版

基于 [Kazumi](https://github.com/Predidit/Kazumi) 改造的 Android TV 版番剧播放应用。

## 与原版区别

### ✅ 已移除
- 弹幕功能（DanDanPlay 弹幕加载/显示/设置）
- 评论系统（番剧评论、角色评论、吐槽）
- BBCode 解析器
- 桌面端专属代码（窗口管理、系统托盘等）

### ✅ 新增/适配
- Android TV Leanback 启动器支持（可在 TV 主屏显示）
- 强制横屏模式
- 不要求触摸屏（支持遥控器/手柄操作）
- TV 焦点导航工具（`lib/utils/tv_navigation.dart`）
- D-pad 方向键导航支持

### ✅ 保留的核心功能
- 番剧浏览与搜索
- 时间表（新番放送表）
- 追番收藏
- 在线视频播放（MediaKit）
- 超分辨率（Anime4K）
- 插件系统（自定义视频源规则）
- 下载管理
- 播放历史
- 主题切换
- WebDAV 同步
- 代理设置

## 构建方法

### 环境要求
- Flutter SDK >= 3.3.4
- Android SDK (API 34+)
- Java JDK 17+

### 一键构建
```bash
# 方法1: 使用构建脚本
cd kazumi_tv
chmod +x build_tv.sh
./build_tv.sh

# 方法2: 手动构建
cd kazumi_tv
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter build apk --release --target-platform android-arm64 --shrink
```

### 构建产物
- APK: `build/app/outputs/flutter-apk/app-release.apk`

### 安装到 Android TV
```bash
# 通过 USB 连接
adb install build/app/outputs/flutter-apk/app-release.apk

# 或通过 ADB 网络
adb connect <TV_IP>:5555
adb install build/app/outputs/flutter-apk/app-release.apk
```

## 注意事项
1. `.g.dart` 文件是 MobX 和 Hive 的代码生成文件，需要通过 `build_runner` 重新生成
2. 播放器使用 MediaKit（libmpv），需要 Android NDK 编译
3. 如需上架 Google Play，请使用 `flutter build appbundle --release` 构建 AAB 包

## 项目结构
```
lib/
├── main.dart              # 应用入口
├── app_module.dart         # 根路由模块
├── app_widget.dart        # 应用主题与配置
├── pages/                 # 页面
│   ├── popular/            # 推荐页
│   ├── timeline/           # 时间表页
│   ├── collect/            # 追番页
│   ├── search/             # 搜索页
│   ├── info/               # 番剧详情页
│   ├── video/              # 视频播放页
│   ├── player/             # 播放器控件
│   ├── settings/           # 设置页
│   ├── download/           # 下载管理
│   ├── history/            # 历史记录
│   └── my/                 # 个人中心
├── modules/               # 数据模型
├── plugins/               # 插件系统
├── repositories/          # 数据仓库
├── request/               # 网络请求
├── utils/                 # 工具类
│   └── tv_navigation.dart  # TV 焦点导航
└── bean/                  # UI 组件
```
