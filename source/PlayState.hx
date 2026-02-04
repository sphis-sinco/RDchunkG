package;

import flixel.FlxG;
import flixel.FlxState;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.text.FlxText;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;

class PlayState extends FlxState
{
	var creationGroup:FlxTypedGroup<Creation>;
	var creationState:Dynamic = '';
	var shadowCreation:Creation;

	var warningGroup:FlxTypedGroup<FlxText>;

	override public function create()
	{
		super.create();

		creationGroup = new FlxTypedGroup<Creation>();
		add(creationGroup);

		shadowCreation = new Creation(creationState);
		add(shadowCreation);

		changeCreation('');

		warningGroup = new FlxTypedGroup<FlxText>();
		add(warningGroup);
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		shadowCreation.setPosition(FlxG.mouse.x - shadowCreation.width / 2, FlxG.mouse.y - shadowCreation.height / 2);

		if (FlxG.mouse.justPressed)
		{
			var newCreation:Creation = new Creation(creationState);
			newCreation.setPosition(FlxG.mouse.x - newCreation.width / 2, FlxG.mouse.y - newCreation.height / 2);

			var overlaps:Bool = false;

			for (creation in creationGroup)
				if (!overlaps)
					overlaps = newCreation.overlaps(creation);
				else
					continue;

			if (!overlaps)
				creationGroup.add(newCreation);
			else
				warn('Overlapping creations are not supported');
		}

		if (FlxG.keys.justReleased.SLASH)
			openSubState(new CommandSubState());
	}

	function warn(warning:String)
	{
		var newWarning:FlxText = new FlxText();
		newWarning.text = warning;
		newWarning.size = 16;
		newWarning.color = FlxColor.RED;
		newWarning.setBorderStyle(SHADOW, FlxColor.BLACK, 2);

		newWarning.screenCenter();

		warningGroup.add(newWarning);

		FlxTween.tween(newWarning, {alpha: 0}, 2, {
			startDelay: 1,
			onComplete: function(t)
			{
				warningGroup.remove(newWarning);
				newWarning.destroy();
			}
		});
	}

	function changeCreation(newcreation:Dynamic)
	{
		shadowCreation.state = newcreation;
		creationState = shadowCreation.state;
	}
}
