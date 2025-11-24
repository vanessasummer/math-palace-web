import React, { useEffect } from 'react';
import Phaser from 'phaser';
import ClockShootingScene from '../../phaser/scenes/ClockShootingScene';

/**
 * 时间神殿 - React容器组件
 * 负责初始化Phaser游戏并嵌入到React应用中
 */
function TimeTemple() {
  useEffect(() => {
    // Phaser游戏配置
    const config = {
      type: Phaser.AUTO,
      parent: 'game-container',
      width: 1200,
      height: 800,
      backgroundColor: '#F0F8FF',
      scene: [ClockShootingScene],
      physics: {
        default: 'arcade',
        arcade: {
          gravity: { y: 0 },
          debug: false
        }
      }
    };

    // 创建游戏实例
    const game = new Phaser.Game(config);

    // 组件卸载时销毁游戏
    return () => {
      game.destroy(true);
    };
  }, []);

  return (
    <div style={{ 
      width: '100%', 
      height: '100vh', 
      display: 'flex', 
      flexDirection: 'column',
      alignItems: 'center',
      justifyContent: 'center'
    }}>
      <h1 style={{ 
        color: 'white', 
        marginBottom: '20px',
        textShadow: '2px 2px 4px rgba(0,0,0,0.3)'
      }}>
        ⏰ 时间神殿 - 关卡1: 时钟射击
      </h1>
      <div id="game-container" style={{ 
        boxShadow: '0 10px 40px rgba(0,0,0,0.3)',
        borderRadius: '10px',
        overflow: 'hidden'
      }}></div>
      <div style={{ 
        marginTop: '20px', 
        color: 'white',
        fontSize: '14px'
      }}>
        <p>🖱️ 鼠标点击选择正确的时钟 | 空格键重新开始 | ESC键返回</p>
      </div>
    </div>
  );
}

export default TimeTemple;
