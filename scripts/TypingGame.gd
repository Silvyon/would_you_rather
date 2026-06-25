extends Control

@onready var richTextLabel: RichTextLabel = $RichTextLabel;
@onready var animationPlayer: AnimationPlayer = $AnimationPlayer;

var targetText: String = "";
var currentIndex: int = 0;
var typedCharecters := [];
var gameOver: bool = false;



func _ready() -> void:
	GenerateString();
	return;

func GenerateString():
	var file = FileAccess.open("res://scripts/10000-words.txt", FileAccess.READ);
	var content = file.get_as_text();
	file.close();

	var words = content.split("/n", false);
	var numOfwords = 10;
	targetText += words[randi() % words.size()];
	for i in numOfwords:
		targetText += " " + words[randi() % words.size()];
	UpdateDisplay();
	return;

func _input(event):
	if gameOver: return;
	if event is InputEventKey and event.is_pressed():

		if event.keycode == KEY_BACKSPACE:
			HandleBackspace();
			return;

		var charecter = char(event.unicode);
		if event.unicode > 0:
			HandleCharecter(charecter);

		if typedCharecters.size() == targetText.length():
			if CheckCompletion():
				gameOver = true;
				animationPlayer.play("win animation");
	return;

func HandleCharecter(charecter: String):
	if currentIndex >= targetText.length():
		return;
	
	typedCharecters.append({"char": charecter, "correct": charecter == targetText[currentIndex]})
	currentIndex += 1;

	UpdateDisplay();

	return;

func HandleBackspace():
	if typedCharecters.size() == 0:
		return;
	
	typedCharecters.pop_back();
	currentIndex -= 1;
	UpdateDisplay();
	return;

func UpdateDisplay():

	var bbcode := "";

	for i in targetText.length():
		if i < typedCharecters.size():
			if(typedCharecters[i].correct):
				bbcode += "[color=green]" + targetText[i] + "[/color]";
			else:
				bbcode += "[color=red][u]" + targetText[i] + "[/u][/color]";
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
