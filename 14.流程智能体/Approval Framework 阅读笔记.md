# PeopleSoft 9.2 Approval Framework 阅读笔记

> **来源**: Oracle PeopleSoft 9.2 官方文档
> **主题**: 审批框架 (Approval Framework)
> **日期**: 2026-03-31

---

## 一、框架概述

Approval Framework 是 PeopleSoft 提供的工作流审批解决方案，用于处理多用户协作的业务审批流程（如采购申请、职位变更请求等）。

### 核心优势
- 相比传统 PeopleSoft Workflow，**配置更简单**，无需高级 PeopleTools 技术技能
- 通过在线页面定义审批规则，**功能用户可自行维护**
- 支持多种审批特性：行级审批、并行审批、动态审批、自动审批等

---

## 二、用户角色体系

框架涉及三类用户角色：

| 角色 | 职责 |
|------|------|
| **应用开发者** | 注册交易、创建事件处理器类、编写代码启动审批 |
| **功能业务分析师** | 定义审批流程（阶段、路径、步骤）、配置通知规则 |
| **终端用户** | 提交交易、执行审批/拒绝、监控状态 |

---

## 三、审批流程核心结构

### 3.1 三层架构

```
交易 (Transaction)
├── 阶段 (Stage) - 顺序执行，必须完成一个才能进入下一个
│   ├── 路径 (Path) - 并行执行
│   │   └── 步骤 (Step) - 顺序执行，包含审批人/审核人
```

### 3.2 Header vs Line 级审批

| 层级 | 说明 |
|------|------|
| **Header 级** | 针对整个交易（如采购申请单整体） |
| **Line 级** | 针对交易中的具体行项目（如采购申请单中的每一行商品） |

**关键特性**：
- Line 级审批可**独立处理**，部分行拒绝不影响其他行
- Header 审批隐含对所有 Line 的审批
- 支持 Header 和 Line 混合审批流程

---

## 四、审批特性详解

### 4.1 Ad Hoc 审批
- 审批过程中可**动态添加**审批人或审核人
- 仅影响当前审批实例，不改变流程定义
- 支持串行或并行插入

### 4.2 自我审批 (Self-Approval)
- 请求人同时是审批人时，可自动审批
- 可设置**金额限制**等条件控制权限
- 需配置 Self-Approval Criteria

### 4.3 路由到请求人 (Route to Requester)
- 强制请求人**手动审批**（即使启用自我审批）
- 确保请求人确认交易

### 4.4 跳过前置步骤 (Skip Prior Path)
- 如果请求人本身就是审批人，系统可跳过其之前的审批步骤
- 例如：副总裁为自己下单时，跳过前置审批直达其审批步骤

### 4.5 自动审批 (Auto Approval)
- 系统记住审批人的操作，后续相同流程自动应用
- Header 审批后，所有 Line 自动获得相同审批

### 4.6 替代审批人 (Alternate Approver)
- 主审批人缺席时，通知转发给替代人
- 在用户 Profile 中配置日期范围

### 4.7 Push Back（回退）
- 当前审批人可将交易**退回上一步骤**
- 用于请求前置审批人澄清或补充信息
- 仅在路径内有效，第一步无法 Push Back

---

## 五、条件配置 (Criteria)

### 三种条件类型

| 类型 | 说明 |
|------|------|
| **Always True** | 无条件触发 |
| **Application Class** | 通过自定义类逻辑判断 |
| **User Entered** | 基于记录字段值判断（支持金额条件） |

### 条件应用层级
- **Process Definition ID** - 决定使用哪个流程定义
- **Path** - 决定是否执行该路径
- **Step** - 决定该步骤的审批人

---

## 六、动态审批 (Dynamic Approval)

### 核心概念
- 单一步骤定义，系统自动识别审批层级
- 通过**用户列表**和**授权规则**动态生成审批路径

### 关键配置
1. **Check Authorization** - 启用授权验证
2. **Skip Unauthorized Users** - 跳过无权限的审批人

**示例**：金额 10,000 USD 的申请
- 审批人 A 权限 < 1,000 → 跳过
- 审批人 B 权限 < 5,000 → 跳过
- VP 权限 < 25,000 → **实际审批人**

---

## 七、邮件协作 (Email Collaboration)

### EMC 功能
- 发送带交互表单的 HTML 邮件
- 用户无需登录系统即可审批
- 支持附件模式和内嵌模式

### 支持的邮件客户端
- Outlook 2003/2007
- Lotus Notes
- Thunderbird
- Gmail/Yahoo（仅附件模式）

---

## 八、通知与升级管理器 (NEM)

### 功能
- 定时处理通知和升级
- 审批超时后自动升级或重新分配

### 配置要素
- **Timeout Options** - 设置超时时长（天/小时）
- **Escalate Option** - 升级方式：跳过、通知、重新分配

---

## 九、审批监控器 (Approval Monitor)

### 管理员功能
- 查看所有审批交易
- **重新分配** 待审批任务
- **批量审批/拒绝**
- 添加 Ad Hoc 审批人
- 重新提交/重启流程

### 用户监控器
- 仅显示当前用户作为审批人或请求人的交易

---

## 十、核心 PeopleCode 类

### 10.1 LaunchManager 类
用于启动审批流程：

```peoplecode
// 创建并提交审批
&launchMgr = create EOAW_CORE:LaunchManager("ProcessID", &headerRecord, %OperatorId);
&launchMgr.DoSubmit();
```

**关键方法**：
- `DoSubmit()` - 新提交
- `DoReSubmit()` - 重新提交
- `DoRestart()` - 重启运行中的流程
- `DoPreview()` - 预览审批路径

### 10.2 ApprovalManager 类
用于管理审批操作：

```peoplecode
&approvalMgr = create EOAW_CORE:ApprovalManager("ProcessID", &headerRecord, %UserId);
&approvalMgr.DoApprove(&record);
&approvalMgr.DoDeny(&record);
&approvalMgr.DoPushback(&record);
```

### 10.3 ApprovalEventHandler 类
用于处理审批事件回调：

| 事件方法 | 触发时机 |
|----------|----------|
| `OnProcessLaunch` | 流程启动时 |
| `OnHeaderApprove` | Header 审批通过 |
| `OnHeaderDeny` | Header 拒绝 |
| `OnLineApprove` | Line 审批通过 |
| `OnLineDeny` | Line 拒绝 |
| `OnFinalHeaderDeny` | 最终拒绝 |

---

## 十一、关键配置页面

| 页面 | 路径 | 用途 |
|------|------|------|
| Setup Process Definitions | Enterprise Components → Approvals → Approval Process Setup | 定义审批流程（阶段、路径、步骤） |
| Register Transactions | Enterprise Components → Approvals → Transaction Registry | 注册交易、配置通知选项 |
| Configure Transactions | Enterprise Components → Approvals → Transaction Configuration | 配置通知触发规则 |
| User List Definition | Enterprise Components → Approvals → User List Setup | 定义审批人来源（角色/SQL/查询/类） |
| Approval Authorization | Enterprise Components → Approvals → Authorize Approvers | 配置动态审批授权 |

---

## 十二、实施步骤总结

### 配置预定义审批流程
1. 激活 Workflow
2. 定义用户列表
3. 设置审批框架定义
4. 配置审批监控器

### 创建新审批流程
1. 确定交易入口组件
2. 确定审批组件
3. 创建审批交叉引用表（含 `EOAW_XREF_SBR` 子记录）
4. 创建用户视图
5. 开发事件处理器类
6. 编写启动审批代码
7. 编写审批管理代码
8. 定义通知模板
9. 注册交易
10. 配置交易
11. 定义用户列表
12. 设置流程定义
13. 配置监控器

---

## 附录：状态说明

| 状态 | 说明 |
|------|------|
| Approved | 审批通过 |
| Denied | 拒绝（可重新提交） |
| Hard Deny | 强制拒绝（不可重新提交） |
| Pending | 等待审批 |
| Terminated | 流程终止 |
| Initial | 初始状态 |
| Suspended/Pending Denial | 暂停/待拒绝 |

---

## 相关链接

- [[PeopleSoft]]
- [[Workflow]]
- [[审批流程设计]]

---

> 本笔记基于 Oracle PeopleSoft 9.2 Approval Framework 官方文档整理，涵盖框架架构、核心概念、配置方法和开发指南。