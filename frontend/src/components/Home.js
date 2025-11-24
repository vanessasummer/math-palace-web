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
