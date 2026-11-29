# mindful-thinking：觉察与深度思考

两个给 AI 助手用的 skill，一个练**看见**，一个练**想清楚**。

- **mindful-awareness（觉察练习）**：把禅修、静坐里"只观察、不评判"的功夫带进日常，陪你客观、冷静地看自己的念头、观点、情绪和思绪。
- **deep-thinking（深度思考）**：遇到一个困扰的问题时，按六层思考循环一步一步剖析，最后在几个选项里选出当前条件下相对最优的解。

两者是一对，但不混在一起练：觉察看见思维，深度思考检查思维。静坐时不分析问题；分析问题之前，先看一眼自己的情绪。觉察里发现一个值得深想的念头，可以直接转给 deep-thinking。

## mindful-awareness 会做什么

| 用法 | 什么时候 | 做什么 |
|---|---|---|
| 坐前 / 坐后 | 准备静坐、刚坐完 | 一段数息与念头标记的引导；坐后三个问题，看这次最常来的念头 |
| 当下觉察 | 一个念头、情绪或观点正在上来 | 停一下 → 原样写下 → 拆成事实、感受、解释、评判、想要 → 用无常、缘起、无我或几个自我检验照一照 → 选择怎么安放 |
| 睡前回看 | 一天结束、静坐之前 | 四个问题回看今天最强的念头，再带着它去坐 |
| 每周回看 | 周末 | 从一周的记录里归纳反复出现的念头、触发条件和情绪连锁 |

每次在日记里留一行记录，只记你自己说出的内容。

## deep-thinking 会做什么

六层，一次一层，每层先听你说，再给整理、一个反方和一两个追问，你确认了才往下：

1. **观察**：到底发生了什么？事实、感受、最初的解释分开。
2. **定义**：真正的问题是什么？改写成一句可以回答的话，定下成功标准。
3. **质疑**：我凭什么认为自己是对的？假设、最强的反方、替代解释、偏差。
4. **建模**：背后的结构是什么？变量、反馈、激励、历史。
5. **推演**：列选项（包括"什么都不做"），加权打分、事前验尸、二阶效应，选出相对最优解，写明依赖的假设、置信度、一周内的最小验证、改判信号和回看日期。
6. **反思**：我是怎么想出来的，下次要改什么；到了回看日期再回来复盘。

还有 5~10 分钟的快速模式和月度回看。每次留下一篇思考记录。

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

这些记录很私人，建议放在不进 git 的目录里。

## 目录

```text
.claude-plugin/                       Claude Code 插件与 marketplace 清单
skills/mindful-awareness/
  SKILL.md                            四种用法、原则、记录格式、转给 deep-thinking
  references/lenses.md                念头标签、佛学五个角度、儒道角度、五个自我检验、常见思维惯性
skills/deep-thinking/
  SKILL.md                            六层流程、快速模式、记录、到期回看与月度回看
  references/toolkit.md               各层问题库、偏差清单、决策工具、延伸阅读
  templates/thinking-journal.md       思考记录模板（完整版与快速版）
scripts/install.sh                    软链接到本机各 agent 的 skills 目录
scripts/package.sh                    打包 Claude Desktop 用的 zip
```

## 来源

思路来自我的一篇笔记：[如何训练自己的思考](https://github.com/huqianghui/mindforge/blob/main/book/%E5%A6%82%E4%BD%95%E8%AE%AD%E7%BB%83%E8%87%AA%E5%B7%B1%E7%9A%84%E6%80%9D%E8%80%83.md)。六个思考阶段出自 Linda Elder 与 Richard Paul 的批判性思维发展阶段理论；五个自我检验出自 Julia Galef《侦察兵思维》第 5 章；事前验尸来自 Gary Klein，10 / 10 / 10 来自 Suzy Welch。

这两个 skill 是练习的陪伴，不是心理治疗；遇到持续的强烈痛苦，请联系身边信任的人或专业的心理援助。

## License

MIT
