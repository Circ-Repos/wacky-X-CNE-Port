import funkin.utils.CameraUtil;
import funkin.backend.PlayerSettings;
import funkin.data.Highscore;

import flixel.addons.transition.FlxTransitionableState;

import funkin.states.TitleState;

var controls = PlayerSettings.player1.controls;

function onLoad()
{
	bg = new FlxSprite().makeGraphic(1280, 720, 0xFF000000);
	bg.alpha = 0.75;
	add(bg);
	
	text = new FlxText(0, 0, null, "Are you sure you want to reset mod progress?\n\nTHIS CANNOT BE UNDONE\n\nPress Y to confirm\nPress Back to keep progress");
	text.setFormat(Paths.font("Cageroll-Standard.otf"), 40, FlxColor.WHITE, FlxTextAlign.CENTER);
	text.screenCenter();
	add(text);
}

function onUpdate()
{
	if (FlxG.keys.justPressed.Y)
	{
		{
			var song = Highscore.formatSong('expecting you', 1);
			Highscore.setScore(song, 0);
			FlxG.save.data.hesHereNow = false;
			FlxG.save.data.completedEXESong = false;
			FlxG.sound.music.volume = 0;
			movable = false;
			FlxG.sound.play(Paths.sound('confirmMenu'), 0.7);
			FlxG.camera.fade(FlxColor.BLACK, 0.25);
			FlxTimer.wait(0.75, () -> {
				FlxTransitionableState.skipNextTransIn = true;
				FlxTransitionableState.skipNextTransOut = true;
				
				FlxG.switchState(() -> {
					new TitleState();
				});
			});
		}
	}
	
	if (controls.BACK)
	{
		FlxG.sound.play(Paths.sound('cancelMenu'), 0.7);
		close();
	}
}
