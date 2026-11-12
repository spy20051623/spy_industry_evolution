# Industry Evolution / 产业进阶

版本 1.0.0 · 作者 spy / Version 1.0.0 · by spy

[中文](#zh-cn) / [English](#en)

<a id="zh-cn"></a>

## 中文 · 产业进阶

完成工厂发展任务，赚取进阶点，自由发展生产、加成、环保、交通装卸、仓储和岗位。不新增货物，也不依赖其他模组。

在存档的模组列表中启用后，选择工厂并打开「进阶」页签。

### 进阶点

进阶点用于提升工厂的升级路线。每座工厂拥有自己的本厂进阶点；共享进阶点可供所有工厂使用。升级到第几级，就需要消耗几点：例如第 3 级需要 3 点。升级时优先使用本厂点，不足部分每 3 个共享点抵 1 点。

完成发展任务可获得本厂进阶点。启用模组后新出现的原版工厂补贴，完成时给目标工厂额外发放 30 点；城市供货和城际客运补贴完成时额外发放 30 个共享点。工厂所有可用路线升满后，多余及后续获得的本厂点自动转为共享点。

### 升级路线

| 路线 | 等级 | 默认档满级效果 |
| --- | --- | --- |
| 生产扩张 | 15 级 | 生产加速 +120%；每批每种产品额外产出 3 件。 |
| 加成强化 | 10 级 | 现有工人和物资加成效果增强 100%。 |
| 环保改造 | 10 级 | 污染与噪声排放减少 80%。 |
| 交通装卸 | 5 级 | 装卸速度 +200%；有道路运输能力的工厂，厂内道路限速最多 +20 km/h。 |
| 仓储容量 | 5 级 | 库存容量 +100%。 |
| 就业扩张 | 5 级 | 岗位 +150%，工作意愿 +500%。 |

### 发展任务

每座工厂同时只能进行一项发展任务，没有时限；完成或放弃后刷新下一组候选。目标量随工厂和任务档位变化。

| 任务类型 | 目标 |
| --- | --- |
| 原料交付 | 向工厂交付生产所需的原料。 |
| 产品送达 | 将工厂生产的产品送达目的地。 |
| 工人通勤 | 通过公共交通运送工人到工厂。 |
| 增产补给 | 向工厂交付加成物资。 |

| 档位 | 默认接取费用 | 完成奖励 |
| --- | --- | --- |
| 标准 | $1,200,000 | 12 本厂进阶点 |
| 大型 | $3,000,000 | 30 本厂进阶点 |
| 战略 | $6,000,000 | 60 本厂进阶点 |

每座工厂首次接取标准任务时，目标量和费用减半，奖励不变。放弃任务不退费，也不恢复首次优惠。

### 模组配置

在存档的模组选项中调整配置。默认值由作者结合游戏体验与平衡设定，在不显著破坏游戏平衡的前提下改善游玩体验。如无特殊需求，建议保持默认配置。

| 配置 | 调整内容 | 可选档位 |
| --- | --- | --- |
| 任务难度 | 发展任务需要完成的目标量 | 很低、低、默认、高、很高 |
| 发展费用 | 发展任务的接取费用 | 很低、低、默认、高、很高 |
| 加成强度 | 六条升级路线各自的效果强度，可分别调整 | 关闭、很低、低、默认、高、很高 |

**任务调整：** 新配置适用于尚未接取的任务，已接任务保持原条件；完成奖励不变。

**路线关闭：** 关闭该路线的全部效果并禁止升级，保留已有等级；重新开启后按所选强度恢复效果。关闭的路线不计入满级条件。

**效果更新：** 修改加成强度并载入存档后，请解除暂停，等待工厂更新。降低仓储容量会清除超额库存。

### 重置

重置只作用于当前工厂：所有升级等级归零，已投入的进阶点返还为本厂点。费用按返还点数计算，每点 $20,000，最低 $200,000。超过重置后库存容量的货物会被清除。重置不能代替全地图停用。

### 安全停用

在任意工厂的“进阶”页签点击“停用模组”后，解除暂停并继续运行游戏。模组会逐座重建工厂；请保持模组启用，直到页签显示“产业进阶已停用”。无法保留在原版容量内的库存会被清除，进行中的发展任务及已付费用作废。等级和进阶点保留；需要恢复时，点击“重新启用”。若清理中断，请按界面提示处理并点击“重试清理”。

若要永久卸载，请等游戏内停用完成后另存新档，再从该存档的模组列表关闭本模组并载入。建议保留停用前的存档。

### 项目与开发

[GitHub 仓库](https://github.com/spy20051623/spy_industry_evolution)

遇到问题请提供游戏和模组版本、工厂类型、任务或升级状态、复现步骤及截图或日志。

本模组由 spy 与 AI 协作开发。

---

<a id="en"></a>

## English · Industry Evolution

Complete factory tasks, earn Upgrade Points and choose how each industry grows. Six routes cover production, boosts, pollution control, logistics, storage and employment. No new cargo types or mod dependencies are required.

Enable the mod in your save's mod list, then select a factory and open its Evolution tab.

### Upgrade Points

Upgrade Points improve a factory's upgrade routes. Each factory has its own points; Shared Points can be used by any factory. Reaching level 3 costs 3 points, level 4 costs 4, and so on. Factory points are spent first; 3 Shared Points cover 1 point when needed.

Development tasks award factory points. New vanilla factory subsidies generated after enabling the mod grant their target factory 30 extra points on completion. Town supply and intercity passenger subsidies grant 30 Shared Points. Once all available routes at a factory are fully upgraded, its surplus and future points go to the shared pool.

### Upgrade routes

| Route | Levels | Maximum effect (Default) |
| --- | --- | --- |
| Production | 15 | +120% production speed; 3 extra units of each product per cycle. |
| Boosts | 10 | Existing worker and material boosts become 100% stronger. |
| Environment | 10 | 80% less pollution and noise. |
| Logistics | 5 | +200% loading speed; up to +20 km/h internal road speed limit for road-capable industries. |
| Storage | 5 | +100% stock capacity. |
| Employment | 5 | +150% jobs and +500% job appeal. |

### Development tasks

Each factory can run one task at a time, with no deadline. Completing or abandoning it refreshes the available tasks. Targets vary by factory and tier.

| Task type | Goal |
| --- | --- |
| Raw material delivery | Deliver production inputs to the factory. |
| Product delivery | Deliver the factory's products to their destinations. |
| Worker transport | Bring workers to the factory by public transport. |
| Boost material delivery | Deliver boost materials to the factory. |

| Tier | Default acceptance fee | Reward |
| --- | --- | --- |
| Standard | $1,200,000 | 12 factory Upgrade Points |
| Large | $3,000,000 | 30 factory Upgrade Points |
| Strategic | $6,000,000 | 60 factory Upgrade Points |

Each factory's first accepted Standard task has half the target and fee with the full reward. Abandoning a task does not refund the fee or restore this discount.

### Mod settings

Adjust these options in your save’s mod settings. The author has tuned the defaults to improve the experience without significantly disrupting game balance. Keep the defaults unless you have specific needs.

| Setting | What it changes | Options |
| --- | --- | --- |
| Task difficulty | The target amounts for development tasks | Very low, Low, Default, High, Very high |
| Development fees | The cost of accepting development tasks | Very low, Low, Default, High, Very high |
| Upgrade strength | The effects of each of the six upgrade routes, set separately | Off, Very low, Low, Default, High, Very high |

**Task changes:** New settings apply to unaccepted offers. Accepted tasks keep their original terms, and completion rewards stay the same.

**Turning a route off:** Removes all its effects and prevents further upgrades, but keeps its levels. Turn it back on to restore its effects at the selected strength. Disabled routes do not count toward a fully upgraded factory.

**Updating effects:** After changing upgrade strength and loading your save, unpause and let factories update. Reducing storage capacity discards stock that no longer fits.

### Reset

Reset affects only the selected factory: all upgrade levels return to zero, and invested Upgrade Points are returned as factory points. The fee is $20,000 per returned point, with a $200,000 minimum. Stock exceeding the factory's reset capacity is discarded. Reset does not replace map-wide deactivation.

### Safe deactivation

Open any factory's Evolution tab and choose Disable mod. Unpause the game and let it run while the mod rebuilds factories one by one. Keep the mod enabled until the tab reports that Industry Evolution is disabled. Stock that cannot fit within vanilla capacity is discarded, and active tasks and their paid fees are lost. Levels and Upgrade Points remain available; choose Re-enable to restore the upgrades. If cleanup stops, follow the on-screen instructions and choose Retry cleanup.

For permanent removal, wait for in-game deactivation to finish, save to a new slot, then disable the mod in that save's mod list and load it. Keep a save from before deactivation.

### Project and development

[GitHub repository](https://github.com/spy20051623/spy_industry_evolution)

For bug reports, include game and mod versions, industry type, task or upgrade state, steps to reproduce, and relevant screenshots or logs.

Developed by spy in collaboration with AI.
