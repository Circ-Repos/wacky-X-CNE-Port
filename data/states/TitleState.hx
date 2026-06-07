//import funkin.api.DiscordClient;
//import funkin.backend.PlayerSettings;
import flixel.addons.transition.FlxTransitionableState;

import funkin.backend.utils.DiscordUtil;
import funkin.states.MainMenuState;
import funkin.states.TitleState;
import flixel.addons.display.FlxBackdrop;
import flixel.text.FlxTextBorderStyle;
import flixel.text.FlxText;
import flixel.text.FlxTextAlign;
import openfl.display.BlendMode;
import hxvlc.flixel.FlxVideoSprite;

var skippedIntro:Bool = false;
var controllable:Bool = true;
var introJingle:FlxSound;

function create()
{
	if (FlxG.save.data.completedEXESong == null) FlxG.save.data.completedEXESong = false;
	if (FlxG.save.data.hesHereNow == null) FlxG.save.data.hesHereNow = false;
	
	persistentDraw = true;
	persistentUpdate = true;
	
	Paths.music('freakyMenu');
	Paths.video('start');
	if(!DiscordUtil.initialized) DiscordUtil.init();
	DiscordUtil.call("onMenuLoaded", ["Title Screen"]);
	//DiscordClient.changePresence('Title Screen');
	FlxG.sound.music = null;
	FlxG.mouse.visible = false;
	
	bg = new FlxSprite().makeGraphic(1280, 720, 0xFF191921);
	bg.visible = false;
	add(bg);
	
	halftone = new FlxBackdrop(Paths.image('menus/mainMenu/halftones'), FlxAxes.XY);
	halftone.velocity.x = -30;
	halftone.velocity.y = -30;
	halftone.visible = false;
	add(halftone);
	
	topSpike = new FlxBackdrop(Paths.image('menus/horzSpike'), FlxAxes.X);
	topSpike.velocity.x = 40;
	topSpike.x = 30;
	topSpike.y = -40;
	add(topSpike);
	
	botSpike = new FlxBackdrop(Paths.image('menus/horzSpike'), FlxAxes.X);
	botSpike.velocity.x = 40;
	botSpike.flipY = true;
	botSpike.y = 648;
	add(botSpike);
	
	logo = new FlxSprite(0, -98).loadGraphic(Paths.image('menus/titleMenu/fullLogo'));
	if (FlxG.save.data.hesHereNow) logo.loadGraphic(Paths.image('menus/titleMenu/fullLogoX'));
	logo.scale.set(0.405, 0.405);
	logo.updateHitbox();
	logo.screenCenter(FlxAxes.X);
	logo.visible = false;
	add(logo);
	
	textEcho = new FlxText(0, 570, null, "PRESS ENTER TO BEGIN");
	textEcho.setFormat(Paths.font("Cageroll-Standard.otf"), 100, FlxColor.WHITE, FlxTextAlign.CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.WHITE);
	textEcho.scale.set(0.5, 0.5);
	textEcho.borderSize = 8;
	textEcho.updateHitbox();
	textEcho.screenCenter(FlxAxes.X);
	textEcho.alpha = 0;
	add(textEcho);
	
	text = new FlxText(0, 570, null, "PRESS ENTER TO BEGIN");
	text.setFormat(Paths.font("Cageroll-Standard.otf"), 100, 0xFFFFDA00, FlxTextAlign.CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	text.scale.set(0.5, 0.5);
	text.borderSize = 8;
	text.updateHitbox();
	text.screenCenter(FlxAxes.X);
	text.visible = false;
	add(text);
	
	// video = new FunkinVideoSprite();
	// video.onFormat(() -> {
	// 	video.screenCenter();
	// 	video.antialiasing = true;
	// });
	// video.load(Paths.video('start'));
	// video.onStart(() -> {
	// 	controllable = true;
	// });
	// video.onEnd(() -> {
	// 	skipIntro();
	// });
	// add(video);

	video = new FlxVideoSprite();
	video.load(Paths.video('start'));
	video.bitmap.onFormatSetup.add(() -> {
		video.setGraphicSize(FlxG.width, FlxG.height);
		video.updateHitbox();
		video.screenCenter();
	});
	video.antialiasing = true;
	add(video);

	
	new FlxTimer().start(0.2, function(tmr:FlxTimer) {
		introJingle = FlxG.sound.play(Paths.music('wackyxtitle'));
	});

	new FlxTimer().start(1.15, function(tmr:FlxTimer) {
		video.play();
	});
	new FlxTimer().start(1.15 + 5, function(tmr:FlxTimer) {
		skipIntro();
	});
}

var entered:Bool = false;
var enterSine:Float = 0;

function update(elapsed)
{
	if (controllable && (controls.ACCEPT || FlxG.mouse.justPressed))
	{
		if (!skippedIntro && video != null && video.isPlaying) skipIntro();
		else if (!entered) pressEnter();
	}
	
	if (!entered)
	{
		enterSine += 180 * elapsed;
		text.alpha = 1 - Math.sin((Math.PI * enterSine) / 180);
	}

}

function pressEnter()
{
	entered = true;
	text.alpha = 1;
	
	FlxG.sound.play(Paths.sound('confirmMenu'));
	
	textEcho.alpha = 0.5;
	FlxTween.tween(textEcho, {alpha: 0}, 0.6, {ease: FlxEase.sineIn});
	FlxTween.tween(textEcho.scale, {x: 0.7, y: 0.7}, 0.7, {ease: FlxEase.quartOut});
	
	text.scale.set(0.7, 0.5);
	FlxTween.color(text, 0.75, FlxColor.WHITE, 0xFFFFDA00, {ease: FlxEase.sineOut});
	FlxTween.tween(text.scale, {x: 0.6, y: 0.6}, 0.5, {ease: FlxEase.elasticOut});
	
	if (introJingle != null)
	{
		introJingle.fadeOut(0.5, 0, () -> {
			introJingle.stop();
			introJingle.kill();
		});
	}
	new FlxTimer().start(0.75, (_) -> {
		FlxG.switchState(new MainMenuState());
	});
}

function skipIntro()
{
	if (!skippedIntro)
	{
		FlxG.sound.play(Paths.sound('wackyXshine'), 0.7);
		logo.visible = true;
		text.visible = true;
		halftone.visible = true;
		bg.visible = true;
		controllable = true;

		skippedIntro = true;
		video.visible = false;
		video.stop();
		video.destroy();
		FlxG.camera.flash(FlxColor.WHITE, 0.75);
	}
}
