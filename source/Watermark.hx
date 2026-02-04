import flixel.FlxG;
import flixel.util.FlxColor;
import lime.app.Application;
import openfl.text.TextField;
import openfl.text.TextFormat;

class Watermark extends TextField
{
	override public function new()
	{
		super();

		selectable = false;
		mouseEnabled = false;

		this.y = this.x = 2;
		text = "Runker Alpha " + Application.current.meta.get('version');

		defaultTextFormat = new TextFormat(null, 16, FlxColor.WHITE);
		width = defaultTextFormat.size * ((FlxG.width - (x * 2)) / defaultTextFormat.size);
	}
}
