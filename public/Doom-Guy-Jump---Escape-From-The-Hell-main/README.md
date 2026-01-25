# 🎮 Doom Guy Jump - Escape From The Hell

<div align="center">

![Doom Logo](doom_logo.gif)

**A thrilling Doom-themed endless jumping game built with pure JavaScript, HTML5 Canvas, and CSS**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![JavaScript](https://img.shields.io/badge/JavaScript-ES6+-F7DF1E?logo=javascript&logoColor=black)](https://developer.mozilla.org/en-US/docs/Web/JavaScript)
[![HTML5](https://img.shields.io/badge/HTML5-E34F26?logo=html5&logoColor=white)](https://developer.mozilla.org/en-US/docs/Web/HTML)
[![CSS3](https://img.shields.io/badge/CSS3-1572B6?logo=css3&logoColor=white)](https://developer.mozilla.org/en-US/docs/Web/CSS)

</div>

---

## 📖 About

**Doom Guy Jump** is an action-packed endless jumping game inspired by the classic Doom franchise. Help Doom Guy escape from hell by navigating through obstacles! This game features retro-style graphics, immersive sound effects, and addictive gameplay that will keep you coming back for more.

### ✨ Features

- 🎯 **Simple Controls** - Just press Space Bar to jump!
- 🎨 **Doom-Themed Graphics** - Classic Doom-inspired visuals and animations
- 🔊 **Sound Effects** - Immersive audio feedback for actions
- 📊 **Score System** - Track your score and compete for the high score
- 💾 **Local Storage** - High scores are automatically saved
- 📱 **Responsive Design** - Works on desktop and mobile devices
- 🎮 **Touch Support** - Play on mobile devices with touch controls

---

## 🚀 Getting Started

### Prerequisites

- A modern web browser (Chrome, Firefox, Safari, Edge)
- No additional dependencies required!

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/MrPatchara/JavaScript-Game-DoomGuy-Jump.git
   ```

2. **Navigate to the project directory**
   ```bash
   cd JavaScript-Game-DoomGuy-Jump
   ```

3. **Open the game**
   - Simply open `index.html` in your web browser
   - Or use a local server:
     ```bash
     # Using Python 3
     python -m http.server 8000
     
     # Using Node.js (with http-server)
     npx http-server
     ```
   - Then visit `http://localhost:8000` in your browser

---

## 🎮 How to Play

1. **Start the Game**
   - Press the **Space Bar** to begin your escape from hell

2. **Control Doom Guy**
   - Press **Space Bar** (or tap on mobile) to make Doom Guy jump
   - Avoid hitting the obstacles (pipes)
   - Navigate through the gaps to survive

3. **Score Points**
   - Each obstacle you pass increases your score
   - Try to beat your high score!

4. **Game Over**
   - If you hit an obstacle, the game ends
   - Press **ESC** to restart and try again

---

## 🛠️ Technologies Used

- **HTML5** - Structure and canvas element
- **CSS3** - Styling and responsive design
- **JavaScript (ES6+)** - Game logic and mechanics
- **HTML5 Canvas API** - Rendering graphics
- **Web Audio API** - Sound effects
- **LocalStorage API** - High score persistence

---

## 📁 Project Structure

```
JavaScript-Game-DoomGuy-Jump/
│
├── index.html          # Main HTML file
├── script.js           # Game logic and mechanics
├── style.css           # Styling and layout
│
├── background.png      # Game background
├── bird.gif            # Doom Guy character sprite
├── pipe.png            # Obstacle sprite
│
├── doom_logo.gif       # Doom logo animation
├── doom_logo2.png      # Doom logo static
├── doom-face.gif       # Doom Guy face animation
├── doom-guy-attack.gif # Attack animation
├── die.gif             # Game over animation
│
├── dry-fart.mp3        # Jump sound effect
├── master dang.mp3     # Collision sound effect
├── brah.mp3            # Additional sound effect
│
├── README.md           # This file
└── LICENSE             # MIT License
```

---

## 🎨 Game Mechanics

- **Gravity System** - Doom Guy falls naturally due to gravity
- **Jump Physics** - Pressing space applies upward velocity
- **Obstacle Generation** - Pipes spawn at regular intervals with random gaps
- **Collision Detection** - Precise hitbox detection for game over conditions
- **Score Tracking** - Points awarded for each successfully passed obstacle
- **High Score Persistence** - Best score saved in browser's local storage

---

## 🎯 Future Enhancements

Potential features for future versions:

- [ ] Multiple difficulty levels
- [ ] Power-ups and special abilities
- [ ] Different character skins
- [ ] Background themes
- [ ] Leaderboard system
- [ ] Particle effects
- [ ] More sound effects and background music

---

## 🤝 Contributing

Contributions are welcome! If you'd like to contribute to this project:

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Author

**Patchara Al-umaree**

- GitHub: [@MrPatchara](https://github.com/MrPatchara)

---

## 🙏 Acknowledgments

- Inspired by the classic **Doom** franchise by id Software
- Game mechanics inspired by the popular **Flappy Bird** game
- All graphics and assets created/adapted for this project

---

## 📸 Screenshots

<div align="center">

### Start Screen
![Start Screen](doom_logo.gif)

### Gameplay
*Navigate through obstacles and escape from hell!*

### Game Over
![Game Over](die.gif)

</div>

---

<div align="center">

**Made with ❤️ and JavaScript**

⭐ Star this repo if you enjoyed the game! ⭐

</div>

