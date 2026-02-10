# IETF工作组采纳个人草案流程指南

## 📋 概述

本文档说明如何将个人草案（individual draft）`draft-ling-sidrops-rov-tag-profile-00` 提交给 SIDROPS 工作组，并使其被采纳为工作组草案（working group draft）。

---

## 🎯 完整流程步骤

### 阶段1: 准备和提交个人草案

#### 1.1 确保草案质量 ✅
- [x] 文档格式符合IETF标准
- [x] 技术方案完整
- [x] 安全考虑充分
- [x] IANA考虑部分完整
- [x] 引用正确

**当前状态**: 您的草案已经符合这些要求（根据审查报告）

#### 1.2 首次提交到IETF Datatracker

**方法1: 使用GitHub Actions（推荐）**

```bash
# 1. 确保所有更改已提交
git add .
git commit -m "Prepare draft-00 for submission"

# 2. 推送到远程仓库
git push origin main

# 3. 创建带注释的tag（使用您的邮箱）
git tag -a draft-ling-sidrops-rov-tag-profile-00 \
  -m "Initial submission of ROV_TAG profile draft"

# 4. 推送tag（这会触发CI自动提交）
git push origin draft-ling-sidrops-rov-tag-profile-00
```

**方法2: 手动提交**

```bash
# 1. 生成XML文件
make next

# 2. 访问 https://datatracker.ietf.org/submit/
# 3. 上传生成的 versioned/draft-ling-sidrops-rov-tag-profile-00.xml
```

**重要**: 
- 确保您的邮箱地址已在 [datatracker](https://datatracker.ietf.org/accounts/profile/) 注册并验证
- 提交后，您会收到确认邮件

---

### 阶段2: 在工作组中推广草案

#### 2.1 在工作组邮件列表中介绍草案

**发送到**: `sidrops@ietf.org`

**邮件模板**:

```
Subject: [SIDROPS] Individual draft: ROV Deployment Transparency Profile

Dear SIDROPS WG,

I would like to introduce an individual draft that may be of interest 
to the working group:

Title: A Profile for ROV Deployment Transparency
Document: draft-ling-sidrops-rov-tag-profile-00
Authors: Sitong Ling, Ke Xu, Qi Li, Zhuotao Liu, Xiaoliang Wang

Abstract:
This document defines a profile for ROV Deployment Transparency (ROV_TAG) 
objects used in the Resource Public Key Infrastructure (RPKI). An ROV_TAG 
is a CMS protected, digitally signed object through which an Autonomous 
System (AS) that has deployed Route Origin Validation (ROV) can declare 
its ROV deployment status and, optionally, commit to always performing 
ROV validation.

The draft addresses two problems in partial ROV deployment scenarios:
1. Security vulnerabilities when upstream ASes haven't deployed ROV
2. Validation redundancy where each AS independently re-validates ROV

Key features:
- Enables secure path selection based on ROV deployment status
- Enables trust chain propagation optimizations (optional)
- Follows RFC6488 template for RPKI signed objects
- Backward compatible with existing RPKI implementations

The draft is available at:
- Datatracker: https://datatracker.ietf.org/doc/draft-ling-sidrops-rov-tag-profile/
- GitHub: [您的仓库URL]

I would appreciate feedback from the working group and would like to 
request consideration for adoption as a working group document.

Best regards,
[您的名字]
```

#### 2.2 在工作组会议上介绍（如果有机会）

- 关注 SIDROPS 工作组的会议安排（通常在 IETF 会议期间）
- 准备简短的演示（5-10分钟）
- 重点说明：
  - 问题陈述
  - 技术方案
  - 与现有标准的关系（RFC6488）
  - 潜在的应用场景

---

### 阶段3: 工作组审查和讨论

#### 3.1 等待工作组反馈

工作组成员可能会：
- 提出技术问题
- 建议修改
- 表达支持或反对意见
- 要求澄清某些部分

**建议**:
- 积极回应所有反馈
- 根据反馈及时更新草案
- 保持开放和合作的态度

#### 3.2 根据反馈更新草案

```bash
# 更新草案内容后
git add draft-ling-sidrops-rov-tag-profile.md
git commit -m "Address WG feedback: [描述更改]"
git push origin main

# 如果工作组要求新版本，创建新版本tag
git tag -a draft-ling-sidrops-rov-tag-profile-01 \
  -m "Address WG feedback"
git push origin draft-ling-sidrops-rov-tag-profile-01
```

---

### 阶段4: 正式采纳流程

#### 4.1 工作组主席发起采纳投票（Call for Adoption）

当工作组主席认为草案已经得到足够的讨论和支持时，会发起正式的采纳投票。

**采纳投票通常包括**:
- 草案的简要说明
- 采纳的理由
- 投票期限（通常2-3周）
- 要求工作组成员表达意见

#### 4.2 达成Rough Consensus

根据 RFC 7221，工作组采纳需要达成 **"rough consensus"**：
- 绝大多数关心此事的成员同意
- 少数派有机会表达担忧
- 工作组主席判断是否达成共识

**注意**: Rough consensus 不是一致同意，而是"非常大的多数"同意。

#### 4.3 采纳决定

如果达成共识，工作组主席会宣布草案被采纳。

---

### 阶段5: 转换为工作组草案

#### 5.1 重命名草案

工作组草案的命名格式: `draft-ietf-sidrops-rov-tag-profile-00`

**需要修改的地方**:
1. 文件名: `draft-ling-sidrops-rov-tag-profile.md` → `draft-ietf-sidrops-rov-tag-profile.md`
2. 文档头部的 `docname` 字段:
   ```yaml
   docname: draft-ietf-sidrops-rov-tag-profile-00
   ```
3. 工作组成员字段（如果适用）:
   ```yaml
   workgroup: SIDROPS
   ```

#### 5.2 转移仓库到工作组组织

**最佳方案: 转移仓库**

1. 联系 SIDROPS 工作组主席，请求将您添加到工作组 GitHub 组织
2. 在仓库设置中转移仓库到工作组组织:
   - Settings → Danger Zone → Transfer ownership
   - 转移到工作组组织（如 `sidrops-wg`）

**备选方案: 复制历史**

如果无法转移，可以复制仓库历史（见 `doc/ADOPTING.md`）

#### 5.3 提交工作组草案的 -00 版本

```bash
# 重命名后，提交新的工作组草案版本
git tag -a draft-ietf-sidrops-rov-tag-profile-00 \
  -m "First WG version after adoption"
git push origin draft-ietf-sidrops-rov-tag-profile-00
```

---

## ⏱️ 时间线估计

| 阶段 | 预计时间 | 说明 |
|------|---------|------|
| 准备和首次提交 | 1-2周 | 确保草案质量，提交到datatracker |
| 工作组讨论 | 1-3个月 | 邮件列表讨论，可能需要在会议上介绍 |
| 根据反馈更新 | 持续 | 根据反馈迭代更新草案 |
| 采纳投票 | 2-3周 | 工作组主席发起的正式投票期 |
| 转换为WG草案 | 1-2周 | 重命名、转移仓库、提交-00版本 |
| **总计** | **3-6个月** | 取决于工作组活跃度和反馈量 |

---

## 📝 检查清单

### 提交前检查 ✅

- [x] 草案格式符合IETF标准
- [x] 所有必需章节完整（Introduction, Security, IANA等）
- [x] 引用正确
- [x] 技术方案清晰
- [x] 安全考虑充分

### 工作组采纳前检查

- [ ] 草案已在datatracker上公开
- [ ] 已在工作组邮件列表中介绍
- [ ] 已回应工作组反馈
- [ ] 已根据反馈更新草案
- [ ] 获得足够的工作组支持

### 转换为WG草案后检查

- [ ] 草案已重命名为工作组格式
- [ ] 仓库已转移到工作组组织（或已复制）
- [ ] 已提交工作组草案的-00版本
- [ ] 已更新所有相关链接

---

## 🔗 重要资源

1. **IETF Datatracker**: https://datatracker.ietf.org/
2. **SIDROPS工作组**: https://datatracker.ietf.org/wg/sidrops/about/
3. **工作组邮件列表**: sidrops@ietf.org
4. **RFC 7221**: Handling of Internet-Drafts by IETF Working Groups
5. **IETF流程指南**: https://www.ietf.org/process/wgs/

---

## 💡 建议和最佳实践

1. **提前准备**: 在正式提交前，可以先与工作组主席或活跃成员私下讨论
2. **保持活跃**: 积极参与工作组讨论，建立信任
3. **及时响应**: 快速回应反馈，展示承诺
4. **文档质量**: 确保文档质量高，减少后续修改工作量
5. **耐心等待**: 工作组采纳可能需要时间，保持耐心

---

## ❓ 常见问题

**Q: 如果工作组不采纳怎么办？**
A: 可以继续作为个人草案维护，或者根据反馈修改后再次尝试。

**Q: 采纳后还能修改吗？**
A: 可以，但重大修改需要工作组共识。

**Q: 需要实现代码吗？**
A: 不是必须的，但有实现可以增加采纳的可能性。

**Q: 如何联系工作组主席？**
A: 通过工作组邮件列表或查看datatracker上的工作组信息。

---

**最后更新**: 2026-02-05
**文档版本**: 1.0
