extends Control

@onready var richTextLabel: RichTextLabel = $RichTextLabel

var targetText: String = "this is a test string for testing";
var currentIndex: int = 0;
var typedCharecters := [];

func _ready() -> void:
	UpdateDisplay();
	return;

func _input(event):
	if event is InputEventKey and event.is_pressed():
		var charecter = char(event.unicode);

		if event.unicode > 0:
			HandleCharecter(charecter);
	if typedCharecters.size() == targetText.length():
		if CheckCompletion():
			# victory
			pass;
	return;

func HandleCharecter(charecter: String):
	if currentIndex >= targetText.length():
		return;
	
	typedCharecters.append({"char": charecter, "correct": charecter == targetText[currentIndex]})
	currentIndex += 1;

	UpdateDisplay();

	return;

func UpdateDisplay():

	var bbcode := "";

	for i in targetText.length():
		if i < typedCharecters.size():
			if(typedCharecters[i].correct):
				bbcode += "[color=green]" + targetText[i] + "[/color]";
			else:
				bbcode += "[color=red]" + targetText[i] + "[/color]";
		elif i == typedCharecters.size():
			bbcode += "[color=white][u]" + targetText[i] + "[/u][/color]";

		else:
			bbcode += "[color=gray]" + targetText[i] + "[/color]";
	richTextLabel.text = bbcode;
	return;

func CheckCompletion() -> bool:
	for i in typedCharecters.size():
		if not typedCharecters[i].correct:
			return false;
	return true;