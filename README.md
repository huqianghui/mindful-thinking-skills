# mindful-thinking：觉察与深度思考

两个给 AI 助手用的 skill，一个练**看见**，一个练**想清楚**。

- **mindful-awareness（觉察练习）**：把禅修、静坐里"只观察、不评判"的功夫带进日常，陪你客观、冷静地看自己的念头、观点、情绪和思绪。
- **deep-thinking（深度思考）**：一体两面。实战是遇到一个困扰的问题时，按六层思考循环一步一步剖析，最后在几个选项里选出当前条件下相对最优的解；训练是没有急事时，每一层单独练基本功。

两者是一对，但不混在一起练：觉察看见思维，深度思考检查思维。静坐时不分析问题；分析问题之前，先看一眼自己的情绪。觉察里发现一个值得深想的念头，可以直接转给 deep-thinking。

<p align="center">
  <img src="assets/six-layer-thinking-loop.svg" alt="六层思考循环与两种练习模式" width="900">
</p>

左边是 deep-thinking 走的六层思考循环：观察、定义、质疑、建模、推演、反思，每转一圈就把判断和现实之间的偏差拿回来修正下一轮；右边是两种练习模式——禅修只观察、不分析，为循环提供"看见自己"的能力，深度思考每周选一个真正困扰自己的问题走一遍。

## mindful-awareness 会做什么

| 用法 | 什么时候 | 做什么 |
|---|---|---|
| 坐前 / 坐后 | 准备静坐、刚坐完 | 一段数息与念头标记的引导；坐后三个问题，看这次最常来的念头 |
| 当下觉察 | 一个念头、情绪或观点正在上来 | 停一下 → 原样写下 → 拆成事实、感受、解释、评判、想要 → 用无常、缘起、无我或几个自我检验照一照 → 选择怎么安放 |
| 睡前回看 | 一天结束、静坐之前 | 四个问题回看今天最强的念头，再带着它去坐 |
| 每周回看 | 周末 | 从一周的记录里归纳反复出现的念头、触发条件和情绪连锁 |

每次在日记里留一行记录，只记你自己说出的内容。

## deep-thinking 会做什么：一体两面

深度思考有两面：**实战**是遇到一个真实问题时把它想清楚，**训练**是没有急事时练基本功。两面连着——实战结束时它会指出这次最弱的一层，训练就先练那一层；训练优先用你最近实战、觉察记录里的真实素材。

### 实战：把一个问题想清楚

六层，一次一层，每层先听你说，再给整理、一个反方和一两个追问，你确认了才往下：

1. **观察**：到底发生了什么？事实、感受、最初的解释分开。
2. **定义**：真正的问题是什么？改写成一句可以回答的话，定下成功标准。
3. **质疑**：我凭什么认为自己是对的？假设、最强的反方、替代解释、偏差。
4. **建模**：背后的结构是什么？变量、反馈、激励、历史。
5. **推演**：列选项（包括"什么都不做"），你定权重、它打分，再做翻转点检查、失败预演、连锁影响，选出相对最优解，写明依赖的假设、置信度、一周内的最小验证、改判信号和回看日期。
6. **反思**：我是怎么想出来的，下次要改什么；最后给一句教练反馈——这次最弱的是哪一层。到了回看日期再回来复盘。

时间少就说"快速过一下"：五个问题、五分钟，留一份简版记录。

### 训练：练深度思考的基本功

| 怎么说 | 做什么 |
|---|---|
| "练一下深度思考" | 一次 20~30 分钟的专项练习，每层一个：事实与解释分开、把问题重写、写出隐含假设和最强反方（按 1~5 分评）、画因果图、校准预测与多想选项、复盘一个已有结果的决定。你先做，它再给具体到句子的反馈和改进示范 |
| "读书思考" | 读书七问：复述核心主张、作者想解决什么、逻辑链、事实与推断、反例、另一种解释、它改变了我什么；前三问对照原文查复述是否忠实 |
| "开始三十天训练" | 四周各练一个重点，之后接六个月路线，每月一本主书 |
| "做几个预测" | 写一个月内能揭晓的预测并给概率，到期揭晓，统计各档命中率，看自己是过度自信还是不够自信 |
| "训练回顾" | 各层练了几次、哪些达标、校准表、实战里的弱项有没有改善 |

### 本周指导：把两面连起来

说"本周指导"（也适合每周定时跑一次），它会读你的实战、训练和觉察记录，写一份这周的指导：上周做了什么；推荐本周主题和理由（到期的回看优先，其次是反复出现的待深想）；**针对这个主题**写出六层各从哪里入手；本周训练练哪一层、怎么用这个主题当素材；到期要回看的判断。第一行是一句摘要，方便接到通知里。

训练记录按月存一个文件，顶部有"进度"：计划走到第几周、本周重点、待练的弱项、待揭晓的预测。

## 安装

### Claude Code

```text
/plugin marketplace add huqianghui/mindful-thinking-skills
/plugin install mindful-thinking@mindful-thinking
```

或者手动：

```bash
git clone https://github.com/huqianghui/mindful-thinking-skills.git
cd mindful-thinking-skills && scripts/install.sh
```

`install.sh` 会把两个 skill 软链接到 `~/.claude/skills`、`~/.codex/skills`、`~/.copilot/skills`、`~/.agents/skills`，一次装好 Claude Code、Codex 和 GitHub Copilot。以后 `git pull` 就能更新。

> [!NOTE]
> 软链接指向仓库所在目录。Claude Code 在普通权限模式下第一次读取 `references/` 里的文件时可能会弹出授权，选允许即可；也可以在 `~/.claude/settings.json` 的 `permissions.allow` 里加一条 `Read(<仓库路径>/**)`。没有授权时 skill 仍能运行，但会缺少练习细节和工具清单。

### Codex（CLI 与 Desktop）

用上面的 `install.sh`，或者在 Codex 里说：

```text
$skill-installer install https://github.com/huqianghui/mindful-thinking-skills/tree/main/skills/mindful-awareness
$skill-installer install https://github.com/huqianghui/mindful-thinking-skills/tree/main/skills/deep-thinking
```

装好后重启 Codex。

### GitHub Copilot（VS Code、Copilot CLI）

用上面的 `install.sh`，或者把 `skills/` 下的两个目录复制到 `~/.copilot/skills/`（个人）或项目的 `.github/skills/`（团队共享）。

### Claude Desktop / claude.ai

1. 在仓库里运行 `scripts/package.sh`，得到 `dist/mindful-awareness.zip` 和 `dist/deep-thinking.zip`；
2. 打开 **Settings → Capabilities → Skills**，点 **Upload skill**，分别上传两个 zip；
3. 确认两个 skill 都已打开。

## 使用

直接说就会触发，例如：

- "陪我静坐五分钟" / "刚坐完"
- "我现在有点烦，开会时被打断了" / "这个念头一直在绕"
- "回看一下今天的念头" / "这周的觉察回顾"
- "帮我想清楚要不要换个方向" / "本周深度思考" / "快速过一下这个问题"
- "回看上次那个判断" / "月度回看"
- "本周指导" / "这周想什么"
- "练一下深度思考" / "读书思考：刚读完《系统之美》第二章" / "开始三十天训练" / "做几个预测" / "训练回顾"

也可以显式调用：Claude Code 里用 `/mindful-awareness`、`/deep-thinking`，Codex 里用 `$mindful-awareness`、`$deep-thinking`。

## 用起来的几点建议

这些是实际跑过几轮之后的体会：

- **念头写原话，越原越好。** "他根本不尊重我，每次都这样"比"我有点不舒服"有用得多——原话里的"每次""肯定""根本"，正是拆开以后最先松动的地方。
- **想以后再想，就直接说"以后再想"。** 觉察记录会标成 `待深想：<主题>`；周末开新的会话说"本周深度思考"，deep-thinking 会自己找到它接着往下想，不用重新讲一遍。
- **情绪很满的时候，先觉察、再分析。** 带着火气直接进深度思考，前三层基本都在给第一反应找理由。
- **回答可以很短。** 时间紧就说一声，deep-thinking 会把第二到第四层起草好让你确认，起草的部分在记录里会标"skill 草拟"。但真正让判断变化的，往往就在定义和质疑这两层，有时间还是自己答。
- **权重自己给。** 第五层的权重就是你的价值排序；让它代定也可以，但它会照实标"未确认"。看一眼它给的翻转点：离你的权重很近，就先去做验证，别急着定。
- **做完那一周的最小验证，到回看日期再回来。** 想清楚只是一半，回看时把结果对照当时的判断，才知道这次是判断问题、执行问题，还是运气。
- **静坐时只坐，不想问题。** 坐完再说"坐完了"，把这次看到的念头记一行就好。

## 记录写在哪里

两个 skill 都会先看当前项目的 `CLAUDE.md` / `AGENTS.md` 有没有约定记录位置，有就照做；没有约定时问你一次，默认写到：

- 觉察记录：`./journal/awareness/YYYY-MM.md`（每次一行）
- 思考记录：`./journal/thinking/YYYY-MM-DD-主题.md`（每个问题一篇）
- 训练记录：思考记录目录下的 `训练/YYYY-MM.md`（每月一个文件）

这些记录很私人，建议放在不进 git 的目录里。

## 目录

```text
.claude-plugin/                       Claude Code 插件与 marketplace 清单
skills/mindful-awareness/
  SKILL.md                            四种用法、原则、记录格式、转给 deep-thinking
  references/lenses.md                念头标签、佛学五个角度、儒道角度、五个自我检验、常见思维惯性
skills/deep-thinking/
  SKILL.md                            一体两面的入口；实战六层、快速模式、教练反馈、记录、回看
  references/toolkit.md               各层问题库、偏差清单、决策工具、延伸阅读
  references/training.md              训练：六个专项练习、读书七问、校准、训练计划与回顾、题库
  references/weekly-guide.md          本周指导：读记录、怎么判断、指导的格式
  templates/thinking-journal.md       思考记录模板（完整版与快速版）
scripts/install.sh                    软链接到本机各 agent 的 skills 目录
scripts/package.sh                    打包 Claude Desktop 用的 zip
```

## 来源与延伸阅读

两个 skill 里的方法都有出处，想读原文的可以从这里开始。中文版书名以国内常见译本为准。

### 共同的出发点

- 我的笔记：[如何训练自己的思考](https://github.com/huqianghui/mindforge/blob/main/book/%E5%A6%82%E4%BD%95%E8%AE%AD%E7%BB%83%E8%87%AA%E5%B7%B1%E7%9A%84%E6%80%9D%E8%80%83.md)——六层思考循环、读书七问、禅修与思辨两种模式、书单和训练计划的完整说明
- Linda Elder、Richard Paul：[Critical Thinking Development: A Stage Theory](https://www.criticalthinking.org/pages/critical-thinking-development-a-stage-theory/483)——"思考的六个阶段"（不反思的思考者到大师级思考者）的出处

### mindful-awareness 用到的

| 来源 | skill 里用到的地方 |
|---|---|
| 安般念（观呼吸）：[Ānāpānasati](https://en.wikipedia.org/wiki/Anapanasati) | 坐前引导的数息、回到呼吸 |
| 《金刚经》：[CBETA 原文](https://cbetaonline.dila.edu.tw/zh/T0235) | "应无所住而生其心"：这个念头住在哪里了 |
| 王阳明《传习录》：[介绍](https://zh.wikipedia.org/wiki/%E4%BC%A0%E4%B9%A0%E5%BD%95) | 省察克治（念头起时就看见）、事上磨（觉察也在事上） |
| 《道德经》：[原文](https://ctext.org/dao-de-jing/zhs) | 第十六章"致虚极，守静笃"：情绪满时先静下来再看 |
| Julia Galef《侦察兵思维》（*The Scout Mindset*，2021）：[介绍](https://en.wikipedia.org/wiki/The_Scout_Mindset) | 第 5 章的五个自我检验：双重标准、局外人、观点一致性、选择性怀疑、现状偏向 |
| David Burns《伯恩斯新情绪疗法》（*Feeling Good*，1980）：[介绍](https://en.wikipedia.org/wiki/Feeling_Good:_The_New_Mood_Therapy) | "常见的思维惯性"清单（非黑即白、读心、灾难化、贴标签等），只用来命名，不作诊断 |

### deep-thinking 用到的书

| 书 | 中文版 | skill 里用到的地方 |
|---|---|---|
| Stella Cottrell, [*Critical Thinking Skills*](https://www.bloomsbury.com/us/critical-thinking-skills-9781350322585)（第 4 版，2023） | 《批判性思维训练手册》 | L3 的论证分析、隐含假设、证据评估；读书七问；训练第 1 月主书 |
| Carl Sagan, [*The Demon-Haunted World*](https://en.wikipedia.org/wiki/The_Demon-Haunted_World)（1995） | 《魔鬼出没的世界》 | 区分事实与推断、证据意识 |
| Daniel Kahneman, [*Thinking, Fast and Slow*](https://en.wikipedia.org/wiki/Thinking,_Fast_and_Slow)（2011） | 《思考，快与慢》 | L3 偏差清单（锚定、可得性、过度自信等） |
| Julia Galef, [*The Scout Mindset*](https://en.wikipedia.org/wiki/The_Scout_Mindset)（2021） | 《侦察兵思维》 | 做侦察兵不做士兵、动机性推理、给判断标置信度；训练第 2 月主书 |
| Donella Meadows, [*Thinking in Systems*](https://en.wikipedia.org/wiki/Thinking_In_Systems:_A_Primer)（2008） | 《系统之美》 | L4 变量、增强与调节回路、延迟；因果图练习；训练第 3 月主书 |
| Peter Senge, [*The Fifth Discipline*](https://en.wikipedia.org/wiki/The_Fifth_Discipline)（1990） | 《第五项修炼》 | L4 心智模式与系统结构 |
| Annie Duke, [*Thinking in Bets*](https://www.annieduke.com/books/)（2018） | 《对赌》 | L6 决策质量与结果好坏分开看；复盘练习 |
| Philip Tetlock、Dan Gardner, [*Superforecasting*](https://en.wikipedia.org/wiki/Superforecasting:_The_Art_and_Science_of_Prediction)（2015） | 《超预测》 | L5 概率判断与校准预测练习 |
| Jostein Gaarder, [*Sophie's World*](https://en.wikipedia.org/wiki/Sophie%27s_World)（1991） | 《苏菲的世界》 | 哲学史的整体地图（延伸阅读） |
| Marcus Aurelius, *Meditations*：[英译全文](https://en.wikisource.org/wiki/Meditations) | 《沉思录》 | 观察自己的情绪、判断与责任，和静坐时的观察相通 |
| Bertrand Russell, *The Problems of Philosophy*（1912）：[全文](https://en.wikisource.org/wiki/The_Problems_of_Philosophy) | 《哲学问题》 | 从知识与真理的基础审视习以为常的判断；训练第 4 月可选主书 |

### deep-thinking 用到的方法

- **失败预演**（pre-mortem）：Gary Klein, [Performing a Project Premortem](https://hbr.org/2007/09/performing-a-project-premortem)，*Harvard Business Review*，2007
- **10 / 10 / 10**：Suzy Welch, [*10-10-10: A Life-Transforming Idea*](https://www.goodreads.com/en/book/show/6314637-10-10-10)（2009）
- **撤得回与撤不回的决定**（two-way door / one-way door）：Jeff Bezos, [2016 Letter to Shareholders](https://www.aboutamazon.com/news/company-news/2016-letter-to-shareholders)
- **反过来想**（inversion）：查理·芒格常用的思路，源自数学家雅可比的"反过来，总是反过来"
- **对方认可的反方**（ideological Turing test）：Bryan Caplan 提出，把反方讲到持反方观点的人认可为止；L3 反方练习的评分标准

这两个 skill 是练习的陪伴，不是心理治疗；遇到持续的强烈痛苦，请联系身边信任的人或专业的心理援助。

## License

MIT
