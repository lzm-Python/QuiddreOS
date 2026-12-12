# Quiddre Mobile OS 品牌规范 v0.2

## 命名

- 系统名：Quiddre Mobile OS（2026-12-12 正式定名，旧名 Quiddre OS 停用）
- 全大写标识：QUIDDRE MOBILE OS
- 品牌简称：Quiddre Mobile
- 系统代号：origin（首个开发代号）
- 版本：0.1.0-dev
- AOSP 产品名：quiddre_x86_64（技术标识，不随品牌名变动）
- Launcher 包名：com.quiddre.launcher
- 厂商名：Quiddre
- 品牌标识：Q 字标，圆环加斜尾

## 命名使用规则

- 界面、文档、宣传物料一律写全称 Quiddre Mobile OS；空间受限时用简称 Quiddre Mobile，不缩写为 QMOS。
- 技术标识符（产品目标、包名、目录名、脚本变量）保持 `quiddre` 前缀，不跟随显示名改动。
- 旧名 Quiddre OS 不再出现在任何新产出的文案、界面与注释中。

## 色彩

主色取自 Q 字标的渐变起止点，为实测采样值。

- 主紫 `#9243F6`，系统强调色、选中态、进度条
- 主青 `#18E9FF`，高亮、图标描边、动效辉光
- 深空黑 `#000000`，开机背景、桌面壁纸底色
- 面板黑 `#07090F`，卡片与浮层背景
- 描边灰 `#1B2230`，分割线、未激活控件

## 字体

中文用思源黑体，英文与数字用 Inter。正式版前需确认字体授权，`aosp/vendor/quiddre/branding/fonts/` 为空即表示暂用系统默认字体。

## 动效

开机动画 1080×2340，30fps，45 帧。Q 标从 0.86 倍缩放缓缓放大并淡入，尾部定格，总时长 1.5 秒。

## 开机流程

bootloader 画面暂用 AOSP 默认，后续替换；内核启动后播放 bootanimation；系统服务就绪进锁屏；解锁后进入 Quiddre Launcher。

## 待定

桌面图标风格（圆角方形、圆形、自适应）、动效曲线、锁屏样式、设置页配色比例。
