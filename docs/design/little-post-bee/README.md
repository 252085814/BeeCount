# 小邮蜂 · 蜂邮账簿

在仓库中用浏览器打开[交互设计稿](index.html)可切换页面、试记一笔，并预览浅色和深色外观。静态图分别展示[明细、洞察、记账](screens.png)和[资产、我的、深色明细](assets-mine-dark.png)。[角色设定图](characters.png)收录了六个姿态。

| 位置 | 原图 | 参考尺寸 | 动作时长 |
| --- | --- | ---: | ---: |
| 明细主卡 | [挥手迎接](../../../packages/beecount_business_ui/assets/post_bee/hello.png) | 136 dp | 520 ms |
| 洞察主卡 | [拿起放大镜](../../../packages/beecount_business_ui/assets/post_bee/inspect.png) | 110 dp | 380 ms |
| 记账金额卡 | [低头记一笔](../../../packages/beecount_business_ui/assets/post_bee/write.png) | 88 dp | 300 ms |
| 资产主卡 | [抱住金币](../../../packages/beecount_business_ui/assets/post_bee/coin.png) | 108 dp | 360 ms |
| 我的账本卡 | [捧信问好](../../../packages/beecount_business_ui/assets/post_bee/letter.png) | 100 dp | 420 ms |
| 保存反馈 | [举手庆祝](../../../packages/beecount_business_ui/assets/post_bee/cheer.png) | 42 dp | 500 ms |

尺寸是插画在标准布局下的上限。金额、币种和操作控件优先使用空间。开启系统「减少动态效果」时，角色直接显示静态姿态。

## 迭代素材

六张原图均为 512 × 512 透明 PNG。保持角色比例、画布边距、光源和领巾颜色一致，在[角色目录](../../../packages/beecount_business_ui/assets/post_bee)替换对应文件即可更新 App 与 HTML。角色尺寸、配色和动画参数位于 [post_bee.dart](../../../packages/beecount_business_ui/lib/src/shared/post_bee.dart)。

应用内主标与系统图标使用挥手姿态。更换原图后，在安装了 Pillow 的 Python 环境中从项目根目录运行 `python3 scripts/gen_adaptive_icons.py`，检查头像裁切以及 Android 单色图标的眼睛、嘴部留白。角色或布局变动后同步更新本目录的静态预览图。
