# 🏰 数学宫殿 Math Palace Web

> 一个基于 React + Phaser 3 + Express + MongoDB 开发的数学学习游戏网页应用
> 
> 开发者: 芋圆 (9岁)
> 项目启动时间: 2025年11月

## 📖 项目简介

数学宫殿是一款将小学数学知识转化为可视化闯关游戏的网页应用。通过角色成长、装备系统、关卡挑战等游戏化设计,让数学学习变得有趣且充满成就感。

## 🎯 技术栈

### 前端
- **React 18** - 现代化UI框架
- **Phaser 3** - 专业的HTML5游戏引擎
- **React Router** - 路由管理
- **Axios** - HTTP请求
- **TailwindCSS** - 样式框架

### 后端
- **Express** - Node.js Web框架
- **MongoDB** - NoSQL数据库
- **Mongoose** - MongoDB对象建模
- **JWT** - 身份认证
- **bcrypt** - 密码加密

## 🏗️ 项目结构

\`\`\`
math-palace-web/
├── frontend/              # React前端
│   ├── src/
│   │   ├── components/   # React组件
│   │   ├── games/        # 游戏模块
│   │   ├── phaser/       # Phaser场景
│   │   ├── assets/       # 静态资源
│   │   └── services/     # API服务
│   └── package.json
├── backend/              # Express后端
│   ├── src/
│   │   ├── routes/       # API路由
│   │   ├── models/       # 数据模型
│   │   └── controllers/  # 控制器
│   ├── questions/        # 题库JSON
│   └── package.json
└── docs/                 # 文档
\`\`\`

## 🚀 快速开始

### 环境要求
- Node.js 16+
- MongoDB 5+
- npm 或 yarn

### 安装依赖

**前端:**
\`\`\`bash
cd frontend
npm install
\`\`\`

**后端:**
\`\`\`bash
cd backend
npm install
\`\`\`

### 运行项目

**开发模式:**

终端1 - 启动后端:
\`\`\`bash
cd backend
npm run dev
\`\`\`

终端2 - 启动前端:
\`\`\`bash
cd frontend
npm start
\`\`\`

前端访问: http://localhost:3000
后端API: http://localhost:5000

## 🎮 首期开发: 时间神殿

### 7个关卡规划

1. **时钟射击** - 认识时刻
2. **时间赛跑** - 时间计算
3. **分秒挑战** - 秒的认识
4. **时间排序** - 时间比较
5. **24小时制** - 时间制式
6. **时间应用** - 实际问题
7. **时间BOSS** - 综合挑战

### 开发优先级
- [x] 项目结构搭建
- [ ] 后端API基础框架
- [ ] 前端React应用框架
- [ ] Phaser游戏引擎集成
- [ ] 时间神殿-关卡1开发
- [ ] 用户认证系统
- [ ] 数据持久化

## 💡 设计理念

- **成就感驱动**: 即时反馈和奖励激发学习动力
- **探索式学习**: 鼓励尝试、允许犯错
- **可视化呈现**: 抽象概念具象化
- **游戏化思维**: 让数学学习像玩游戏一样有趣

## 🌟 特别感谢

感谢妈妈的专业指导和小伙伴们的测试反馈!

---

**让数学学习成为一场网页冒险!** 🎯✨
