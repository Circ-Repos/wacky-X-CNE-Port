/**
 * [Setup.hx]
 * Script that handles setting up things for maximum wackiness.
 * Mostly making the UI non-antialiased in wacky-style songs.
 */

import flixel.FlxSprite;

function onLoad()
{
	if (ClientPrefs.downScroll) ClientPrefs.comboOffset = [62, 94, 208, -211];
	else ClientPrefs.comboOffset = [62, -264, 208, 304];
}

function onCreatePost()
{
	countdownSpr = new FlxSprite(0, 0).loadGraphic(Paths.image("UI/game/countdown/3"));
	countdownSpr.screenCenter();
	countdownSpr.scale.set(3, 3);
	countdownSpr.antialiasing = false;
	countdownSpr.camera = camHUD;
	countdownSpr.visible = false;
	add(countdownSpr);
	
	playHUD.ratingPrefix = "UI/game/ratings/";
	
	Paths.getSparrowAtlas('characters/hurtFX');
	Paths.sound('missnote1');
	Paths.sound('missnote2');
	Paths.sound('missnote3');
	
	Paths.image('menus/pauseMenu/pauseHorzSpike');
	Paths.image('menus/pauseMenu/pauseText');
	Paths.image('menus/pauseMenu/pausePlay');
	Paths.image('menus/pauseMenu/pauseWarmly');
	Paths.image('menus/pauseMenu/pauseCursor');
	Paths.image('menus/pauseMenu/pauseSidebar');
	Paths.getSparrowAtlas('menus/pauseMenupauseButtons');
	
	Paths.music("breakfast");
	
	Paths.sound('wacky_pause');
	
	iconP1.antialiasing = false;
	iconP2.antialiasing = false;
	if (ClientPrefs.timeBarType != 'Disabled')
	{
		playHUD.timeBar.setColors(dad.healthColour, FlxColor.BLACK);
		playHUD.timeBar.bg.loadGraphic(Paths.image("UI/game/timeBar"));
		playHUD.timeBar.bg.antialiasing = false;
		playHUD.timeBar.setBGOffset(-20, -10);
		
		playHUD.timeTxt.setFormat(Paths.font("ReadyForMoreBB-Bold.otf"), 12, FlxColor.WHITE, FlxTextAlign.CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		playHUD.timeTxt.borderSize = 2;
		playHUD.timeTxt.scale.set(2, 2);
		playHUD.timeTxt.y += 9;
		playHUD.timeTxt.antialiasing = false;
	}
	
	// healthBar.bg.visible = false;
	
	// Makes the camera snap to the initial position as soon as the game loads
	camGame.snapToTarget();
	
	playHUD.ratingGraphic.antialiasing = false;
	
	playHUD.healthBar.bg.loadGraphic(Paths.image("UI/game/healthBar"));
	playHUD.healthBar.bg.antialiasing = false;
	playHUD.healthBar.setBGOffset(-25, -10);
}

function onPause()
{
	FlxG.sound.play(Paths.sound('wacky_pause'), 0.7);
	FlxG.camera.followLerp = 0;
	persistentUpdate = false;
	persistentDraw = true;
	paused = true;
	
	if (audio.inst != null) audio.pause();
	
	openSubState(new HScriptSubstate("Pause"));
	return ScriptConstants.STOP_FUNC;
}

function onGameOver()
{
	PlayState.deathCounter++;
	FlxG.sound.play(Paths.sound('THEEVILNOISE'), 0.7);
	FlxG.camera.followLerp = 0;
	persistentUpdate = false;
	persistentDraw = true;
	paused = true;
	
	if (audio.inst != null) audio.pause();
	
	openSubState(new HScriptSubstate("GameOver"));
	return ScriptConstants.STOP_FUNC;
}

function noteMiss(note)
{
	if (boyfriend.curCharacter == 'dahlia')
	{
		randomHurtAnim();
		FlxG.sound.play(Paths.soundRandom('missnote', 1, 3), 0.4);
	}
}

function noteMissPress(note)
{
	if (boyfriend.curCharacter == 'dahlia') randomHurtAnim();
}

function randomHurtAnim()
{
	var r:Int = FlxG.random.int(1, 2);
	// sigh
	if (r == 1)
	{
		boyfriend.playAnim('hurt1', true);
		boyfriend.addOffset('hurt1', FlxG.random.int(260, 320), 138);
		spawnHurt(0);
	}
	else
	{
		boyfriend.playAnim('hurt2', true);
		boyfriend.addOffset('hurt2', FlxG.random.int(120, 180), 70);
		spawnHurt(1);
	}
	boyfriend.specialAnim = true;
}

function onCountdownTick(tick)
{
	if (tick == 0) countdownSpr.visible = true;
	if (tick == 1) countdownSpr.loadGraphic(Paths.image("UI/game/countdown/2"));
	if (tick == 2) countdownSpr.loadGraphic(Paths.image("UI/game/countdown/1"));
	if (tick == 3) countdownSpr.loadGraphic(Paths.image("UI/game/countdown/go"));
	if (tick == 4) FlxTween.tween(countdownSpr, {alpha: 0}, 0.25);
	
	if (tick < 4)
	{
		FlxTween.cancelTweensOf(countdownSpr.scale);
		countdownSpr.scale.set(3.7, 3.2);
		FlxTween.tween(countdownSpr.scale, {x: 3, y: 3}, 0.3, {ease: FlxEase.quartOut});
	}
}

function spawnHurt(dir)
{
	var offX = boyfriend.x - (boyfriend.width) + FlxG.random.int(-20, 20);
	var offY = boyfriend.y - (boyfriend.height / 2) + FlxG.random.int(-20, 20);
	
	var ouch:FlxSprite = new FlxSprite(offX, offY);
	ouch.frames = Paths.getSparrowAtlas('characters/hurtFX');
	ouch.animation.addByPrefix('fx', 'hurtFX', 24, false);
	ouch.animation.play('fx');
	ouch.antialiasing = false;
	ouch.scale.set(3, 3);
	ouch.updateHitbox();
	if (dir == 1)
	{
		ouch.x += 320;
		ouch.y += 50;
		ouch.angle = FlxG.random.float(120, 180);
	}
	else
	{
		ouch.x -= 60;
		ouch.y += 12;
		ouch.angle = FlxG.random.float(-40, 10);
	}
	add(ouch);
}
