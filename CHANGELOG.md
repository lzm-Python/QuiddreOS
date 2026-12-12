# 变更记录

## 2026-12-12 · 0.1.0-dev

系统正式更名为 **Quiddre Mobile OS**（原 Quiddre OS）。

- 品牌显示名、全大写标识、界面标题、锁屏标识、启动页标题全部切换为新名
- AOSP 产品模型名与市场名改为 `Quiddre Mobile OS`
- 技术标识符保持不动：产品目标 `quiddre_x86_64`、包名前缀 `com.quiddre`、目录 `aosp/device/quiddre`、仓库名 QuiddreOS
- 品牌规范升到 v0.2，新增命名使用规则

## 2026-12-04 · 0.1.0-dev

工程底座落地。

- 新增 AOSP 产品配置：`AndroidProducts.mk`、`quiddre_x86_64.mk`、`BoardConfig.mk`
- 新增框架资源覆盖 `QuiddreFrameworksOverlay`，platform 签名
- 新增品牌资源：开机动画 45 帧、默认壁纸 webp，附生成脚本
- 新增编译脚本与模拟器启动脚本
- 新增掌心环桌面原型 `launcher/prototype/mobile.html`
