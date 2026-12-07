# War Thunder 自定义瞄具 · T-34-85 (TPO-50)

给中国高级中型坦克 **T-34-85 (TPO-50)** 的自定义瞄具：保留主炮的自动弹道射表，
额外加入 TPO-50 喷火器（燃烧弹 `napalm_tank`）辅助射表，10–170 m。

## 目录

| 文件 | 说明 |
| --- | --- |
| `sights/TPO50.blk` | 瞄具本体（UTF-8 无 BOM + CRLF） |
| `tools/TPO50_preview_tool.html` | 离线预览器：把 .blk 拖进浏览器即可渲染，边改边看，可导出 .blk |
| `preview/TPO50_preview.png` | 版面示意图 |
| `sync.ps1` | 把小改动从游戏目录同步进本仓库（可选） |

## 安装

1. 把 `sights/TPO50.blk` 放到  
   `%USERPROFILE%\Documents\My Games\WarThunder\Saves\<玩家ID>\production\UserSights\all_tanks\`
2. 启动游戏 → 车库选中 T-34-85 (TPO-50) → 选项 → 主要参数 → 陆战设置 → 瞄具界面设置
   → 瞄具准星选 **TPO50** → 保存

## 版面

- 中间：游戏按当前弹种自动计算的主炮射表（200–5200 m，每 400 m 标数字 4–52）
- 横向 ±32 密位刻度 + 中心十字线
- 左侧：TPO-50 喷火射表（10–170 m，数字=米，越往下=抬得越高）
- 喷火刻度带 `move:b = yes`：会随“装表距离”上下移动，可被主横线一根根踩中

## 喷火射表数据来源

客户端 `gamedata/weapons/groundmodels_weapons/tpo_50_flamethrower.blk`：

```
bulletType = "napalm_tank"   speed = 106 m/s
mass = 0.013 kg   caliber = 0.02 m   Cx = 0.43125
```

抬高量按 `a = -0.5*rho*Cx*A/m*|v|*v - g`（rho=1.225，g=9.81）解算，单位与瞄具密位一致：

| 距离 | 10 | 20 | 30 | 40 | 50 | 60 | 80 | 100 | 120 | 150 | 170 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 抬高(密位) | 4.6 | 9.5 | 15.0 | 20.9 | 27.4 | 34.4 | 50.7 | 70.4 | 94.3 | 140.8 | 181.7 |

同一套解算与游戏引擎交叉验证：BR-365 到 2800 m 相差 <2 密位。实车 ТПО-50 喷口初速
也是 106 m/s、最大射程约 180 m，与游戏内一致。

## 注意

- 炮镜 `sightFov = 9.75°`（半视野约 ±170 密位横 / ±96 密位纵）：画面内能看到 10–120 m 的
  刻度，130–170 m 的刻度在画面外（文件里保留）。
- 喷火散布约 ±1.5°（±26 密位），属面杀伤，不必抠精度。

## 相关文档

- 自定义瞄具中文 wiki：<https://3794432.github.io/warthunder_custom_sighting_reticles/>
- 官方 creation_sight：<https://wiki.warthunder.com/cdk/creation_sight>
- 载具页：<https://wiki.warthunder.com/unit/cn_t_34_85_tpo_50>
