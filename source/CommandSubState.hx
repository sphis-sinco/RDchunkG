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

	override function create() {
		super.create();

		backdrop = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.WHITE);
		backdrop.alpha = 0.5;
		add(backdrop);

		msgGroup = new FlxTypedGroup<FlxText>();
		add(msgGroup);
	}
	
}