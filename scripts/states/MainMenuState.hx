/**
 * [MainMenuState.hx]
 * Menu that allows you to access every other menu in the mod.
 */

import flixel.FlxSprite;

import funkin.api.DiscordClient;
import funkin.backend.Difficulty;
import funkin.backend.PlayerSettings;
import funkin.scripting.ScriptedState;
import funkin.states.TitleState;
import funkin.states.FreeplayState;
import funkin.states.CreditsState;
import funkin.states.options.OptionsState;
import funkin.states.substates.GameplayChangersSubstate;
import funkin.data.Highscore;

import flixel.addons.display.FlxBackdrop;
import flixel.addons.transition.FlxTransitionableState;
import flixel.text.FlxText;

var movable = true;
var curSelected = 0;
var controls = PlayerSettings.player1.controls;

// Sound files
var scrollSnd = Paths.sound('scrollMenu');
var confirmSnd = Paths.sound('confirmMenu');
var backSnd = Paths.sound('cancelMenu');

// Assets
var imagePath = 'menus/mainMenu/';
var options = ['song', 'options', 'credits'];
var buttons:FlxTypedGroup;

/**
 * Array containing the character art and scale of that art.
 * [Name of character, Scale of art]
 */
var charArt = [
	['dahlia', 0.75],
	['2017x', 0.66]
];

/**
 * Array containing the position data for the character art.
 * Must be in the same order as charArt.
 * [X, Y]
 */
var charOffsets = [
	[80, 0],
	[-120, 0]
];

var replayLines = [
	"BACK FOR MORE?",
	"CAN'T GET\nENOUGH, HUH?",
	"I'VE MISSED YOU,\nOLD FRIEND",
	"WELCOME BACK!",
	"FOR OLD\nTIMES SAKES",
	"LET'S BEGIN",
	"READY FOR ANOTHER ROUND?",
	"UP FOR ANOTHER ROUND?",
	"WANT TO PLAY\nWITH ME?",
	"WANT TO TRY AGAIN?",
	"THIS IS MY\nFAVORITE PART",
	"COME WITH ME",
	"BEEN EXPECTING YOU",
	"HOW JOYOUS",
	"OK"
];

var art:FlxSprite;
var randChar:Int;
var halftone:FlxBackdrop;
var charText:FlxBackdrop;
var topSpike:FlxBackdrop;
var botSpike:FlxBackdrop;

/**
 * [onLoad()]
 * Called when the script is loaded.
 * Loads assets and sets the bpm (temporary).
 */
function onLoad()
{
	FlxG.mouse.visible = true;
	
	persistentDraw = true;
	persistentUpdate = true;
	
	Conductor.bpm = 140;
	
	DiscordClient.changePresence('Main Menu');
	
	add(new FlxSprite().makeGraphic(1280, 720, 0xFF191921));
	
	halftone = new FlxBackdrop(Paths.image(imagePath + 'halftones'), FlxAxes.XY);
	halftone.velocity.x = -30;
	halftone.velocity.y = -30;
	add(halftone);
	
	if (!FlxG.save.data.hesHereNow)
	{
		if (FlxG.random.int(1, 50) == 1)
		{
			charArt.insert(2, ['x', 0.7]);
			charOffsets.insert(2, [-80, -20]);
		}
		randChar = FlxG.random.int(0, charArt.length - 1);
		lastChar = randChar;
	}
	else
	{
		charArt.remove(['2017x', 0.66]);
		charOffsets.remove([-120, 0]);
		charArt.insert(1, ['x', 0.7]);
		charOffsets.insert(1, [-80, -20]);
		randChar = 1;
	}
	
	charText = new FlxBackdrop(Paths.image(imagePath + 'charText/' + charArt[randChar][0]), FlxAxes.X);
	charText.velocity.x = -80;
	charText.alpha = 0;
	charText.blend = BlendMode.ADD;
	add(charText);
	
	FlxTween.tween(charText, {alpha: 0.4}, 0.7, {ease: FlxEase.sineOut});
	
	topSpike = new FlxBackdrop(Paths.image('menus/horzSpike'), FlxAxes.X);
	topSpike.velocity.x = 40;
	topSpike.x = 30;
	add(topSpike);
	
	botSpike = new FlxBackdrop(Paths.image('menus/horzSpike'), FlxAxes.X);
	botSpike.velocity.x = 40;
	botSpike.flipY = true;
	botSpike.y = 608;
	add(botSpike);
	
	art = new FlxSprite().loadGraphic(Paths.image(imagePath + 'charArt/' + charArt[randChar][0]));
	art.scale.set(charArt[randChar][1], charArt[randChar][1]);
	art.updateHitbox();
	art.scrollFactor.set();
	art.alpha = 0;
	art.x = charOffsets[randChar][0] - 100;
	art.y = charOffsets[randChar][1];
	if (!FlxG.save.data.hesHereNow) art.velocity.x = 4;
	add(art);
	
	FlxTween.tween(art, {alpha: 1, x: charOffsets[randChar][0]}, 0.7, {ease: FlxEase.sineOut});
	
	sideBar = new FlxSprite(682, 0).loadGraphic(Paths.image(imagePath + 'sidebar'));
	add(sideBar);
	
	if (!FlxG.save.data.hesHereNow) logo = new FlxSprite(876, 100).loadGraphic(Paths.image(imagePath + 'wackyLogo'));
	else logo = new FlxSprite(876, 60).loadGraphic(Paths.image(imagePath + 'wackyLogoX'));
	logo.scale.set(0.23, 0.23);
	logo.updateHitbox();
	add(logo);
	
	if (!FlxG.save.data.hesHereNow) logoHitbox = new FlxSprite(logo.x + 16, logo.y + 34).makeGraphic(logo.width, logo.height, FlxColor.RED);
	else logoHitbox = new FlxSprite(logo.x + 16, logo.y + 46).makeGraphic(logo.width, logo.height, FlxColor.RED);
	logoHitbox.scale.set(0.9, 0.45);
	logoHitbox.updateHitbox();
	logoHitbox.visible = false;
	add(logoHitbox);
	
	infoTxt = new FlxText(1025, 670, null, "NIGHTMARE VISION (dev)\nPSYCH ENGINE 0.5.2h\nFRIDAY NIGHT FUNKIN' 0.2.7", 16);
	infoTxt.setFormat(Paths.font("Cageroll-Standard.otf"), 16, FlxColor.BLACK, FlxTextAlign.RIGHT);
	infoTxt.scrollFactor.set();
	add(infoTxt);
	
	var songScore = Highscore.getScore('expecting you', 1);
	
	scoreTxt = new FlxText(1040, 240, null, "HIGH SCORE: " + songScore);
	scoreTxt.setFormat(Paths.font("Cageroll-Standard.otf"), 24, FlxColor.BLACK, FlxTextAlign.CENTER);
	scoreTxt.scrollFactor.set();
	scoreTxt.x -= (scoreTxt.width / 2);
	add(scoreTxt);
	
	cursors = new FlxTypedGroup();
	add(cursors);
	
	buttons = new FlxTypedGroup();
	add(buttons);
	
	buttHitboxes = new FlxTypedGroup();
	add(buttHitboxes);
	
	for (i in 0...options.length)
	{
		var option = options[i];
		
		var cursor = new FlxSprite().loadGraphic(Paths.image(imagePath + 'cursors/' + option));
		cursor.ID = i;
		cursor.scale.set(0.67, 0.67);
		cursor.visible = false;
		cursors.add(cursor);
		
		var sprite = new FlxSprite();
		if (!FlxG.save.data.hesHereNow) sprite.frames = Paths.getSparrowAtlas(imagePath + 'buttons');
		else sprite.frames = Paths.getSparrowAtlas(imagePath + 'buttonsX');
		sprite.animation.addByPrefix('idle', option + ' idle', 12, true);
		sprite.animation.addByPrefix('selected', option + ' hover', 12, true);
		sprite.animation.play('idle');
		sprite.ID = i;
		sprite.scale.set(0.66, 0.66);
		sprite.updateHitbox();
		buttons.add(sprite);
		
		// to prevent the icons overlapping each other when mousing
		if (i == 0) var hitbox = new FlxSprite().makeGraphic(445, 126, FlxColor.RED);
		else if (i == 1) var hitbox = new FlxSprite().makeGraphic(236, 107, FlxColor.RED);
		else if (i == 2) var hitbox = new FlxSprite().makeGraphic(220, 107, FlxColor.RED);
		hitbox.visible = false;
		hitbox.ID = i;
		buttHitboxes.add(hitbox);
	}
	
	cursors.forEach(function(spr:FlxSprite) {
		if (spr.ID == 0) spr.setPosition(667, 237);
		if (spr.ID == 1) spr.setPosition(934, 385);
		if (spr.ID == 2) spr.setPosition(694, 385);
	});
	
	buttons.forEach(function(spr:FlxSprite) {
		if (spr.ID == 0) spr.setPosition(799, 280);
		if (spr.ID == 1) spr.setPosition(1006, 416);
		if (spr.ID == 2) spr.setPosition(768, 416);
	});
	
	buttHitboxes.forEach(function(hbx:FlxSprite) {
		buttons.forEach(function(spr:FlxSprite) {
			if (hbx.ID == spr.ID)
			{
				hbx.x = spr.x + 18;
				hbx.y = spr.y;
			}
		});
	});
	
	screenCover = new FlxSprite().makeGraphic(1280, 720, 0xFF000000);
	screenCover.alpha = 0;
	add(screenCover);
	
	dArt = new FlxSprite(-80, -20).loadGraphic(Paths.image(imagePath + 'charArt/x-dark'));
	dArt.scale.set(0.7, 0.7);
	dArt.updateHitbox();
	dArt.scrollFactor.set();
	dArt.alpha = 0;
	add(dArt);
	
	var randLine = FlxG.random.int(0, replayLines.length - 1);
	
	replayTxt = new FlxText(900, 0, 700, replayLines[randLine], 32);
	replayTxt.setFormat(Paths.font("Cageroll-Standard.otf"), 50, FlxColor.WHITE, FlxTextAlign.CENTER);
	if (!FlxG.save.data.completedEXESong) replayTxt.text = "LET'S CONTINUE WHERE WE LEFT OFF, SHALL WE?";
	replayTxt.screenCenter(FlxAxes.Y);
	replayTxt.x -= (replayTxt.width / 2);
	replayTxt.visible = false;
	add(replayTxt);
	
	for (i in 0...charArt.length)
	{
		Paths.image('menus/bios/characters/' + charArt[i][0] + '/char');
	}
	
	if (!FlxG.save.data.hesHereNow)
	{
		FlxTimer.loop(10, () -> {
			switchChar();
		}, 0);
	}
	
	changeOption(0);
}

/**
 * [onUpdate()]
 * Called every frame.
 * Sets the song position in the Conductor and handles player inputs.
 */
function onUpdate(elapsed)
{
	if (FlxG.sound.music != null) Conductor.songPosition = FlxG.sound.music.time;
	
	if (movable)
	{
		if (((FlxG.mouse.deltaScreenX != 0 && FlxG.mouse.deltaScreenY != 0) || FlxG.mouse.justPressed))
		{
			buttHitboxes.forEach(function(spr:FlxSprite) {
				if (FlxG.mouse.overlaps(spr))
				{
					if (FlxG.mouse.justPressed)
					{
						if (curSelected != spr.ID)
						{
							curSelected = spr.ID;
							changeOption(0);
							lapID = curSelected;
						}
						else if (curSelected == spr.ID) selectMenu();
					}
				}
			});
		}
		
		if (curSelected == 0)
		{
			if (controls.UI_UP_P) changeOption(-1);
			
			if (controls.UI_DOWN_P) changeOption(1);
		}
		else if (curSelected == 1)
		{
			if (controls.UI_LEFT_P) changeOption(1);
			
			if (controls.UI_RIGHT_P) changeOption(1);
			
			if (controls.UI_UP_P) changeOption(-1);
			
			if (controls.UI_DOWN_P) changeOption(2);
		}
		else if (curSelected == 2)
		{
			if (controls.UI_LEFT_P) changeOption(-1);
			
			if (controls.UI_RIGHT_P) changeOption(-1);
			
			if (controls.UI_UP_P) changeOption(-2);
			
			if (controls.UI_DOWN_P) changeOption(1);
		}
		
		if (FlxG.keys.justPressed.CONTROL)
		{
			persistentUpdate = false;
			openSubState(new GameplayChangersSubstate());
		}
		
		if (controls.ACCEPT) selectMenu();
		
		if (controls.RESET)
		{
			persistentUpdate = false;
			openSubState(new HScriptSubstate("Reset"));
		}
		
		if (controls.BACK || FlxG.mouse.justPressedRight)
		{
			FlxG.sound.music.volume = 0;
			movable = false;
			FlxG.sound.play(backSnd, 0.7);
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
	
	// Click on logo for "ho!"
	if (FlxG.mouse.overlaps(logoHitbox))
	{
		logo.scale.set(FlxMath.lerp(logo.scale.x, 0.25, FlxMath.bound(elapsed * 16, 0, 1)), FlxMath.lerp(logo.scale.x, 0.25, FlxMath.bound(elapsed * 16, 0, 1)));
		if (FlxG.mouse.justPressed && movable)
		{
			logo.scale.set(0.22, 0.22);
			if (!FlxG.save.data.hesHereNow) var clickLogo = FlxG.sound.play(Paths.sound("logoClick/ho" + FlxG.random.int(1, 3)), 0.7);
			else clickLogo = FlxG.sound.play(Paths.sound("logoClick/hoX" + FlxG.random.int(1, 3)), 0.85);
			clickLogo.pitch = FlxG.random.float(0.95, 1.05);
		}
	}
	else logo.scale.set(FlxMath.lerp(logo.scale.x, 0.23, FlxMath.bound(elapsed * 16, 0, 1)), FlxMath.lerp(logo.scale.x, 0.23, FlxMath.bound(elapsed * 16, 0, 1)));
}

/**
 * [onBeatHit()]
 * Called on every beat hit of the song.
 * Makes the logo bump and das it lol.
 */
function onBeatHit()
{
	if (!FlxG.mouse.overlaps(logoHitbox)) logo.scale.set(0.25, 0.25);
}

function changeOption(change, ?noSound:Bool)
{
	if (!movable) return;
	
	if (!noSound) FlxG.sound.play(scrollSnd, 0.8);
	curSelected = FlxMath.wrap(curSelected + change, 0, options.length - 1);
	
	for (i in buttons)
	{
		i.animation.play(i.ID == curSelected ? 'selected' : 'idle', true);
	}
	
	for (i in cursors)
	{
		FlxTween.cancelTweensOf(i.scale);
		if (i.ID == curSelected)
		{
			i.scale.set(0.7, 0.67);
			FlxTween.tween(i.scale, {x: 0.67, y: 0.67}, 0.3, {ease: FlxEase.quartOut});
		}
		i.visible = i.ID == curSelected ? true : false;
	}
}

function switchChar()
{
	randChar = FlxG.random.int(0, charArt.length - 1, [lastChar]);
	
	FlxTween.tween(charText, {alpha: 0}, 0.7, {ease: FlxEase.expoIn});
	FlxTween.tween(art, {alpha: 0, x: art.x + 100}, 0.7, {ease: FlxEase.sineIn});
	
	FlxTimer.wait(0.72, () -> {
		art.loadGraphic(Paths.image(imagePath + 'charArt/' + charArt[randChar][0]));
		art.scale.set(charArt[randChar][1], charArt[randChar][1]);
		art.updateHitbox();
		art.x = charOffsets[randChar][0] - 100;
		art.y = charOffsets[randChar][1];
		
		charText.x = 0;
		
		charText.loadGraphic(Paths.image(imagePath + 'charText/' + charArt[randChar][0]));
		
		FlxTween.tween(art, {alpha: 1, x: charOffsets[randChar][0]}, 0.7, {ease: FlxEase.sineOut});
		FlxTween.tween(charText, {alpha: 0.4}, 0.7, {ease: FlxEase.sineOut});
	});
	
	lastChar = randChar;
}

function selectMenu()
{
	movable = false;
	FlxG.sound.play(confirmSnd, 0.8);
	
	switch (options[curSelected])
	{
		case 'song':
			if (FlxG.save.data.hesHereNow)
			{
				FlxG.sound.music.volume = 0;
				screenCover.alpha = 1;
				dArt.alpha = 1;
				replayTxt.visible = true;
			}
			else FlxG.sound.music.fadeOut(0.6);
	}
	
	for (i in buttons)
	{
		if (i.ID == curSelected)
		{
			i.scale.set(0.64, 0.64);
			FlxTween.tween(i.scale, {x: 0.7, y: 0.7}, 0.7, {ease: FlxEase.elasticOut});
		}
	}
	
	for (i in cursors)
	{
		FlxTween.cancelTweensOf(i.scale);
		if (i.ID == curSelected)
		{
			i.scale.set(0.65, 0.65);
			FlxTween.tween(i.scale, {x: 0.8, y: 0.8}, 0.3, {ease: FlxEase.quartOut});
			FlxTween.tween(i, {alpha: 0}, 0.2, {startDelay: 0.04});
		}
	}
	
	FlxTimer.wait(0.7, () -> {
		switch (options[curSelected])
		{
			case 'song':
				FlxG.mouse.visible = false;
				Difficulty.difficulties = ['normal'];
				if (FlxG.save.data.hesHereNow) PlayState.prepareForSong('expecting you', 1, false);
				else PlayState.prepareForSong('subterfuge (wacky mix)', 1, false);
				PlayState.isStoryMode = true;
				PlayState.deathCounter = 0;
				if (FlxG.save.data.hesHereNow)
				{
					FlxTimer.wait(3, () -> {
						FlxG.switchState(() -> {
							new PlayState();
						});
					});
				}
				else
				{
					FlxG.switchState(() -> {
						new PlayState();
					});
				}
			case 'options':
				OptionsState.onPlayState = false;
				FlxG.switchState(() -> {
					new OptionsState();
				});
			case 'credits':
				FlxG.switchState(() -> {
					new CreditsState();
				});
		}
	});
}
