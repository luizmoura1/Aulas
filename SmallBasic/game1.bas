' SmallBASIC/Raylib - Passo 1: Palco
import raylib as rl
const SCREEN_WIDTH = 480
const SCREEN_HEIGHT = 270
const TITLE = "SmallBASIC/Raylib - Passo 1: Palco"
BACKGROUND_COLOR = [0, 200, 0] ' verde (R, G, B) 
rl.InitWindow(SCREEN_WIDTH, SCREEN_HEIGHT, TITLE) 
rl.SetTargetFPS(60) 
while (!rl.WindowShouldClose()) 
    rl.BeginDrawing() 
    rl.ClearBackground(BACKGROUND_COLOR) 
    rl.EndDrawing() 
wend 
rl.CloseWindow()
' Executar: sbasic game1.bas (versão console; o raylib não funciona na versão SDL)