import flixel.FlxSprite;
import flixel.util.FlxColor;

class Creation extends FlxSprite
{
	override public function new()
	{
		super();

		makeGraphic(16, 16, FlxColor.RED);
	}
}
