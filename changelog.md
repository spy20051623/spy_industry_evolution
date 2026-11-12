# 产业进阶 — 更新记录

## 未发布 / Unreleased

- 仅在建筑确实包含属于自身的产业实体时添加“进阶”页；纯车站等非产业建筑使用原有窗口，不再出现空白进阶页。
- Show the Evolution tab only when a construction contains an industry entity belonging to it. Non-industry buildings, including stations, keep their original windows without an empty Evolution tab.

- 新增任务难度与发展费用独立配置：很低、低、默认、高、很高；默认保持原值，已接任务条件不变。
- Added separate task difficulty and development fee settings with five levels. Defaults and accepted task terms remain unchanged.

- 新增德语界面、模组信息和展示网页翻译，排列在法语之后。
- Added German translations for the interface, mod information and description page, following French.

- 改善手柄操作：主动接受或关闭发展任务详情后，将焦点交回“发展任务”按钮；后台关闭及放弃确认不抢焦点。
- Improved controller navigation: accepting or manually closing task details returns focus to Development Tasks. Automatic closure and abandonment confirmation do not redirect focus to the task list.
- 产业删除后，任务详情、通知和地图提示不再读取失效实体；重建及等待新实体关联期间保留任务和进度。
- Task details, notifications and map hints now stop reading deleted industries. Tasks and progress are preserved while an industry is being rebuilt and linked to its replacement.
- 修复原生库存接口被误判为不可用，导致超额库存阻断重置、停用或仓储降档的问题。
- Fixed native stock commands being incorrectly treated as unavailable, blocking resets, disabling the mod or storage reductions when stock exceeded the new capacity.
- 工厂重建统一忽略原版判定的非致命冲突，保留重建失败处理。
- Factory rebuilds now ignore non-critical conflicts reported by the game, while retaining failure handling.
- 新增六条路线独立强度设置：关闭、很低、低、默认、高、很高。关闭保留等级，停止升级，并排除在满级判定之外。
- 配置变更后更新已有工厂效果；仓储降档清除超额库存。
- Added independent strength settings for all six routes. Off preserves levels, prevents upgrades and excludes the route from the fully upgraded check.
- Existing factories update after settings change; reducing storage discards excess stock.


## 1.0.0 — 修订号 5 — 待发布

- 升级直接记录目标等级，后台每次改造应用当前最新目标，无需等待连续点击结束；界面即时显示升级与扣点。失败时回退到该次改造前已生效的状态，取消所有未完成升级并退还预扣进阶点。
- 2026-10-30：生产加速改为每级 +8%、满级 +120%；加成强化改为每级增强原有加成 10%、满级增强 100%；所有产业的装卸速度统一为每级 +40%、满级 +200%，有道路产业的限速增益仍最多 +20 km/h。其余升级效果、等级上限和费用不变。
- 修复部分主机版本打开发展任务详情时因窗口选项不兼容而报错的问题，补齐手柄返回操作。
- 完善任务详情的手柄焦点：可接任务默认选中“接受”，进行中或已结束任务默认选中“返回”；PC 手柄同样适用，返回按钮在任务操作暂不可用时仍可使用。
- 为工人加成行缺失的界面组件提供兼容实现，按原版结构和样式显示进度、图标与加成比例。
- 修复重置或停用时库存清理接口不可用、命令构造或发送异常导致操作卡住的问题；失败后解除处理状态并允许重试。
- 环保改造仍为 10 级：每级减排 8%，满级减少 80%。
- 修复旧存档环保效果只在打开进阶页签时更新的问题：后台会自动重建已升级工厂以应用新版减排配置。
- 生产扩张改为直接调整正常配方：第 5／10／15 级起，每次生产的每种产品分别额外产出 1／2／3 件；单次原料投入保持原配方。
- 移除累计奖励发货与技术输出槽；旧版工厂免费迁移到生产参数版本 7，旧技术槽及其中无法保留的货物在迁移时清理。
- 额外产出改为显示每批 +0／+1／+2／+3，不再显示百分比。
- 修复旧技术槽清理触发条件：即使工厂已写入新版生产标记，只要实际库存中仍有旧技术槽，就再次清槽并重建。

### 旧版开发实验（未发布）

- 临时诊断：关闭额外产出的技术槽，并恢复就业扩张的 50 人到厂记录；用于排查产业页卡顿，不作为发布配置。
- 生产扩张每种产品最多使用 100 个容量为 1 的技术输出槽；容量从原版输出槽划出，仓储显示总容量不增加。技术槽满时丢弃新奖励，不再延期补发。
- 旧版工厂自动迁移；迁移时原版出货槽超过新分配容量的货物会被丢弃，已有技术槽货物尽量保留。
- 连续点击升级时，等级、效果与进阶点即时更新；工厂改造按点击顺序在后台完成。失败时退回失败操作及后续操作预留的点数，保留已成功的升级，即使关闭工厂页签也会弹窗说明失败步骤与恢复状态。
- 升级队列进行中暂时禁用本厂重置和发展任务操作；停用模组会立即阻止新增操作，等待所有工厂已排队的升级完成后自动开始清理。
- 操作失败和工厂更新提示改为独立弹窗，不再向进阶卡片插入文字；可取得按钮位置时，弹窗显示在操作按钮附近。
- 每座工厂首次接取标准任务时，目标量和费用减半，放弃后优惠不恢复；大型和战略任务不受影响。
- 新出现的原版城市供货、城际客运补贴完成后额外获得 30 共享进阶点，收益栏同步显示。
- 补贴收益统一显示为“获得进阶点”；首次标准任务优惠可用时，在发展任务列表上方提示目标量与费用减半。
- 将“准备停用模组”改为可恢复的“停用模组”，入口放在“重置”旁；停用后全地图工厂回到原版效果，并在“进阶”页签保留“重新启用”按钮。
- 游戏内停用保留升级等级、本厂点数和全局溢出点；重新启用恢复加成，但进行中的发展任务及已付费用不恢复。
- 停用存档可继续从存档模组列表关闭本模组并载入，作为永久卸载路径。
- 停用与单厂重置改为主动清空额外产出槽，并裁去超过恢复后容量的库存；不再要求玩家先运走，确认文本明确提示货物损失。

## 0.1.0-beta.4 — 修订号 4 — 2026-10-11

- 增加“准备停用模组”：逐座重建被修改的工厂，清除模组建筑参数，完成后可另存新档并停用模组。
- 额外产物槽有货、原版库存容量不足或建筑替换失败时暂停清理并提示重试，不会误报完成。
- 修复清理流程跨存档加载的续行、清理完成后的界面空值错误。
- 实机验证：升级过加成的伐木营地经清理、停用、保存和重载后，物资加成从 +125% 回到原版 +120%，进阶页签消失。

## 0.1.0-beta.3 — 修订号 3 — 2026-10-11

- 模组 ID 和安装目录改为 `spy_industry_evolution`，运行脚本与资源引用同步更新。
- 测试版直接替换旧 ID 与目录；请移除旧版文件夹，避免同时加载两份。

## 0.1.0-beta.2 — 修订号 2 — 2026-10-11

- 公测版名称改为“产业进阶 / Industry Evolution”，页签简称“进阶 / Evolution”；内部模组 ID 保持不变。
- 任务、点数、生产扩张、交通装卸与独立页签包含内测以来的修正。
- 改善升级路线与发展任务选择按钮的可点击视觉效果。
- 精简中英文玩家说明；明确停用模组后保存可能丢失成长进度。

## 0.1.0-beta.1 — 修订号 1 — 2026-10-10

首个内测包。

- 六条工厂成长路线、四类无期限发展任务和逐级点数费用。
- 本厂／全局溢出点、3:1抵扣、满级自动溢出、整厂重置。
- 新原版工厂补贴附加30点及收益提示。
- 小配方高频生产与累计额外产品，奖励暂存和保存读档。
- 无道路产业装卸补偿、工人岗位扩张与原门槛保持。
- 修正货物库存与终端装卸加成重复计算。
- 独立成长页签、原版风格详情与通知、进度条、直接升级。
- 固定任务／重置收费；统一任务短名称与页签顶部外框。

满意时效提升和挑战任务未包含。
