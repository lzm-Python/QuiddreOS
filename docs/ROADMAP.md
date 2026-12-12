# Quiddre Mobile OS 路线图

## M0 底座（当前）

工程骨架、产品配置、品牌资源、编译与启动脚本。目标是在云机上 `make` 一次成功，模拟器能开机进入桌面。

产物：可启动的 system.img / vendor.img 一套。

## M1 品牌层

用 Quiddre Mobile OS 的视觉替换掉 AOSP 的原生外观：开机动画、默认壁纸、系统字体、启动音效、关于手机页的机型与版本号。

产物：开机画面和锁屏一眼能认出是 Quiddre Mobile OS。

## M2 桌面层

Quiddre Launcher 从骨架做到可用：掌心环、弧上应用节点、拱形节点轨道、轨道矩阵、扫描通知。

产物：系统默认桌面换成自研 Launcher，用户可长时间使用。

## M3 框架层

SystemUI 与 Settings 的定制：状态栏布局、快捷开关面板、通知样式、设置首页改版、配色与圆角系统化。

产物：从桌面到设置页视觉统一，不再是「AOSP 换了壁纸」。

## M4 交付层

release 签名体系、A/B OTA 增量包、更新服务器、版本号与升级通道。

产物：可以给第二个人装的完整发行版。

## 不在本期范围

真机适配（device tree、kernel、vendor HAL）、GMS 集成、入网与安全认证。
