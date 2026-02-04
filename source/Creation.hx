import flixel.FlxSprite;
import flixel.util.FlxColor;

class Creation extends FlxSprite
{
	public var state(default, set):Dynamic = '';

	function set_state(newstate:Dynamic):Dynamic
	{
		switch (newstate)
		{
			case 'r': makeGraphic(16, 16, FlxColor.RED);
			case 'g': makeGraphic(16, 16, FlxColor.LIME);
			case 'b': makeGraphic(16, 16, FlxColor.BLUE);

			default:
				newstate = '';
				makeGraphic(16, 16, FlxColor.RED);
		}

		return newstate;
	}

	override public function new(state:Dynamic)
	{
		super();

		this.state = state;
	}
}
