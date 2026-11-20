extends CanvasLayer

@onready var items_container = $InventoryBar/Items

var item_images = {
	"marker": preload("res://assets/marker.png"),
	"safe": preload("res://assets/safe.png")
}

func _ready():
	Inventory.inventory_changed.connect(update_inventory)
	update_inventory()




func update_inventory():
	print("Updating inventory!")
	print("Current items: ", Inventory.items)

	for child in items_container.get_children():
		child.queue_free()

	for item in Inventory.items:

		if not item_images.has(item):
			print("Missing image for: ", item)
			continue

		var icon = TextureRect.new()
		
		icon.name = item
		icon.mouse_filter = Control.MOUSE_FILTER_STOP

		icon.texture = item_images[item]

		var icon_size = Vector2(60, 60)

		if item == "safe":
			icon_size = Vector2(90, 90)

		icon.custom_minimum_size = icon_size
		icon.size = icon_size

		icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED

		icon.modulate = Color.WHITE
		icon.mouse_filter = Control.MOUSE_FILTER_IGNORE

		items_container.add_child(icon)

		print("Texture: ", icon.texture)
		print("Texture dimensions: ", icon.texture.get_size())
		print("Icon dimensions: ", icon.size)
