module player;

import raylib;

class Player {
public:
	this(/*Texture2D texture,*/Rectangle rec, Vector2 position) {
		//this.texture = texture;
		this.rec = rec;
		this.position = position;
		speedY = speedX = 0.0f;
	}

	void update() {
		management();
	}

	Rectangle rec;
	//Texture2D texture;
	Vector2 position;
	float speedY, speedX;
	
private:
	void management() {
		const float GRAVITY = 8.5f;
	
		float deltaTime = GetFrameTime();
		float targetSpeed = speedX < 0 ? 100.0f : -100.0f; 

		speedX = (speedX - targetSpeed) * deltaTime;
		speedY += GRAVITY * deltaTime;

		if(IsKeyDown(KeyboardKey.KEY_LEFT_SHIFT)) {
			speedX += 2.5f;
		}
		if(IsKeyPressed(KeyboardKey.KEY_SPACE)) {
			speedY = -5.0f;
		}
		if(IsKeyReleased(KeyboardKey.KEY_SPACE) && speedY < 0) {
			speedY /= 2.0f;
		}
		if(IsKeyDown(KeyboardKey.KEY_A) && !IsKeyDown(KeyboardKey.KEY_D)) {
			position.x -= speedX;
		} 
		if(IsKeyDown(KeyboardKey.KEY_D) && !IsKeyDown(KeyboardKey.KEY_A)) {
			position.x += speedX;
		}
		position.y += speedY;
	}
}
