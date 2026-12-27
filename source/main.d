import raylib;

import player;
import assets_manager;

const size_t WIDTH = 1280;
const size_t HEIGHT = 720;

void main() {
	InitWindow(WIDTH, HEIGHT, "Super Lesha");
	SetTargetFPS(120);

	Rectangle rec = {100, 100, 20, 20};
	auto player = new Player(rec, Vector2(100, 100));

	assetsManager.load();
	Texture2D texture = assetsManager.getTexture("wall");
	Vector2 position = {0, 0};

	while(!WindowShouldClose()) {
		player.update();
		BeginDrawing();
			ClearBackground(Colors.BLACK);
			DrawRectangleV(player.position, Vector2(20, 20), Colors.WHITE);
		
			DrawTextureEx(texture, position, 0.0f, 4.0f, Colors.WHITE);

		EndDrawing();
	}
	
	assetsManager.unload();
	CloseWindow();
}
