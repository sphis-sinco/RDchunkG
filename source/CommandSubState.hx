import flixel.input.keyboard.FlxKeyList;
import flixel.input.keyboard.FlxKeyboard;
import flixel.input.keyboard.FlxKey;
import flixel.tweens.FlxTween;
import flixel.text.FlxText;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.util.FlxColor;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxSubState;

class CommandSubState extends FlxSubState
{
	var backdrop:FlxSprite;

	var msgGroup:FlxTypedGroup<FlxText>;

	var input:FlxText;

	override function create()
	{
		super.create();

		backdrop = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.WHITE);
		backdrop.alpha = 0.5;
		add(backdrop);

		input = new FlxText();
		input.size = 16;
		input.fieldWidth = FlxG.width;
		add(input);

		msgGroup = new FlxTypedGroup<FlxText>();
		add(msgGroup);

		addMessage('Welcome');
	}

	function parseCommand(cmd:String)
	{
		trace(cmd);

		switch (cmd)
		{
			default:
				addMessage('Unknown Command: "$cmd"');
		}
	}

	var KEYS:Array<FlxKey> = [
		A,
		B,
		C,
		D,
		E,
		F,
		G,
		H,
		I,
		J,
		K,
		L,
		M,
		N,
		O,
		P,
		Q,
		R,
		S,
		T,
		U,
		V,
		W,
		X,
		Y,
		Z,
		ONE,
		TWO,
		THREE,
		FOUR,
		FIVE,
		SIX,
		SEVEN,
		EIGHT,
		NINE,
		ZERO,
		SLASH,
		// BACKSLASH,
		SEMICOLON,
		MINUS,
		PLUS,
		LBRACKET,
		RBRACKET,
		QUOTE,
		COMMA,
		PERIOD,
		// GRAVEACCENT,
		SPACE,
	];

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		input.y = FlxG.height - input.height;

		if (FlxG.keys.justReleased.ESCAPE)
			close();
		else if (FlxG.keys.justReleased.ENTER)
		{
			parseCommand(input.text);
			input.text = '';
		}
		else if (FlxG.keys.justReleased.BACKSPACE)
		{
			input.text = input.text.substr(0, input.text.length - 1);
		}
		else if (FlxG.keys.anyJustReleased(KEYS))
		{
			var key:FlxKey = cast FlxG.keys.firstJustReleased();
			var keyString = '';
			var shift = FlxG.keys.pressed.SHIFT;

			switch (key)
			{
				case PERIOD:
					keyString = '.';
				case SLASH:
					keyString = (shift) ? '?' : '/';
				case BACKSLASH:
					keyString = '\\';
				case GRAVEACCENT:
					keyString = '`';
				case COMMA:
					keyString = ',';
				case SEMICOLON:
					keyString = ';';
				case LBRACKET:
					keyString = '[';
				case RBRACKET:
					keyString = ']';
				case ONE:
					keyString = (shift) ? '!' : '1';
				case TWO:
					keyString = (shift) ? '@' : '2';
				case THREE:
					keyString = (shift) ? '#' : '3';
				case FOUR:
					keyString = (shift) ? '$' : '4';
				case FIVE:
					keyString = (shift) ? '%' : '5';
				case SIX:
					keyString = (shift) ? '^' : '6';
				case SEVEN:
					keyString = (shift) ? '&' : '7';
				case EIGHT:
					keyString = (shift) ? '*' : '8';
				case NINE:
					keyString = (shift) ? '(' : '9';
				case ZERO:
					keyString = (shift) ? ')' : '0';
				case QUOTE:
					keyString = '"';
				case PLUS:
					keyString = '+';
				case MINUS:
					keyString = '-';
				case SPACE:
					keyString = ' ';

				default:
					keyString = key.toString();
			}

			input.text += (shift) ? keyString : keyString.toLowerCase();
		}
	}

	function addMessage(message:String)
	{
		var newMsg:FlxText = new FlxText();
		newMsg.text = message;
		newMsg.size = 16;
		newMsg.color = FlxColor.WHITE;
		newMsg.setBorderStyle(SHADOW, FlxColor.BLACK, 2);

		newMsg.screenCenter();

		for (msg in msgGroup.members)
			if (msg != null)
				msg.y -= newMsg.height;

		msgGroup.add(newMsg);

		FlxTween.tween(newMsg, {alpha: 0}, 2, {
			startDelay: 1,
			onComplete: function(t)
			{
				msgGroup.remove(newMsg);
				newMsg.destroy();
			}
		});
	}
}
