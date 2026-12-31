extends Control

var keyword = []
const list = ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', ' ']

var rlist = []

@onready var inputBox = $TabContainer/Cypher/VSplitContainer/HSplitContainer/Input
@onready var outputBox = $TabContainer/Cypher/VSplitContainer/HSplitContainer/Output
@onready var fromBox = $TabContainer/Translate/VSplitContainer/HSplitContainer/From
@onready var toBox = $TabContainer/Translate/VSplitContainer/HSplitContainer/To
@onready var cypherKBox = $TabContainer/Cypher/VSplitContainer/Keyword
@onready var translateKBox = $TabContainer/Translate/VSplitContainer/Control/Keyword

func _ready() -> void:
	for i in 3:
		rlist.append_array(list)

func _on_keyword_text_changed() -> void:
	keyword.clear()
	for i in cypherKBox.text:
		if not i in list:
			cypherKBox.text = cypherKBox.text.replace(i, '')
		keyword.append(rlist.find(i))

	if keyword == []:
		keyword = [0]
	outputBox.text = ''
	var ind = 0
	for i in inputBox.text:
		if not i in list:
			inputBox.text = inputBox.text.replace(i, '')
		outputBox.text = outputBox.text + rlist[rlist.find(i) + list.size() + keyword[ind]]
		
		if ind == keyword.size() - 1:
			ind = 0
		else:
			ind += 1

func _on_input_text_changed() -> void:
	if keyword == []:
		keyword = [0]
	
	outputBox.text = ''
	var ind = 0
	for i in inputBox.text:
		if not i in list:
			inputBox.text = inputBox.text.replace(i, '')
		outputBox.text = outputBox.text + rlist[rlist.find(i) + list.size() + keyword[ind]]
		
		if ind == keyword.size() - 1:
			ind = 0
		else:
			ind += 1

func _on_output_text_changed() -> void:
	if keyword == []:
		keyword = [0]
	
	inputBox.text = ''
	var ind = 0
	for i in outputBox.text:
		if not i in list:
			outputBox.text = outputBox.text.replace(i, '')
		inputBox.text = inputBox.text + rlist[rlist.find(i) + list.size() - keyword[ind]]
		
		if ind == keyword.size() - 1:
			ind = 0
		else:
			ind += 1

func _on_button_pressed() -> void:
	var pad = max(fromBox.text.length(), toBox.text.length())
	
	fromBox.text = fromBox.text.rpad(pad)
	toBox.text = toBox.text.rpad(pad)

	var t1 = []
	for i in fromBox.text:
		t1.append(list.find(i))
	
	var t2 = []
	for i in toBox.text:
		t2.append(list.find(i))

	var t3 = []
	for i in t1.size():
		if t2[i] - t1[i] < 0:
			t3.append(t2[i] - t1[i] + list.size())
		else:
			t3.append(t2[i] - t1[i])

	translateKBox.text = ''
	for i in t3:
		translateKBox.text = translateKBox.text + list[i]
		

'''
func find_keyword(msg1: String, msg2: String) -> String:
	if msg1.length() != msg2.length():
		push_error("Messages must have the same length.")
		return ""
	var n := ALPHABET.length()
	var keyword := ""
	for i in msg1.length():
		var val1 := ALPHABET.find(msg1[i])
		var val2 := ALPHABET.find(msg2[i])
		if val1 == -1 or val_key_invalid(val2):
			push_error("Character outside ALPHABET at index %d" % i)
			return ""
		keyword += ALPHABET[posmod(val2 - val1, n)]
	return keyword
'''


'''
d - 3
o - 14
g - 6

f - 5
o - 14
x - 23

c - 2
a - 0
r - 17


'''
