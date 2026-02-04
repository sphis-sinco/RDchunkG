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
		add(input);

		msgGroup = new FlxTypedGroup<FlxText>();
		add(msgGroup);

		addMessage('Welcome');
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		input.y = FlxG.height - input.height;

		if (FlxG.keys.justReleased.ESCAPE)
			close();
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
