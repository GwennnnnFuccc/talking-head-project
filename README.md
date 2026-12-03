# edit-talking-head

真人口播视频剪辑技能。用户只需提供带本人原声的出镜视频，即可按统一目录和分阶段流程，完成从语义粗剪到剪映工程交付的全流程。

## 一句话安装（Windows PowerShell）

```powershell
irm https://raw.githubusercontent.com/GwennnnnFuccc/talking-head-project/main/install.ps1 | iex
```

脚本会自动识别技能目录（优先 `Doubao\skills`，其次 `.agents\skills`），有 Git 用 Git 安装、没有则自动下载压缩包，检测到旧版本会先备份。安装后新开一个 Agent 会话，说“给我新建一期口播项目”即可使用。

已装 Git 也可以直接克隆：

```powershell
git clone https://github.com/GwennnnnFuccc/talking-head-project.git "$env:USERPROFILE\Doubao\skills\edit-talking-head"
```

## 触发口令

- 新建一期：“给我新建一期口播项目”
- 继续已有项目：“用我的口播流程，继续这个项目”

脚本、参考截图、参考视频均可选，最低只需要一条带同期人声的原片。

## 工作流程

1. 建目录：按模板补齐文件，重复运行保留已有内容
2. 语义粗剪：转写原声，剪掉重复、口误、跑题，输出删留记录与时码对照
3. 参考拆解与分镜：截图看静态构图，视频按时码拆运镜切点，输出 SRT、分镜草案和素材缺口
4. 动态样片：选一段完整意思的内容用本人原声试剪，正常速度验证推近、切镜和小窗
5. 全片交付：真人、B-roll、动效、字幕分轨，输出成片、独立 SRT 和可编辑剪映草稿

## 三项基本工作方法

- 镜头规划：按完整意思逐段规划镜头、切点与素材缺口
- 动态试片：全片开工前先做带原声的动态样片验证剪法
- 局部返修：只改动受影响部分并另存版本，已确认内容不推倒重来

## 仓库结构

| 路径 | 内容 |
| --- | --- |
| SKILL.md | 技能总控：触发条件、阶段判断、每步交付物 |
| install.ps1 | 一键安装脚本 |
| assets/project-template/ | 新项目的目录模板、AGENTS.md、设计规则和表格模板 |
| references/ | 参考拆解方法、工具调用说明、开工指令口令 |
