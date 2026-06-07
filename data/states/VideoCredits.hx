import funkin.states.TitleState;
import flixel.addons.transition.FlxTransitionableState;
import hxvlc.flixel.FlxVideoSprite;
import funkin.backend.utils.DiscordUtil;

var skipped:Bool = false;
var controllable:Bool = false;

function create()
{
	Paths.sound('tap');
	
	//DiscordClient.changePresence('Played my song.');
	DiscordUtil.changePresence('Played my song.', 'thanK You for playing my Song');
	video = new FlxVideoSprite();
	video.load(Paths.video('endscreen'));
	video.bitmap.onFormatSetup.add(() -> {
		video.setGraphicSize(FlxG.width, FlxG.height);
		video.updateHitbox();
		video.screenCenter();
	});
	video.antialiasing = true;
	add(video);
	
	new FlxTimer().start(0.5, () -> {
		video.play();
	});
	
	new FlxTimer().start(4, () -> {
		controllable = true;
	});
}

function update(elapsed)
{
	if (controllable && controls.ACCEPT)
	{
		if (!skipped && video != null) skipCredits();
	}
}

function skipCredits()
{
	if (!skipped)
	{
		FlxG.sound.play(Paths.sound('tap'));
		skipped = true;
		video.destroy();
		
		new FlxTimer().start(3.7, () -> {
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
