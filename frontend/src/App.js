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
