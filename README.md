# Team Debate

> 多 Agent 并行的决策辩论工作坊。把二选一这类两难决策拆成立论、质询、驳论、结辩和评委裁决，最终产出带反转条件与待验证假设的决策记录——而不是"两边都有道理"。

工作坊规则（给 AI 读）见 [SKILL.md](SKILL.md)。

## 统一维护方式

本目录是**唯一源目录**（workspace 为源，各 agent 的 skills 目录用软链指向这里）：

```
~/workspace/claude-code/skills/team-debate   ← 源文件，在这里修改
~/.claude/skills/team-debate                 → 软链
<其他 agent 的 skills 目录>/team-debate       → 按需软链
```

修改 skill 时只改这里；任何 agent 的副本都不要直接编辑。

## 安装到其他 agent

```bash
# 单个目标
bash ~/workspace/claude-code/skills/team-debate/scripts/install.sh <agent 的 skills 目录>

# 多个目标
bash ~/workspace/claude-code/skills/team-debate/scripts/install.sh \
  <agent A 的 skills 目录> \
  <agent B 的 skills 目录> \
  <其他 agent 的 skills 目录>
```

脚本不会覆盖已存在的实体目录；遇到实体目录会提示先备份移走，避免误删。如果目标已经是正确软链则直接跳过。

也可以手动创建软链：

```bash
ln -s ~/workspace/claude-code/skills/team-debate <agent 的 skills 目录>/team-debate
```

## 使用

在会话里说：

> 用 team-debate 帮我决策：A 是方案 A，B 是方案 B，我纠结的是……

会先确认赛制（竞赛式/审议式）、跑道（快速/常规/深辩）和评判标准，然后按辩论流程推进，最后给出结论页：一句话推荐 + 倾向度 + 三条证据绑定理由 + 反转触发条件。
