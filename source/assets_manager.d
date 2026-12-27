import raylib;
import std.string : fromStringz;

import texture_assets;

class assetsManager {
public:
	static void load() {
		for(int i = 0; i < textures.length; ++i) {
			Image image = {};
			image.data = textures[i].data;
			image.width = textures[i].width;
			image.height = textures[i].height;
			image.mipmaps = 1;
			image.format = 7;
			
			texturesBuffer[fromStringz(textures[i].name)] = LoadTextureFromImage(image);
		}
	}

	static Texture2D getTexture(string key) {
		return texturesBuffer[key];
	}

	static void unload() {
		foreach(value; texturesBuffer) {
			UnloadTexture(value);
		}
	}
private:
	static Texture2D[string] texturesBuffer;
}
