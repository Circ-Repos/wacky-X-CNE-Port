import funkin.backend.Difficulty;
import funkin.backend.PlayerSettings;
import funkin.utils.CameraUtil;
import funkin.states.MainMenuState;
import funkin.states.options.OptionsState;

import flixel.addons.transition.FlxTransitionableState;
import flixel.addons.display.FlxBackdrop;

import haxe.Json;

import sys.io.File;

var movable = false;

// Sound files
var scrollSnd = Paths.sound('scrollMenu');
var confirmSnd = Paths.sound('confirmMenu');
var backSnd = Paths.sound('cancelMenu');
var controls = PlayerSettings.player1.controls;

//
var curSelected = 0;
var buttons:FlxTypedGroup;

// Assets
var imagePath = 'menus/pauseMenu/';
var options = ['resume', 'restart', 'options', 'exit'];

function onCreate()
{
	var composer = getComposer(PlayState.SONG.song.toLowerCase());
	
	overlay = new FlxSprite().makeGraphic(1280, 720, 0xFF1D1D1D);
	overlay.alpha = 0;
	overlay.camera = CameraUtil.lastCamera;
	add(overlay);
	FlxTween.tween(overlay, {alpha: 0.75}, 0.25, {ease: FlxEase.linear});
	
	grid = new FlxBackdrop(Paths.image(imagePath + 'pauseGrid'), FlxAxes.XY, 0, 0);
	grid.camera = CameraUtil.lastCamera;
	grid.scale.set(6, 6);
	grid.antialiasing = false;
	grid.alpha = 0;
	grid.velocity.set(-30, -30);
	add(grid);
	FlxTween.tween(grid, {alpha: 0.5}, 0.25, {ease: FlxEase.linear});
	
	topSpike = new FlxBackdrop(Paths.image(imagePath + 'pauseHorzSpike'), FlxAxes.X);
	topSpike.camera = CameraUtil.lastCamera;
	topSpike.velocity.x = 40;
	topSpike.x = 30;
	topSpike.y = -200;
	topSpike.scale.set(3, 3);
	topSpike.antialiasing = false;
	topSpike.updateHitbox();
	add(topSpike);
	FlxTween.tween(topSpike, {y: 0}, 0.3, {ease: FlxEase.quintOut});
	
	botSpike = new FlxBackdrop(Paths.image(imagePath + 'pauseHorzSpike'), FlxAxes.X);
	botSpike.camera = CameraUtil.lastCamera;
	botSpike.velocity.x = 40;
	botSpike.flipY = true;
	botSpike.y = 752;
	botSpike.scale.set(3, 3);
	botSpike.antialiasing = false;
	botSpike.updateHitbox();
	add(botSpike);
	FlxTween.tween(botSpike, {y: 552}, 0.3, {ease: FlxEase.quintOut});
	
	pausedText = new FlxSprite(-500, 30).loadGraphic(Paths.image(imagePath + 'pauseText'));
	pausedText.camera = CameraUtil.lastCamera;
	pausedText.scale.set(3, 3);
	pausedText.antialiasing = false;
	pausedText.updateHitbox();
	add(pausedText);
	FlxTween.tween(pausedText, {x: 750}, 0.3, {ease: FlxEase.quintOut, startDelay: 0.1});
	
	if (FlxG.save.data.hesHereNow) warmlyText = new FlxBackdrop(Paths.image(imagePath + 'pausePlay'), FlxAxes.X);
	else warmlyText = new FlxBackdrop(Paths.image(imagePath + 'pauseWarmly'), FlxAxes.X);
	warmlyText.camera = CameraUtil.lastCamera;
	warmlyText.x += 750;
	warmlyText.y = 610;
	warmlyText.velocity.x = -60;
	warmlyText.alpha = 0;
	warmlyText.scale.set(3, 3);
	warmlyText.antialiasing = false;
	warmlyText.updateHitbox();
	add(warmlyText);
	FlxTween.tween(warmlyText, {alpha: 1}, 5, {ease: FlxEase.linear, startDelay: 2});
	
	bar = new FlxSprite(-800, 0).loadGraphic(Paths.image(imagePath + 'pauseSidebar'));
	bar.camera = CameraUtil.lastCamera;
	bar.scale.set(3, 3);
	bar.antialiasing = false;
	bar.updateHitbox();
	add(bar);
	FlxTween.tween(bar, {x: 0}, 0.4, {ease: FlxEase.quintOut});
	
	txt1 = new FlxText();
	txt1.setFormat(Paths.font('calibrib.ttf'), 64, FlxColor.WHITE, FlxTextAlign.RIGHT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	txt1.text = 'SONG: ' + songName + ' | ' + Difficulty.getCurrentDifficultyString().toUpperCase();
	txt1.borderSize = 6;
	txt1.scale.set(0.5, 0.5);
	txt1.updateHitbox();
	txt1.setPosition(1800, 120);
	txt1.camera = CameraUtil.lastCamera;
	add(txt1);
	FlxTween.tween(txt1, {x: 1260 - txt1.width}, 0.4, {ease: FlxEase.quintOut, startDelay: 0.2});
	
	txt2 = new FlxText();
	txt2.setFormat(Paths.font('calibrib.ttf'), 64, FlxColor.WHITE, FlxTextAlign.RIGHT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	txt2.text = 'by ' + composer;
	txt2.borderSize = 6;
	txt2.scale.set(0.5, 0.5);
	txt2.updateHitbox();
	txt2.setPosition(1800, txt1.y + 40);
	txt2.camera = CameraUtil.lastCamera;
	add(txt2);
	FlxTween.tween(txt2, {x: 1260 - txt2.width}, 0.4, {ease: FlxEase.quintOut, startDelay: 0.25});
	
	txt3 = new FlxText();
	txt3.setFormat(Paths.font('calibrib.ttf'), 64, FlxColor.WHITE, FlxTextAlign.RIGHT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	txt3.text = 'Current Deaths: ' + PlayState.deathCounter;
	txt3.borderSize = 6;
	txt3.scale.set(0.5, 0.5);
	txt3.updateHitbox();
	txt3.setPosition(1800, txt2.y + 40);
	txt3.x -= txt3.width;
	txt3.camera = CameraUtil.lastCamera;
	add(txt3);
	FlxTween.tween(txt3, {x: 1260 - txt3.width}, 0.4, {ease: FlxEase.quintOut, startDelay: 0.3});
	
	cursor = new FlxSprite(0, 0).loadGraphic(Paths.image(imagePath + 'pauseCursor'));
	cursor.camera = CameraUtil.lastCamera;
	cursor.scale.set(3, 3);
	cursor.antialiasing = false;
	cursor.visible = false;
	cursor.updateHitbox();
	add(cursor);
	
	buttons = new FlxTypedGroup();
	add(buttons);
	for (i in 0...options.length)
	{
		var option = options[i];
		
		var sprite = new FlxSprite();
		sprite.frames = Paths.getSparrowAtlas(imagePath + 'pauseButtons');
		sprite.animation.addByPrefix('idle', option + 'Idle', 12, true);
		sprite.animation.addByPrefix('selected', option + 'Hover', 12, true);
		sprite.animation.play('idle');
		sprite.setPosition(-570, 80);
		sprite.scale.set(3, 3);
		sprite.updateHitbox();
		sprite.y += 150 * i;
		sprite.camera = CameraUtil.lastCamera;
		sprite.ID = i;
		sprite.antialiasing = false;
		buttons.add(sprite);
		
		FlxTween.tween(sprite, {x: sprite.x + 594 + (12 * i)}, 0.42, {ease: FlxEase.quintOut, startDelay: 0.02 * i});
	}
	
	FlxTimer.wait(0.5, () -> {
		cursor.visible = true;
		movable = true;
		changeOption(0);
	});
	
	pauseMusic = new FlxSound();
	pauseMusic.loadEmbedded(Paths.music('breakfast'), true, true);
	pauseMusic.volume = 0;
	FlxTimer.wait(0.5, pauseMusic.play);
	FlxG.sound.list.add(pauseMusic);
}

var overlapping:Bool;

function onUpdate(elapsed)
{
	if (pauseMusic.volume < 0.5) pauseMusic.volume += 0.04 * elapsed;
	
	for (i in buttons)
	{
		if (i.ID == curSelected)
		{
			cursor.x = i.x - 12;
			cursor.y = i.y - 12;
		}
	}
	
	if (movable)
	{
		if (FlxG.keys.justPressed.ESCAPE)
		{
			FlxG.sound.play(backSnd);
			close();
		}
		
		if (controls.UI_UP_P) changeOption(-1);
		
		if (controls.UI_DOWN_P) changeOption(1);
		
		if (controls.ACCEPT) select();
	}
}

function changeOption(change, ?noSound:Bool)
{
	if (!movable) return;
	
	if (!noSound) FlxG.sound.play(scrollSnd, 0.7);
	curSelected = FlxMath.wrap(curSelected + change, 0, options.length - 1);
	
	for (i in buttons)
	{
		i.animation.play(i.ID == curSelected ? 'selected' : 'idle', true);
	}
	
	FlxTween.cancelTweensOf(cursor.scale);
	cursor.scale.set(3.2, 3);
	FlxTween.tween(cursor.scale, {x: 3, y: 3}, 0.3, {ease: FlxEase.quartOut});
}

function select()
{
	for (i in buttons)
	{
		if (i.ID == curSelected)
		{
			i.scale.set(2.7, 2.7);
			FlxTween.tween(i.scale, {x: 3.2, y: 3.2}, 0.4, {ease: FlxEase.elasticOut});
		}
	}
	
	pauseMusic.pause();
	byeHUD();
	
	FlxTween.cancelTweensOf(cursor.scale);
	cursor.scale.set(3, 3);
	FlxTween.tween(cursor.scale, {x: 3.5, y: 3.5}, 0.3, {ease: FlxEase.quartOut});
	FlxTween.tween(cursor, {alpha: 0}, 0.2, {startDelay: 0.04});
	
	movable = false;
	
	switch (options[curSelected])
	{
		case 'resume':
			FlxG.sound.play(confirmSnd, 0.7);
			FlxTimer.wait(0.5, close);
		case 'restart':
			PlayState.instance.paused = true;
			PlayState.instance.audio.volume = 0;
			PlayState.instance.camGame.fade(FlxColor.BLACK, 0.25);
			PlayState.instance.camHUD.fade(FlxColor.BLACK, 0.25);
			FlxG.sound.play(backSnd, 0.7);
			
			// FlxTransitionableState.skipNextTransIn = true;
			// FlxTransitionableState.skipNextTransOut = true;
			
			PlayState.prepareForSong(songName, PlayState.storyMeta.difficulty, false);
			FlxTimer.wait(0.4, FlxG.resetState);
		case 'options':
			FlxG.sound.play(confirmSnd, 0.7);
			PlayState.instance.camGame.fade(FlxColor.BLACK, 0.25);
			PlayState.instance.camHUD.fade(FlxColor.BLACK, 0.25);
			PlayState.prepareForSong(songName, PlayState.storyMeta.difficulty, false);
			FlxTimer.wait(0.4, () -> {
				FlxG.switchState(() -> {
					new OptionsState();
				});
			});
			OptionsState.onPlayState = true;
		case 'exit':
			PlayState.deathCounter = 0;
			FlxG.sound.play(backSnd, 0.7);
			
			PlayState.instance.camGame.fade(FlxColor.BLACK, 0.25);
			PlayState.instance.camHUD.fade(FlxColor.BLACK, 0.25);
			FlxTimer.wait(0.4, () -> {
				FlxG.switchState(() -> {
					FunkinSound.playMusic(Paths.music('freakyMenu'));
					new MainMenuState();
				});
			});
	}
}

function byeHUD()
{
	FlxTween.cancelTweensOf(txt1);
	FlxTween.cancelTweensOf(txt3);
	FlxTween.tween(overlay, {alpha: 0}, 0.3, {ease: FlxEase.linear});
	FlxTween.tween(grid, {alpha: 0}, 0.3, {ease: FlxEase.linear});
	FlxTween.tween(topSpike, {y: -200}, 0.3, {ease: FlxEase.quintIn});
	FlxTween.tween(botSpike, {y: 752}, 0.3, {ease: FlxEase.quintIn});
	FlxTween.tween(pausedText, {x: 1300}, 0.25, {ease: FlxEase.quintIn});
	FlxTween.tween(warmlyText, {y: 1000}, 0.3, {ease: FlxEase.linear});
	FlxTween.tween(txt1, {x: 1800}, 0.3, {ease: FlxEase.quintIn});
	FlxTween.tween(txt2, {x: 1800}, 0.3, {ease: FlxEase.quintIn});
	FlxTween.tween(txt3, {x: 1800}, 0.3, {ease: FlxEase.quintIn});
	FlxTween.tween(bar, {x: -800}, 0.25, {ease: FlxEase.quartIn, startDelay: 0.15});
	for (i in buttons)
	{
		FlxTween.tween(i, {x: -800}, 0.25, {ease: FlxEase.quartIn, startDelay: 0.15});
	}
}

function onDestroy()
{
	FlxTween.cancelTweensOf(pauseMusic);
	pauseMusic.volume = 0;
	pauseMusic.destroy();
}

function getComposer(song):String
{
	var rawJson = File.getContent(Paths.modFolders(StringTools.replace('songs/' + song + '/data/metadata.json', ' ', '-')));
	var data = Json.parse(rawJson);
	
	var comp = data.composer;
	return comp;
}
