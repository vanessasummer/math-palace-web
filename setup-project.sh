#!/bin/bash

# 数学宫殿网页版 - 一键建立脚本
# 作者: 芋圆(9岁) + AI助手
# 日期: 2025-11-24

echo "🏰 开始建立数学宫殿网页版项目..."
echo ""

# 建立前端目录结构
echo "📁 建立前端目录..."
mkdir -p frontend/src/{components,games/TimeTemple,phaser/scenes,assets/{images,sounds,fonts},styles,utils,services}
mkdir -p frontend/public

# 建立后端目录结构
echo "📁 建立后端目录..."
mkdir -p backend/src/{routes,models,controllers,middleware,utils}
mkdir -p backend/questions/grade3

# 建立文档目录
echo "📁 建立文档目录..."
mkdir -p docs

# 建立根目录文件
echo "📝 建立配置文件..."

# 根目录 README
cat > README.md << 'EOF'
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
EOF

# 前端 package.json
cat > frontend/package.json << 'EOF'
{
  "name": "math-palace-frontend",
  "version": "1.0.0",
  "description": "数学宫殿前端应用",
  "private": true,
  "dependencies": {
    "react": "^18.2.0",
    "react-dom": "^18.2.0",
    "react-router-dom": "^6.20.0",
    "phaser": "^3.60.0",
    "axios": "^1.6.2",
    "react-scripts": "5.0.1"
  },
  "scripts": {
    "start": "react-scripts start",
    "build": "react-scripts build",
    "test": "react-scripts test",
    "eject": "react-scripts eject"
  },
  "eslintConfig": {
    "extends": [
      "react-app"
    ]
  },
  "browserslist": {
    "production": [
      ">0.2%",
      "not dead",
      "not op_mini all"
    ],
    "development": [
      "last 1 chrome version",
      "last 1 firefox version",
      "last 1 safari version"
    ]
  }
}
EOF

# 后端 package.json
cat > backend/package.json << 'EOF'
{
  "name": "math-palace-backend",
  "version": "1.0.0",
  "description": "数学宫殿后端API",
  "main": "src/server.js",
  "scripts": {
    "start": "node src/server.js",
    "dev": "nodemon src/server.js",
    "test": "echo \"Error: no test specified\" && exit 1"
  },
  "keywords": ["math", "education", "game"],
  "author": "芋圆",
  "license": "MIT",
  "dependencies": {
    "express": "^4.18.2",
    "mongoose": "^8.0.3",
    "cors": "^2.8.5",
    "dotenv": "^16.3.1",
    "bcryptjs": "^2.4.3",
    "jsonwebtoken": "^9.0.2"
  },
  "devDependencies": {
    "nodemon": "^3.0.2"
  }
}
EOF

# 前端入口文件
cat > frontend/src/index.js << 'EOF'
import React from 'react';
import ReactDOM from 'react-dom/client';
import './styles/index.css';
import App from './App';

const root = ReactDOM.createRoot(document.getElementById('root'));
root.render(
  <React.StrictMode>
    <App />
  </React.StrictMode>
);
EOF

# 前端主应用
cat > frontend/src/App.js << 'EOF'
import React from 'react';
import { BrowserRouter as Router, Routes, Route } from 'react-router-dom';
import Home from './components/Home';
import TimeTemple from './games/TimeTemple/TimeTemple';

function App() {
  return (
    <Router>
      <div className="App">
        <Routes>
          <Route path="/" element={<Home />} />
          <Route path="/time-temple" element={<TimeTemple />} />
        </Routes>
      </div>
    </Router>
  );
}

export default App;
EOF

# 前端首页组件
cat > frontend/src/components/Home.js << 'EOF'
import React from 'react';
import { Link } from 'react-router-dom';

function Home() {
  return (
    <div className="home-container">
      <h1>🏰 欢迎来到数学宫殿</h1>
      <p>开发者: 芋圆 (9岁)</p>
      <div className="temple-list">
        <Link to="/time-temple" className="temple-card">
          <h2>⏰ 时间神殿</h2>
          <p>7个关卡 等你挑战!</p>
        </Link>
      </div>
    </div>
  );
}

export default Home;
EOF

# 前端样式文件
cat > frontend/src/styles/index.css << 'EOF'
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Oxygen',
    'Ubuntu', 'Cantarell', 'Fira Sans', 'Droid Sans', 'Helvetica Neue',
    sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  min-height: 100vh;
}

.home-container {
  text-align: center;
  padding: 50px 20px;
  color: white;
}

.home-container h1 {
  font-size: 3rem;
  margin-bottom: 20px;
  text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
}

.temple-list {
  display: flex;
  justify-content: center;
  flex-wrap: wrap;
  gap: 30px;
  margin-top: 50px;
}

.temple-card {
  background: rgba(255, 255, 255, 0.9);
  color: #333;
  padding: 40px;
  border-radius: 20px;
  text-decoration: none;
  transition: transform 0.3s;
  box-shadow: 0 8px 20px rgba(0,0,0,0.2);
  min-width: 250px;
}

.temple-card:hover {
  transform: translateY(-10px);
}

.temple-card h2 {
  font-size: 2rem;
  margin-bottom: 10px;
}

#game-container {
  width: 100%;
  height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
}
EOF

# 前端HTML模板
cat > frontend/public/index.html << 'EOF'
<!DOCTYPE html>
<html lang="zh-CN">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="theme-color" content="#000000" />
    <meta name="description" content="数学宫殿 - 让数学学习变得有趣" />
    <title>数学宫殿</title>
  </head>
  <body>
    <noscript>您需要启用JavaScript才能运行此应用。</noscript>
    <div id="root"></div>
  </body>
</html>
EOF

# 后端服务器入口
cat > backend/src/server.js << 'EOF'
const express = require('express');
const cors = require('cors');
const dotenv = require('dotenv');

dotenv.config();

const app = express();

// 中间件
app.use(cors());
app.use(express.json());

// 基础路由
app.get('/', (req, res) => {
  res.json({ 
    message: '欢迎来到数学宫殿API',
    developer: '芋圆',
    version: '1.0.0'
  });
});

// 健康检查
app.get('/health', (req, res) => {
  res.json({ status: 'OK', timestamp: new Date() });
});

// 启动服务器
const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
  console.log(`🏰 数学宫殿后端服务器运行在端口 ${PORT}`);
});
EOF

# 后端环境变量模板
cat > backend/.env.example << 'EOF'
# 服务器配置
PORT=5000
NODE_ENV=development

# MongoDB配置
MONGODB_URI=mongodb://localhost:27017/math-palace

# JWT密钥
JWT_SECRET=your-secret-key-here

# 其他配置
CORS_ORIGIN=http://localhost:3000
EOF

# 时间神殿题库示例
cat > backend/questions/grade3/time-level1.json << 'EOF'
{
  "temple_id": "time_temple",
  "temple_name": "时间神殿",
  "level_id": 1,
  "level_name": "时钟射击",
  "difficulty": "easy",
  "description": "认识时刻 - 在4个时钟中找出正确的时间",
  "questions": [
    {
      "id": 1,
      "question": "找出显示 3:00 的时钟",
      "correct_time": { "hour": 3, "minute": 0 },
      "distractors": [
        { "hour": 6, "minute": 0 },
        { "hour": 9, "minute": 0 },
        { "hour": 12, "minute": 0 }
      ],
      "explanation": "3:00是3点整,时针指向3,分针指向12"
    },
    {
      "id": 2,
      "question": "找出显示 6:00 的时钟",
      "correct_time": { "hour": 6, "minute": 0 },
      "distractors": [
        { "hour": 3, "minute": 0 },
        { "hour": 9, "minute": 0 },
        { "hour": 12, "minute": 0 }
      ],
      "explanation": "6:00是6点整,时针指向6,分针指向12"
    }
  ]
}
EOF

# 工作区建立指南
cat > docs/工作区建立指南.md << 'EOF'
# 🛠️ 数学宫殿网页版 - 工作区建立指南

## 📋 建立方式

### 方式一: 使用一键脚本 (推荐)

\`\`\`bash
# 进入项目根目录
cd math-palace-web

# 赋予执行权限
chmod +x setup-project.sh

# 运行建立脚本
./setup-project.sh
\`\`\`

### 方式二: 手动建立

按照本文档后续章节逐步建立各个目录和文件。

## 📁 完整目录结构

\`\`\`
math-palace-web/
├── frontend/                    # React前端应用
│   ├── public/
│   │   └── index.html          # HTML模板
│   ├── src/
│   │   ├── components/         # React组件
│   │   │   ├── Home.js        # 首页
│   │   │   ├── Login.js       # 登录页
│   │   │   └── ...
│   │   ├── games/              # 游戏模块
│   │   │   └── TimeTemple/    # 时间神殿
│   │   │       ├── TimeTemple.js
│   │   │       └── Level1.js
│   │   ├── phaser/             # Phaser游戏引擎
│   │   │   └── scenes/        # 游戏场景
│   │   │       ├── ClockScene.js
│   │   │       └── ...
│   │   ├── assets/             # 静态资源
│   │   │   ├── images/
│   │   │   ├── sounds/
│   │   │   └── fonts/
│   │   ├── styles/             # 样式文件
│   │   │   └── index.css
│   │   ├── services/           # API服务
│   │   │   └── api.js
│   │   ├── utils/              # 工具函数
│   │   ├── App.js             # 主应用
│   │   └── index.js           # 入口文件
│   ├── package.json
│   └── README.md
│
├── backend/                     # Express后端服务
│   ├── src/
│   │   ├── routes/             # API路由
│   │   │   ├── auth.js        # 认证路由
│   │   │   ├── questions.js   # 题目路由
│   │   │   └── progress.js    # 进度路由
│   │   ├── models/             # 数据模型
│   │   │   ├── User.js        # 用户模型
│   │   │   ├── Progress.js    # 进度模型
│   │   │   └── Score.js       # 分数模型
│   │   ├── controllers/        # 控制器
│   │   │   └── ...
│   │   ├── middleware/         # 中间件
│   │   │   └── auth.js        # 认证中间件
│   │   ├── utils/              # 工具函数
│   │   └── server.js          # 服务器入口
│   ├── questions/              # 题库JSON文件
│   │   └── grade3/
│   │       ├── time-level1.json
│   │       ├── time-level2.json
│   │       └── ...
│   ├── .env.example           # 环境变量示例
│   ├── package.json
│   └── README.md
│
├── docs/                        # 项目文档
│   ├── 工作区建立指南.md       # 本文件
│   ├── 数学宫殿项目简报.md
│   ├── API文档.md
│   └── 开发日志.md
│
├── .gitignore
├── setup-project.sh            # 一键建立脚本
└── README.md                   # 项目主文档
\`\`\`

## 🚀 下一步操作

### 1. 安装前端依赖

\`\`\`bash
cd frontend
npm install
\`\`\`

这将安装:
- React 18
- React Router
- Phaser 3
- Axios
- 其他必要依赖

### 2. 安装后端依赖

\`\`\`bash
cd backend
npm install
\`\`\`

这将安装:
- Express
- Mongoose
- CORS
- JWT
- bcrypt
- 其他必要依赖

### 3. 配置MongoDB

**选项A: 本地MongoDB**
\`\`\`bash
# 确保MongoDB已安装并运行
mongod
\`\`\`

**选项B: MongoDB Atlas (云数据库)**
1. 访问 https://www.mongodb.com/cloud/atlas
2. 注册免费账号
3. 建立集群
4. 获取连接字符串

### 4. 配置环境变量

\`\`\`bash
cd backend
cp .env.example .env
# 编辑 .env 文件,填入实际配置
\`\`\`

### 5. 启动项目

**终端1 - 启动后端:**
\`\`\`bash
cd backend
npm run dev
\`\`\`

**终端2 - 启动前端:**
\`\`\`bash
cd frontend
npm start
\`\`\`

### 6. 访问应用

- 前端: http://localhost:3000
- 后端API: http://localhost:5000

## ✅ 验证建立成功

### 检查前端
1. 浏览器打开 http://localhost:3000
2. 应该看到"欢迎来到数学宫殿"页面
3. 点击"时间神殿"卡片

### 检查后端
\`\`\`bash
curl http://localhost:5000
# 应该返回JSON: {"message": "欢迎来到数学宫殿API", ...}
\`\`\`

## 🐛 常见问题

### Q: npm install 失败
\`\`\`bash
# 清除缓存重试
npm cache clean --force
npm install
\`\`\`

### Q: MongoDB连接失败
\`\`\`bash
# 检查MongoDB是否运行
ps aux | grep mongod

# 启动MongoDB
mongod --dbpath /data/db
\`\`\`

### Q: 端口被占用
\`\`\`bash
# 查看占用端口的进程
lsof -i :3000  # 前端
lsof -i :5000  # 后端

# 修改端口 (在.env中)
\`\`\`

## 📚 参考资料

- [React官方文档](https://react.dev/)
- [Phaser 3文档](https://photonstorm.github.io/phaser3-docs/)
- [Express文档](https://expressjs.com/)
- [MongoDB文档](https://www.mongodb.com/docs/)

## 🎯 下一步开发

参考 `数学宫殿项目简报.md` 了解详细的开发计划和设计思路。

---

**建立完成后,就可以开始第一个关卡的开发了!** 🎮✨
EOF

# 数学宫殿项目简报
cat > docs/数学宫殿项目简报.md << 'EOF'
# 🏰 数学宫殿网页版 - 项目简报

> **项目名称**: 数学宫殿 Math Palace Web  
> **开发者**: 芋圆 (9岁)  
> **技术栈**: React + Phaser 3 + Express + MongoDB  
> **首期开发**: 时间神殿 (7个关卡)

---

## 📖 项目愿景

将小学数学知识转化为趣味网页游戏,通过游戏化学习激发孩子的学习兴趣,培养数学思维能力。

## 🎯 核心特色

### 1. 网页化部署
- 无需下载安装,浏览器直接访问
- 跨平台支持 (PC/平板/手机)
- 易于分享给同学朋友

### 2. 专业游戏引擎
- 使用Phaser 3构建游戏场景
- 流畅的动画和交互
- 支持音效和特效

### 3. 数据持久化
- MongoDB存储用户进度
- 记录答题历史和成长轨迹
- 支持多账号系统

### 4. 现代化前端
- React组件化开发
- 响应式设计
- 友好的用户界面

## 🏛️ 首期开发: 时间神殿

### 神殿主题
**时间的奥秘** - 帮助三年级学生掌握时间知识

### 7个关卡设计

#### 关卡1: 时钟射击 ⏰
- **知识点**: 认识时刻 (整点、半点)
- **玩法**: 在4个时钟中点击正确的时间
- **难度**: ★☆☆☆☆
- **题量**: 10题

#### 关卡2: 时间赛跑 🏃
- **知识点**: 时间的加减法
- **玩法**: 角色根据时间计算题前进
- **难度**: ★★☆☆☆
- **题量**: 12题

#### 关卡3: 分秒挑战 ⚡
- **知识点**: 秒的认识
- **玩法**: 快速反应游戏,计时挑战
- **难度**: ★★☆☆☆
- **题量**: 15题

#### 关卡4: 时间排序 📊
- **知识点**: 时间的比较和排序
- **玩法**: 拖拽时间卡片排序
- **难度**: ★★★☆☆
- **题量**: 10题

#### 关卡5: 24小时制 🌓
- **知识点**: 24小时计时法
- **玩法**: 12/24小时制转换
- **难度**: ★★★☆☆
- **题量**: 12题

#### 关卡6: 时间应用 🎯
- **知识点**: 经过时间的计算
- **玩法**: 实际问题解决
- **难度**: ★★★★☆
- **题量**: 8题

#### 关卡7: 时间BOSS战 👹
- **知识点**: 综合应用所有知识
- **玩法**: BOSS战,限时答题
- **难度**: ★★★★★
- **题量**: 20题

## 🛠️ 技术架构

### 前端架构
\`\`\`
React App
├── React Components (UI层)
│   ├── 主页、登录、菜单
│   └── 游戏容器组件
│
└── Phaser Game (游戏层)
    ├── 游戏场景 (Scenes)
    ├── 游戏对象 (Sprites)
    └── 物理引擎
\`\`\`

### 后端架构
\`\`\`
Express Server
├── RESTful API
│   ├── /api/auth      # 用户认证
│   ├── /api/questions # 题目管理
│   └── /api/progress  # 进度管理
│
├── MongoDB Models
│   ├── User          # 用户数据
│   ├── Progress      # 游戏进度
│   └── Score         # 得分记录
│
└── Middleware
    ├── 身份验证
    └── 错误处理
\`\`\`

### 数据流
\`\`\`
前端 → API请求 → 后端路由 → 控制器 → 数据库
     ← JSON响应 ←        ←        ←
\`\`\`

## 📅 开发计划

### 第1周: 基础框架
- [x] 项目结构搭建
- [ ] 后端API基础框架
- [ ] React应用框架
- [ ] MongoDB连接测试
- [ ] 用户认证功能

### 第2周: Phaser集成
- [ ] Phaser游戏配置
- [ ] 创建基础游戏场景
- [ ] React与Phaser集成
- [ ] 时钟绘制功能

### 第3周: 关卡1开发
- [ ] 时钟射击游戏逻辑
- [ ] 题库加载和管理
- [ ] 答题判断和反馈
- [ ] 得分和连击系统

### 第4周: 完善和优化
- [ ] 添加音效和动画
- [ ] 美化UI界面
- [ ] 性能优化
- [ ] 测试和修复bug

### 后续迭代
- [ ] 开发关卡2-7
- [ ] 添加成就系统
- [ ] 实现排行榜
- [ ] 移动端适配

## 🎮 核心功能设计

### 游戏系统

#### 1. 答题系统
- 题目随机顺序
- 即时判对错
- 详细解析
- 错题记录

#### 2. 奖励系统
- 基础分 (答对+10)
- 连击奖励 (3连击+20, 5连击+50)
- 完美通关奖励
- 经验值和等级

#### 3. 进度系统
- 关卡解锁机制
- 星级评价 (根据正确率)
- 历史最佳记录
- 重玩功能

### 用户系统

#### 1. 账号功能
- 注册/登录
- 个人资料
- 头像和昵称
- 密码修改

#### 2. 数据统计
- 总答题数
- 正确率
- 学习时长
- 成长曲线

## 💾 数据模型设计

### User (用户)
\`\`\`javascript
{
  _id: ObjectId,
  username: String,
  password: String (加密),
  nickname: String,
  avatar: String,
  level: Number,
  exp: Number,
  coins: Number,
  createdAt: Date
}
\`\`\`

### Progress (进度)
\`\`\`javascript
{
  _id: ObjectId,
  userId: ObjectId,
  templeId: String,
  levelId: Number,
  isUnlocked: Boolean,
  isCompleted: Boolean,
  stars: Number (1-3),
  bestScore: Number,
  completedAt: Date
}
\`\`\`

### Score (得分记录)
\`\`\`javascript
{
  _id: ObjectId,
  userId: ObjectId,
  templeId: String,
  levelId: Number,
  score: Number,
  correctCount: Number,
  totalCount: Number,
  accuracy: Number,
  maxCombo: Number,
  playTime: Number,
  createdAt: Date
}
\`\`\`

## 🎨 UI设计方向

### 视觉风格
- **色调**: 温暖明亮,不刺眼
- **字体**: 圆润可爱,易读清晰
- **图标**: 简洁直观
- **动画**: 流畅自然

### 布局原则
- 响应式设计
- 移动端优先
- 触摸友好
- 清晰的视觉层次

## 📚 学习资源

### React开发
- [React官方教程](https://react.dev/learn)
- [React Router](https://reactrouter.com/)

### Phaser 3
- [Phaser官方示例](https://phaser.io/examples)
- [Phaser 3 API文档](https://photonstorm.github.io/phaser3-docs/)

### Node.js后端
- [Express快速入门](https://expressjs.com/en/starter/installing.html)
- [MongoDB大学](https://university.mongodb.com/)

## 🔐 安全考虑

- 密码bcrypt加密
- JWT token认证
- API速率限制
- 输入验证和清理
- HTTPS部署

## 🚀 部署计划

### 开发环境
- 前端: localhost:3000
- 后端: localhost:5000
- 数据库: 本地MongoDB

### 生产环境 (未来)
- 前端: Vercel / Netlify
- 后端: Render / Railway
- 数据库: MongoDB Atlas

## 🌟 成功标准

### 第一阶段 (关卡1完成)
- ✅ 能在浏览器中运行
- ✅ 完整的游戏流程
- ✅ 数据正确保存
- ✅ 界面友好美观

### 第二阶段 (时间神殿完成)
- ✅ 7个关卡全部开发
- ✅ 用户系统完善
- ✅ 性能流畅稳定
- ✅ 同学可以注册使用

---

**让我们一起建造这座数学宫殿!** 🏰✨
EOF

# 创建 .gitignore
cat > .gitignore << 'EOF'
# 依赖
node_modules/
frontend/node_modules/
backend/node_modules/

# 环境变量
.env
.env.local

# 构建输出
frontend/build/
backend/dist/

# 日志
*.log
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# 编辑器
.vscode/
.idea/
*.swp
*.swo

# 操作系统
.DS_Store
Thumbs.db

# 测试覆盖
coverage/

# 临时文件
*.tmp
.cache/
EOF

echo ""
echo "✅ 项目结构建立完成!"
echo ""
echo "📁 目录结构:"
echo "  - frontend/    (React前端)"
echo "  - backend/     (Express后端)"
echo "  - docs/        (项目文档)"
echo ""
echo "📝 已创建的文件:"
echo "  - README.md"
echo "  - frontend/package.json"
echo "  - frontend/src/App.js"
echo "  - frontend/src/index.js"
echo "  - backend/package.json"
echo "  - backend/src/server.js"
echo "  - backend/questions/grade3/time-level1.json"
echo "  - docs/工作区建立指南.md"
echo "  - docs/数学宫殿项目简报.md"
echo ""
echo "🚀 下一步操作:"
echo "  1. cd frontend && npm install"
echo "  2. cd backend && npm install"
echo "  3. 配置 backend/.env 文件"
echo "  4. 启动后端: cd backend && npm run dev"
echo "  5. 启动前端: cd frontend && npm start"
echo ""
echo "🎮 开始你的数学宫殿开发之旅吧! Good luck!"
