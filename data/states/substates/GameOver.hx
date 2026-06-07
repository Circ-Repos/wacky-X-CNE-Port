import funkin.utils.CameraUtil;
import funkin.backend.PlayerSettings;
import funkin.states.MainMenuState;

var controls = PlayerSettings.player1.controls;
var can = true;

function onCreate()
{
	overlay = new FlxSprite().makeGraphic(1280, 720, 0xFF000000);
	overlay.camera = CameraUtil.lastCamera;
	add(overlay);
	
	text = new FlxText(0, 0, null, "WANT TO TRY AGAIN?");
	text.setFormat(Paths.font("Cageroll-Standard.otf"), 60, FlxColor.WHITE, FlxTextAlign.CENTER);
	text.camera = CameraUtil.lastCamera;
	text.screenCenter();
	add(text);
	
	CameraUtil.lastCamera.flash(0xFFFF3C3C, 2.5);
}

function onUpdate()
{
	if (can)
	{
		if (controls.ACCEPT)
		{
			PlayState.instance.paused = true;
			PlayState.instance.audio.volume = 0;
			PlayState.instance.camGame.fade(FlxColor.BLACK, 0.25);
			PlayState.instance.camHUD.fade(FlxColor.BLACK, 0.25);
			can = false;
			text.visible = false;
			FlxG.sound.play(Paths.sound('laugh'), 1);
			PlayState.prepareForSong(songName, PlayState.storyMeta.difficulty, false);
			FlxTimer.wait(3, FlxG.resetState);
		};
		
		if (controls.BACK)
		{
			PlayState.instance.camGame.fade(FlxColor.BLACK, 0.01);
			PlayState.instance.camHUD.fade(FlxColor.BLACK, 0.01);
			can = false;
			FlxG.switchState(() -> {
				FunkinSound.playMusic(Paths.music('freakyMenu'));
				new MainMenuState();
			});
		}
	}
}
