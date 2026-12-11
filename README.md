# hermes-epistemic-loop

一个 [Hermes Agent](https://hermes-agent.nousresearch.com) 技能：把 **ClearAI（[Clearailhc/clearai-dsh](https://github.com/Clearailhc/clearai-dsh)）** 的 Epistemic Loop（认识论循环）方法论移植为 Hermes 原生技能。

A Hermes Agent skill porting the **Epistemic Loop** methodology from ClearAI (a DeepSeek Harness plugin) into a pure-markdown Hermes skill — zero dependencies, works on any Hermes install.

## 它解决什么 / What it solves

让 agent 的研究结论"靠证据挣来"，而不是"自称完成"：

- 每个问题 ≥2 个候选假设，各自带**证伪条件**和**预先写好的预测**（预测全同的步骤没有判别力，必须重做）
- 预测落空 = 异常，异常只有三个去向：解释 / 带理由排除 / 交给人；**不许悄悄解释掉**
- 关闭前强制**停止检查**：每个问题有答案或有理由、每个存活候选/未决异常都写进 open points
- **做事者不裁判自己**：结论由独立评估子代理（`delegate_task`）按标准逐条核验
- 结论带**支持等级**（L2 自测 / L3 独立评估 / L4 人工批准）和适用边界
- 知识沉淀为可复用的领域本体（`clear/ontology/`）与已确立事实（`clear/knowledge/`），被证伪的假设**不删除**

与原版的差异：clearai-dsh 由 DSH 内核**强制**这些约束；本技能是提示词层执行，约束力弱一档，但零依赖、跨平台、任何 Hermes 可用。

## 安装 / Install

### 方式一：让你的 Hermes 自己装（推荐）

直接对你的 Hermes 说：

> 帮我从 https://github.com/jessezhenyu-1973/hermes-epistemic-loop 安装 epistemic-loop 技能

### 方式二：手动

```bash
# Linux / macOS (Hermes 技能目录通常是 ~/.hermes/skills)
git clone https://github.com/jessezhenyu-1973/hermes-epistemic-loop /tmp/hel
cp -r /tmp/hel/skills/epistemic-loop ~/.hermes/skills/research/

# Windows (Hermes 技能目录通常是 %LOCALAPPDATA%\hermes\skills)
git clone https://github.com/jessezhenyu-1973/hermes-epistemic-loop %TEMP%\hel
xcopy /E %TEMP%\hel\skills\epistemic-loop %LOCALAPPDATA%\hermes\skills\research\epistemic-loop\
```

装好后新会话生效，技能索引里应出现 `epistemic-loop`。

## 使用 / Use

对 Hermes 提出需要证据核验的研究/分析任务（尽调、供应商评估、技术结论、根因分析），或直接说：

> 用 epistemic loop 分析：……

普通问答不会触发循环，零开销。

## 结构 / Layout

```
skills/epistemic-loop/SKILL.md   # 技能本体（纯 markdown，无脚本无依赖）
install.sh                       # 一键安装（自动探测 Linux/macOS/Windows 技能目录）
```

## 出处 / Provenance

方法论来自 Clearailhc/clearai-dsh（Apache-2.0）。本仓库仅为方法论的 Hermes 移植，与 ClearAI 官方无关联。原版不声称递归自我改进（RSI），本移植同样不声称。

## License

Apache-2.0（与上游一致）。
