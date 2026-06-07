import funkin.api.DiscordClient;
import funkin.states.TitleState;
import funkin.backend.PlayerSettings;

import flixel.addons.transition.FlxTransitionableState;

var controls = PlayerSettings.player1.controls;
var skipped:Bool = false;
var controllable:Bool = false;

function onCreate()
{
	FlxG.sound.music.stop();
	Paths.sound('tap');
	
	DiscordClient.changePresence('Played my song.');
	
	video = new FunkinVideoSprite();
	video.onFormat(() -> {
		video.screenCenter();
		video.antialiasing = true;
	});
	video.scale.set(0.66, 0.66);
	video.load(Paths.video('endscreen'));
	video.onEnd(() -> {
		end();
	});
	add(video);
	
	FlxTimer.wait(0.5, () -> {
		video.play();
	});
	
	FlxTimer.wait(4, () -> {
		controllable = true;
	});
}

function onUpdate(elapsed)
{
	if (controllable && controls.ACCEPT)
	{
		if (!skipped && video != null && video.isPlaying) skipCredits();
	}
}

function skipCredits()
{
	if (!skipped)
	{
		FlxG.sound.play(Paths.sound('tap'));
		skipped = true;
		video.stop();
		video.destroy();
		
		FlxTimer.wait(3.7, () -> {
			end();
		});
	}
}

function end()
{
	FlxTransitionableState.skipNextTransIn = true;
	FlxTransitionableState.skipNextTransOut = true;
	FlxG.switchState(new TitleState());
	if (video != null) video.destroy();
}
