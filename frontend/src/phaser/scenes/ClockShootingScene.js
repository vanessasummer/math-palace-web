import Phaser from 'phaser';

/**
 * 时钟射击场景
 * 关卡1: 在4个时钟中找出显示正确时间的时钟
 */
class ClockShootingScene extends Phaser.Scene {
  constructor() {
    super({ key: 'ClockShootingScene' });
    
    // 游戏状态
    this.gameState = 'playing'; // playing, showing_result, completed
    this.score = 0;
    this.combo = 0;
    this.currentQuestionIndex = 0;
    this.correctCount = 0;
    this.wrongCount = 0;
    this.maxCombo = 0;
    
    // 时钟相关
    this.clocks = [];
    this.currentQuestion = null;
    this.questions = [];
  }

  preload() {
    // 这里可以加载资源,目前使用代码绘制
  }

  create() {
    // 加载题库
    this.loadQuestions();
    
    // 创建UI元素
    this.createUI();
    
    // 加载第一题
    this.loadQuestion();
    
    // 设置输入
    this.setupInput();
  }

  loadQuestions() {
    // 实际项目中从后端API加载
    // 这里使用硬编码的题库作为示例
    this.questions = [
      {
        id: 1,
        question: '找出显示 3:00 的时钟',
        correct_time: { hour: 3, minute: 0 },
        distractors: [
          { hour: 6, minute: 0 },
          { hour: 9, minute: 0 },
          { hour: 12, minute: 0 }
        ],
        explanation: '3:00是3点整,时针指向3,分针指向12'
      },
      {
        id: 2,
        question: '找出显示 6:30 的时钟',
        correct_time: { hour: 6, minute: 30 },
        distractors: [
          { hour: 6, minute: 0 },
          { hour: 3, minute: 30 },
          { hour: 9, minute: 30 }
        ],
        explanation: '6:30是6点半,时针在6和7之间,分针指向6'
      },
      {
        id: 3,
        question: '找出显示 9:00 的时钟',
        correct_time: { hour: 9, minute: 0 },
        distractors: [
          { hour: 3, minute: 0 },
          { hour: 6, minute: 0 },
          { hour: 12, minute: 0 }
        ],
        explanation: '9:00是9点整,时针指向9,分针指向12'
      },
      {
        id: 4,
        question: '找出显示 12:00 的时钟',
        correct_time: { hour: 0, minute: 0 },
        distractors: [
          { hour: 6, minute: 0 },
          { hour: 3, minute: 0 },
          { hour: 9, minute: 0 }
        ],
        explanation: '12:00是12点整,时针和分针都指向12'
      },
      {
        id: 5,
        question: '找出显示 3:30 的时钟',
        correct_time: { hour: 3, minute: 30 },
        distractors: [
          { hour: 3, minute: 0 },
          { hour: 6, minute: 30 },
          { hour: 9, minute: 30 }
        ],
        explanation: '3:30是3点半,时针在3和4之间,分针指向6'
      }
    ];
  }

  createUI() {
    // 标题
    this.titleText = this.add.text(600, 50, '⏰ 时钟射击', {
      fontSize: '48px',
      fontFamily: 'Arial, sans-serif',
      color: '#4682B4',
      fontStyle: 'bold'
    }).setOrigin(0.5);

    // 得分
    this.scoreText = this.add.text(50, 100, `得分: ${this.score}`, {
      fontSize: '28px',
      fontFamily: 'Arial, sans-serif',
      color: '#333'
    });

    // 连击
    this.comboText = this.add.text(600, 100, '', {
      fontSize: '32px',
      fontFamily: 'Arial, sans-serif',
      color: '#FFD700',
      fontStyle: 'bold'
    }).setOrigin(0.5);

    // 进度
    this.progressText = this.add.text(1150, 100, '', {
      fontSize: '28px',
      fontFamily: 'Arial, sans-serif',
      color: '#333'
    }).setOrigin(1, 0);

    // 题目文本
    this.questionText = this.add.text(600, 180, '', {
      fontSize: '36px',
      fontFamily: 'Arial, sans-serif',
      color: '#333',
      fontStyle: 'bold'
    }).setOrigin(0.5);

    // 反馈文本 (答对/答错)
    this.feedbackText = this.add.text(600, 650, '', {
      fontSize: '32px',
      fontFamily: 'Arial, sans-serif',
      fontStyle: 'bold'
    }).setOrigin(0.5);

    // 解析文本
    this.explanationText = this.add.text(600, 720, '', {
      fontSize: '24px',
      fontFamily: 'Arial, sans-serif',
      color: '#666',
      wordWrap: { width: 1000 }
    }).setOrigin(0.5);
  }

  loadQuestion() {
    if (this.currentQuestionIndex >= this.questions.length) {
      this.showCompletionScreen();
      return;
    }

    // 清除旧时钟
    this.clocks.forEach(clock => clock.destroy());
    this.clocks = [];

    // 获取当前题目
    this.currentQuestion = this.questions[this.currentQuestionIndex];
    
    // 更新UI
    this.questionText.setText(this.currentQuestion.question);
    this.progressText.setText(`第 ${this.currentQuestionIndex + 1}/${this.questions.length} 题`);
    this.feedbackText.setText('');
    this.explanationText.setText('');

    // 生成时钟选项
    this.generateClocks();

    // 重置状态
    this.gameState = 'playing';
  }

  generateClocks() {
    // 收集所有时间选项
    const times = [this.currentQuestion.correct_time, ...this.currentQuestion.distractors];
    
    // 打乱顺序
    const shuffledTimes = this.shuffleArray(times);
    
    // 记录正确答案的位置
    this.correctClockIndex = shuffledTimes.findIndex(
      time => time.hour === this.currentQuestion.correct_time.hour && 
              time.minute === this.currentQuestion.correct_time.minute
    );

    // 时钟位置 (2x2布局)
    const positions = [
      { x: 350, y: 300 },  // 左上
      { x: 850, y: 300 },  // 右上
      { x: 350, y: 550 },  // 左下
      { x: 850, y: 550 }   // 右下
    ];
    

    // 创建4个时钟
    shuffledTimes.forEach((time, index) => {
      const clock = this.createClock(
        positions[index].x,
        positions[index].y,
        time.hour,
        time.minute,
        index
      );
      this.clocks.push(clock);
    });
  }

  createClock(x, y, hour, minute, index) {
    // 创建容器
    const container = this.add.container(x, y);
    
    // 时钟半径
    const radius = 80;
    
    // 表盘圆形
    const circle = this.add.circle(0, 0, radius, 0xffffff);
    circle.setStrokeStyle(4, 0x4682B4);
    container.add(circle);

    // 绘制12个刻度
    for (let i = 0; i < 12; i++) {
      const angle = (i * 30 - 90) * Math.PI / 180;
      const startX = Math.cos(angle) * (radius - 10);
      const startY = Math.sin(angle) * (radius - 10);
      const endX = Math.cos(angle) * (radius - 5);
      const endY = Math.sin(angle) * (radius - 5);
      
      const tick = this.add.line(0, 0, startX, startY, endX, endY, 0x333333, 1);
      tick.setLineWidth(2);
      container.add(tick);
    }

    // 绘制数字 12, 3, 6, 9
    const numbers = [
      { num: 12, x: 0, y: -(radius - 25) },
      { num: 3, x: radius - 25, y: 0 },
      { num: 6, x: 0, y: radius - 25 },
      { num: 9, x: -(radius - 25), y: 0 }
    ];
    
    numbers.forEach(item => {
      const text = this.add.text(item.x, item.y, item.num, {
        fontSize: '20px',
        color: '#333',
        fontStyle: 'bold'
      }).setOrigin(0.5);
      container.add(text);
    });

    // 计算指针角度
    const minuteAngle = (minute * 6 - 90) * Math.PI / 180;
    const hourAngle = ((hour % 12) * 30 + minute * 0.5 - 90) * Math.PI / 180;


    // 分针 (长且细)
    const minuteLength = radius - 20;
    const minuteEndX = Math.cos(minuteAngle) * minuteLength;
    const minuteEndY = Math.sin(minuteAngle) * minuteLength;

    const minuteHand = this.add.graphics();
    minuteHand.lineStyle(3, 0x333333);
    minuteHand.beginPath();
    minuteHand.moveTo(0, 0);
    minuteHand.lineTo(minuteEndX, minuteEndY);
    minuteHand.strokePath();
    container.add(minuteHand);

    // 时针 (短且粗)
    const hourLength = radius - 35;
    const hourEndX = Math.cos(hourAngle) * hourLength;
    const hourEndY = Math.sin(hourAngle) * hourLength;

    const hourHand = this.add.graphics();
    hourHand.lineStyle(5, 0x333333);
    hourHand.beginPath();
    hourHand.moveTo(0, 0);
    hourHand.lineTo(hourEndX, hourEndY);
    hourHand.strokePath();
    container.add(hourHand);


    // 中心圆点
    const centerDot = this.add.circle(0, 0, 8, 0xff0000);
    container.add(centerDot);

    // 设置交互
    circle.setInteractive({ useHandCursor: true });
    
    // 悬停效果
    circle.on('pointerover', () => {
      if (this.gameState === 'playing') {
        circle.setStrokeStyle(6, 0xFFD700);
      }
    });
    
    circle.on('pointerout', () => {
      if (this.gameState === 'playing') {
        circle.setStrokeStyle(4, 0x4682B4);
      }
    });

    // 点击事件
    circle.on('pointerdown', () => {
      if (this.gameState === 'playing') {
        this.handleClockClick(index, circle);
      }
    });

    // 保存引用
    container.circle = circle;
    container.clockIndex = index;

    return container;
  }

  handleClockClick(clickedIndex, circle) {
    this.gameState = 'showing_result';

    const isCorrect = clickedIndex === this.correctClockIndex;

    if (isCorrect) {
      // 答对
      this.score += 10;
      this.combo++;
      this.correctCount++;
      this.maxCombo = Math.max(this.maxCombo, this.combo);

      // 连击奖励
      if (this.combo === 3) {
        this.score += 20;
        this.comboText.setText('🔥 三连击! +20分');
      } else if (this.combo === 5) {
        this.score += 50;
        this.comboText.setText('🔥🔥 五连击! +50分');
      } else if (this.combo > 1) {
        this.comboText.setText(`连击 x${this.combo}!`);
      }

      circle.setFillStyle(0x32CD32, 0.3);
      circle.setStrokeStyle(6, 0x32CD32);

      this.feedbackText.setText('✅ 答对了!太棒了!');
      this.feedbackText.setColor('#32CD32');
    } else {
      // 答错
      this.combo = 0;
      this.wrongCount++;
      this.comboText.setText('');

      circle.setFillStyle(0xDC143C, 0.3);
      circle.setStrokeStyle(6, 0xDC143C);

      // 标记正确答案
      this.clocks[this.correctClockIndex].circle.setFillStyle(0x32CD32, 0.3);
      this.clocks[this.correctClockIndex].circle.setStrokeStyle(6, 0x32CD32);

      this.feedbackText.setText('❌ 答错了,再接再厉!');
      this.feedbackText.setColor('#DC143C');
    }

    // 显示解析
    this.explanationText.setText(this.currentQuestion.explanation);

    // 更新得分显示
    this.scoreText.setText(`得分: ${this.score}`);

    // 2秒后下一题
    this.time.delayedCall(2000, () => {
      this.currentQuestionIndex++;
      this.loadQuestion();
    });
  }

  showCompletionScreen() {
    this.gameState = 'completed';

    // 清除时钟
    this.clocks.forEach(clock => clock.destroy());
    this.clocks = [];

    // 隐藏游戏UI
    this.questionText.setVisible(false);
    this.progressText.setVisible(false);
    this.comboText.setVisible(false);
    this.feedbackText.setVisible(false);
    this.explanationText.setVisible(false);

    // 计算正确率
    const accuracy = Math.round((this.correctCount / this.questions.length) * 100);

    // 评价
    let comment = '';
    if (accuracy === 100) {
      comment = '🎉 完美!你是时间大师!';
    } else if (accuracy >= 80) {
      comment = '👍 太棒了!继续加油!';
    } else if (accuracy >= 60) {
      comment = '😊 不错!还有进步空间!';
    } else {
      comment = '💪 继续努力!多练习就会进步!';
    }

    // 完成界面
    this.add.text(600, 250, '🎊 关卡完成!', {
      fontSize: '56px',
      fontFamily: 'Arial, sans-serif',
      color: '#4682B4',
      fontStyle: 'bold'
    }).setOrigin(0.5);

    this.add.text(600, 340, `总得分: ${this.score}`, {
      fontSize: '40px',
      color: '#333'
    }).setOrigin(0.5);

    this.add.text(600, 400, `答对: ${this.correctCount} 题`, {
      fontSize: '32px',
      color: '#32CD32'
    }).setOrigin(0.5);

    this.add.text(600, 450, `答错: ${this.wrongCount} 题`, {
      fontSize: '32px',
      color: '#DC143C'
    }).setOrigin(0.5);

    this.add.text(600, 500, `正确率: ${accuracy}%`, {
      fontSize: '32px',
      color: '#333'
    }).setOrigin(0.5);

    this.add.text(600, 550, `最高连击: x${this.maxCombo}`, {
      fontSize: '32px',
      color: '#FFD700'
    }).setOrigin(0.5);

    this.add.text(600, 620, comment, {
      fontSize: '36px',
      color: '#4682B4',
      fontStyle: 'bold'
    }).setOrigin(0.5);

    this.add.text(600, 700, '按 空格键 重新开始', {
      fontSize: '24px',
      color: '#666'
    }).setOrigin(0.5);
  }

  setupInput() {
    // 空格键重新开始
    this.input.keyboard.on('keydown-SPACE', () => {
      if (this.gameState === 'completed') {
        this.scene.restart();
      }
    });

    // ESC键返回 (实际项目中应该返回菜单)
    this.input.keyboard.on('keydown-ESC', () => {
      console.log('ESC pressed - 返回菜单功能待实现');
      // window.location.href = '/';
    });
  }

  shuffleArray(array) {
    const newArray = [...array];
    for (let i = newArray.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [newArray[i], newArray[j]] = [newArray[j], newArray[i]];
    }
    return newArray;
  }

  update() {
    // 游戏主循环更新
  }
}

export default ClockShootingScene;
