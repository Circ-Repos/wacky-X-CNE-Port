import funkin.states.MainMenuState;
import flixel.text.FlxTextBorderStyle;
import flixel.text.FlxText;
import flixel.text.FlxTextAlign;

var can = true;
var camDeath = new FlxCamera();

function create(e)
{
	e.cancel();
    camDeath = new FlxCamera();
	camDeath.bgColor = FlxColor.BLACK;
	camDeath.alpha = 1;
	FlxG.cameras.add(camDeath, false);
    camDeath.zoom = 1;

	overlay = new FlxSprite().makeGraphic(1280, 720, 0xFF000000);
	overlay.camera = camDeath;
	add(overlay);
	
	text = new FlxText(0, 0, null, "WANT TO TRY AGAIN?");
	text.setFormat(Paths.font("Cageroll-Standard.otf"), 60, FlxColor.WHITE, FlxTextAlign.CENTER);
	text.camera = camDeath;
	text.screenCenter();
	add(text);
	
	camDeath.flash(0xFFFF3C3C, 2.5);
}

function update()
{
	if (can)
	{
		if (controls.ACCEPT)
		{
			PlayState.instance.paused = true;
			PlayState.instance.camGame.fade(FlxColor.BLACK, 0.25);
			PlayState.instance.camHUD.fade(FlxColor.BLACK, 0.25);
			can = false;
			text.visible = false;
			FlxG.sound.play(Paths.sound('laugh'), 1);
			new FlxTimer().start(3, FlxG.resetState);
		};
		
		if (controls.BACK)
		{
			PlayState.instance.camGame.fade(FlxColor.BLACK, 0.01);
			PlayState.instance.camHUD.fade(FlxColor.BLACK, 0.01);
			can = false;
			FlxG.switchState(new MainMenuState());
		}
	}
}
