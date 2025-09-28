extends Node
class_name SpriteGenerator

static func create_square_sprite(size: Vector2, color: Color) -> ImageTexture:
	var image = Image.create(int(size.x), int(size.y), false, Image.FORMAT_RGBA8)
	image.fill(color)
	
	var texture = ImageTexture.new()
	texture.set_image(image)
	return texture

static func create_circle_sprite(radius: int, color: Color) -> ImageTexture:
	var size = radius * 2
	var image = Image.create(size, size, false, Image.FORMAT_RGBA8)
	
	var center = Vector2(radius, radius)
	for x in range(size):
		for y in range(size):
			var pos = Vector2(x, y)
			var distance = pos.distance_to(center)
			if distance <= radius:
				image.set_pixel(x, y, color)
	
	var texture = ImageTexture.new()
	texture.set_image(image)
	return texture

static func create_triangle_sprite(size: Vector2, color: Color) -> ImageTexture:
	var image = Image.create(int(size.x), int(size.y), false, Image.FORMAT_RGBA8)
	
	# Desenhar um triângulo apontando para a direita
	var center_y = int(size.y / 2)
	var points = [
		Vector2(0, center_y),  # Ponto esquerdo
		Vector2(int(size.x), 0),  # Ponto superior direito
		Vector2(int(size.x), int(size.y))  # Ponto inferior direito
	]
	
	# Preencher o triângulo
	for x in range(int(size.x)):
		for y in range(int(size.y)):
			if is_point_in_triangle(Vector2(x, y), points):
				image.set_pixel(x, y, color)
	
	var texture = ImageTexture.new()
	texture.set_image(image)
	return texture

static func is_point_in_triangle(point: Vector2, triangle: Array) -> bool:
	var p1 = triangle[0]
	var p2 = triangle[1]
	var p3 = triangle[2]
	
	var denom = (p2.y - p3.y) * (p1.x - p3.x) + (p3.x - p2.x) * (p1.y - p3.y)
	var a = ((p2.y - p3.y) * (point.x - p3.x) + (p3.x - p2.x) * (point.y - p3.y)) / denom
	var b = ((p3.y - p1.y) * (point.x - p3.x) + (p1.x - p3.x) * (point.y - p3.y)) / denom
	var c = 1 - a - b
	
	return a >= 0 and b >= 0 and c >= 0
