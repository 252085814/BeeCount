# 设计资源

完整页面、交互 HTML、组件规范与里程碑图已迁入独立公开仓 [BeeCount-Design](https://github.com/TNT-Likely/BeeCount-Design)。App 对应设计版本固定在 [design.lock.json](../../tool/design/design.lock.json)。

App 普通构建和回归仅依赖本仓 `tool/design/contracts`、测试 fixture 与图标 vendor。设计维护和跨仓校验见 [设计契约说明](../../tool/design/README.md)；组件职责见 [展示层架构](../architecture/presentation-packages.md)。

本机预览仍使用 `http://127.0.0.1:8374/`，静态根是相邻设计仓的 `card-refresh`，已有 `/prototype/demo.html`、`/components/ui-components.html` 与 `/boards/...` 地址保持。

临时进度、评审、执行计划与 QA 原始材料保存在忽略的 `.docs`；长期架构与已确认行为保留在 `docs/architecture` 和 `docs/decisions`。App 原历史提交中的设计树仍可追溯，不重写历史。

本仓保留正在迭代的[小邮蜂移动端设计稿](little-post-bee/index.html)与[角色图集](little-post-bee/characters.png)。[明细、洞察与记账总览](little-post-bee/screens.png)和[资产、我的与深色外观](little-post-bee/assets-mine-dark.png)可直接查看。HTML 直接引用[六个透明角色原图](../../packages/beecount_business_ui/assets/post_bee)，在仓库内打开即可预览。修改角色后运行 `python3 scripts/gen_adaptive_icons.py` 同步主图标及平台尺寸。
