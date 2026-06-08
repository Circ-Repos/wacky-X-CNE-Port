import flixel.addons.transition.FlxTransitionableState;
import modchart.Manager;
import modchart.engine.PlayField;
import flixel.tweens.FlxTweenType;
import modchart.Config;
import funkin.savedata.FunkinSave;
//import extensions.flixel.FlxCameraEx;

public var camDad:FlxCamera;
public var camBf:FlxCamera;

function create()
{
	modManager = new Manager();
    state.add(modManager);
	Config.HOLDS_BEHIND_STRUM = true;
	Config.OPTIMIZE_HOLDS = true;
	PlayState.SONG.meta.displayName = 'Subterfuge (Wacky Mix)';
	dadCam = [500, 850];

	// cubeofdebug = new FunkinSprite(dadCam[0],dadCam[1]);
	// cubeofdebug.makeGraphic(50,50,FlxColor.RED);
	// add(cubeofdebug);

	camDad = new FlxCamera(0, 0, 1280, 720);
	camDad.bgColor = 0x0;
	camDad.x = -640;
	camBf = new FlxCamera(0, 0, 1280, 720);
	camBf.bgColor = 0x0;
	camBf.x = 640;
	camDiv = new FlxCamera(0, 0, 1280, 720);
	camDiv.bgColor = 0x0;
	FlxG.cameras.insert(camDad, 1, false);
	FlxG.cameras.insert(camBf, 1, false);
	FlxG.cameras.insert(camDiv, 3, false);
	
	divide = new FlxSprite(0, 0).setFrames(Paths.getSparrowAtlas('backgrounds/divider'));
	divide.animation.addByPrefix('idle', 'divide', 12, true);
	divide.animation.play('idle');
	divide.antialiasing = false;
	divide.screenCenter(FlxAxes.X);
	divide.scale.set(1, 1.2);
	divide.camera = camDiv;
	divide.scrollFactor.set();
	divide.visible = false;
	add(divide);

}

function numericForInterval(start, end, interval, func)
{
	var index = start;
	while (index < end)
	{
		func(index);
		index += interval;
	}
}


function postCreate()
{ 
	// addCharacterToList('dahlia', 0);
	// addCharacterToList('2011x', 1);
	// addCharacterToList('dahlia-Split', 0);
	// addCharacterToList('2011x-Split', 1);
	// addCharacterToList('dahliaXend', 0);
	// followingCams.push(camDad);
	// followingCams.push(camBf);
	// followingCams.push(camDiv);
	
	blackScr = new FlxSprite(-50,50).makeGraphic(1920, 1080, FlxColor.BLACK);
	blackScr.visible = false;
	blackScr.scrollFactor.set();
	add(blackScr);
	
	expecting = new FlxSprite(0, 0).loadGraphic(Paths.image('backgrounds/subtercity/expecting'));
	expecting.camera = camDiv;
	expecting.visible = false;
	add(expecting);
	
	// modManager.queueFuncOnce(0, (s, s2) -> {
	// 	boyfriend.camDisplacement = 0;
	// 	triggerEventNote('Change Scroll Speed', '0.66', '0.1');
	// 	if (ClientPrefs.timeBarType != 'Disabled')
	// 	{
	// 		playHUD.timeBar.visible = false;
	// 		playHUD.timeTxt.visible = false;
	// 	}
	// 	cameraSpeed = 0.8;
	// });
	// remove(cubeofdebug);
	// insert(999,cubeofdebug);
}
function onSongEnd(e)
{
	FunkinSave.setSongHighscore('expecting you', 'normal',null, PlayState.instance.songScore);
	if(!FlxG.save.data.completedEXESong){
		FlxG.switchState(new ModState('VideoCredits'));
		FlxG.save.data.completedEXESong = true;
		FlxTransitionableState.skipNextTransIn = true;
		FlxTransitionableState.skipNextTransOut = true;
	}
}

function middleCam(value1:String){
	switch (value1.toLowerCase())
	{
		case 'on': middle_cam = true;
		case 'off': middle_cam = false;
		default: middle_cam = !middle_cam;
	}
	
	if (middle_cam)
	{
		camLock = true;
		camFollow.setPosition(680, 800);
		defaultCamZoom = 0.72;
	}
	else
	{
		defaultCamZoom = 0.8;
	}
}

function stepHit(curStep){

	if (curStep >= 976 && curStep <= 1232 && curStep % 8 == 0) {
		camGame.angle += 2;
		camHUD.angle += 1;
		camHUD.x += 15;
		FlxTween.tween(camGame, {angle: 0}, 0.36, {ease: FlxEase.quartOut});
		FlxTween.tween(camHUD, {x: 0, angle: 0}, 0.36, {ease: FlxEase.quartOut});
	}

	if (curStep >= 980 && curStep <= 1236 && curStep % 8 == 4) {
		camGame.angle -= 2;
		camHUD.angle -= 1;
		camHUD.x -= 15;
		FlxTween.tween(camGame, {angle: 0}, 0.36, {ease: FlxEase.quartOut});
		FlxTween.tween(camHUD, {x: 0, angle: 0}, 0.36, {ease: FlxEase.quartOut});
	}

	if (curStep >= 1488 && curStep <= 1740 && curStep % 8 == 0) {
		cityStat('runaway');
	}

	if (curStep >= 1492 && curStep <= 1740 && curStep % 8 == 4) {
		cityStat('static');
	}

	if (curStep >= 2128 && curStep <= 2380 && curStep % 8 == 0) {
		camHUD.zoom += 0.03;
		camGame.zoom += 0.05;
		camDad.angle += 2;
		camBf.angle += 2;
		camGame.angle += 2;
		camHUD.angle += 1;
		camHUD.x += 15;

		FlxTween.tween(camDad, {angle: 0}, 0.23, {ease: FlxEase.quartOut});
		FlxTween.tween(camBf, {angle: 0}, 0.23, {ease: FlxEase.quartOut});
		FlxTween.tween(camGame, {angle: 0}, 0.23, {ease: FlxEase.quartOut});
		FlxTween.tween(camHUD, {x: 0, angle: 0}, 0.23, {ease: FlxEase.quartOut});
	}

	if (curStep >= 2132 && curStep <= 2384 && curStep % 8 == 4) {
		camHUD.zoom += 0.03;
		camGame.zoom += 0.05;
		camDad.angle -= 2;
		camBf.angle -= 2;
		camGame.angle -= 2;
		camHUD.angle -= 1;
		camHUD.x -= 15;

		FlxTween.tween(camDad, {angle: 0}, 0.23, {ease: FlxEase.quartOut});
		FlxTween.tween(camBf, {angle: 0}, 0.23, {ease: FlxEase.quartOut});
		FlxTween.tween(camGame, {angle: 0}, 0.23, {ease: FlxEase.quartOut});
		FlxTween.tween(camHUD, {x: 0, angle: 0}, 0.23, {ease: FlxEase.quartOut});
	}


	switch (curStep)
	{
		case 16:
			FlxTween.tween(FlxG.camera, {zoom: 0.86}, 1.6, {ease: FlxEase.circOut});
			defaultCamZoom = 0.86;

		case 144:
			FlxTween.cancelTweensOf(FlxG.camera);
			FlxTween.tween(FlxG.camera, {zoom: 0.8}, 2.8, {ease: FlxEase.circOut});
			defaultCamZoom = 0.8;

		case 256:
			cameraSpeed = 0.3;

		case 272:
			//triggerEventNote('Change Scroll Speed', '0.33', '0.5');
			FlxTween.tween(camHUD, {alpha: 0}, 1.2, {startDelay: 0.8});
			PlayState.instance.canPause = false;
			FlxG.save.data.hesHereNow = true;

			PlayState.instance.camZooming = false;
			FlxTween.tween(FlxG.camera, {zoom: 1.9}, 1.6, {ease: FlxEase.circIn});

		case 280:
			PlayState.instance.camZooming = false;
			FlxTween.tween(FlxG.camera, {zoom: 1.9}, 1.6, {ease: FlxEase.circIn});

		case 291:
			blackScr.visible = true;
			expecting.visible = true;

		case 308:
			FlxTween.tween(expecting, {alpha: 0}, 1.6);
		case 318:
			//cameraSpeed = 1.95;
			PlayState.instance.songScore = 0;
			PlayState.instance.accuracy = 0;
			PlayState.instance.accuracyPressedNotes = 0;
			PlayState.instance.totalAccuracyAmount = 0;
			PlayState.SONG.meta.displayName = 'eXpeCtINg YoU';
			//PlayState.instance.hits = [];
			//PlayState.curRating = '[N/A]';

			//PlayState.instance.songHits = 0;
			PlayState.instance.misses = 0;
			// PlayState.instance.totalNotesHit = 0;
			// PlayState.instance.totalPlayed = 0;
			// PlayState.instance.combo = 0;
			//playHUD.onUpdateScore(0, 0, 0);
			health = 1;

			//PlayState.SONG.song = "eXpeCtINg YoU";
			//triggerEventNote('Change Character', 'boyfriend', 'dahlia');
			//triggerEventNote('Change Character', 'dad', '2011x');
			//triggerEventNote('Show City', '', '');
			hideOrShow(true);
		case 336:
			opponentCamOffset = playCamOffset = [-20, 20, -20, 20];
			
			PlayState.instance.canPause = true;

			FlxG.camera.zoom = 0.8;
			defaultCamZoom = 0.8;

			//triggerEventNote('Change Scroll Speed', '1', '0.1');

			//PlayState.instance.botplayTxt.visible = PlayState.instance.cpuControlled;
			camHUD.alpha = 1;
			//camHUD.ratingGraphic.alpha = 0;

			blackScr.visible = false;
			expecting.visible = false;

			// if (ClientPrefs.timeBarType != 'Disabled')
			// {
			// 	playHUD.timeBar.visible = true;
			// 	playHUD.timeTxt.visible = true;
			// 	playHUD.timeBar.setColors(dad.healthColour, FlxColor.BLACK);
			// }

		case 584:
			camFollow.setPosition(dadCam[0], dadCam[1]);
			FlxG.camera.snapToTarget();

			FlxG.camera.zoom = 0.9;
			defaultCamZoom = 0.9;
			dad.playAnim('laugh', 'SING');

		case 586:
			FlxG.camera.zoom = 1;
			defaultCamZoom = 1;
			dad.playAnim('laugh', 'SING');

		case 588:
			FlxG.camera.zoom = 1.1;
			defaultCamZoom = 1.1;
			dad.playAnim('laugh', 'SING');

		case 590:
			FlxG.camera.zoom = 1.2;
			defaultCamZoom = 1.2;
			dad.playAnim('laugh', 'SING');

		case 592:
			FlxG.camera.flash(0xFFFF8080, 1.6);
			defaultCamZoom = 0.8;
			brightenCity();
			cityStat('static');
			// triggerEventNote('Brighten City', '', '');
			// triggerEventNote('City Static', 'static', '');
			// triggerEventNote('Change Scroll Speed', '1.1', '0.6');

		case 688:
			//triggerEventNote('Middle Camera', "on", "");
		case 720:
			//triggerEventNote('Middle Camera', "off", "");
		case 972:
			camFollow.setPosition(dadCam[0], dadCam[1]);
			FlxG.camera.snapToTarget();
			FlxG.camera.zoom = 1.1;
			defaultCamZoom = 1.1;
			dad.playAnim('laugh', true);

		case 974:
			FlxG.camera.zoom = 1.2;
			defaultCamZoom = 1.2;
			dad.playAnim('laugh', true);

		case 976:
			defaultCamZoom = 0.8;

		case 1116:
			FlxTween.tween(FlxG.camera, {zoom: 1.3}, 0.2, {ease: FlxEase.circOut});
			defaultCamZoom = 1.3;

		case 1120:
			defaultCamZoom = 0.8;

		case 1148:
			FlxTween.tween(FlxG.camera, {zoom: 1.1}, 0.2, {ease: FlxEase.circOut});
			defaultCamZoom = 1.1;

		case 1152:
			defaultCamZoom = 0.8;

		case 1196 | 1198 | 1200:
			dad.playAnim('laugh', true);

		case 1216:
			//triggerEventNote('Middle Camera', "on", "");
		case 1232:
			//triggerEventNote('Middle Camera', "off", "");
			//cameraSpeed = 1.1;
			defaultCamZoom = 0.9;

		case 1456:
			//triggerEventNote('Middle Camera', "on", "");
		case 1482:
			//triggerEventNote('Middle Camera', "off", "");
			//cameraSpeed = 1.95;
			defaultCamZoom = 1;

		case 1488:
			FlxG.camera.flash(0xFF80A8FF, 1.6);
			//triggerEventNote('City Static', 'runaway', '');
			cityStat('runaway');
			FlxTween.tween(FlxG.camera, {zoom: 0.8}, 0.6, {ease: FlxEase.circOut});
			defaultCamZoom = 0.8;

		case 1616:
			defaultCamZoom = 0.95;

		case 1632:
			defaultCamZoom = 0.8;

		case 1648:
			FlxTween.tween(FlxG.camera, {zoom: 0.95}, 3.4, {ease: FlxEase.sineInOut});
			defaultCamZoom = 0.95;

		case 1680:
			//triggerEventNote('Middle Camera', "on", "");
		case 1744:
			//triggerEventNote('Middle Camera', "off", "");
			//triggerEventNote('City Static', 'dark', '');
			middleCam('off');	
			cityStat('dark');
			FlxG.camera.fade(FlxColor.BLACK, 1.6);

		case 1745:
			//triggerEventNote('City Static', 'static', '');
			cityStat('static');
		case 1840:
			//triggerEventNote('Change Scroll Speed', '1.2', '0.6');
			for(i in strumLines.members[0].characters) i.camera = camDad;
			for(i in strumLines.members[1].characters) i.camera = camBf;
		case 1872:
			playCamOffset = [0, 0, 0, 0];
			opponentCamOffset = [0, 0, 0, 0];
			divide.visible = true;
			FlxG.camera.fade(0xFFFF8080, 0.01, true);
			camHUD.flash(0xFFFF8080, 1.6);
			// snapCamToPos(680, 800, true);

			// triggerEventNote('Change Character', 'boyfriend', 'dahlia-Split');
			// triggerEventNote('Change Character', 'dad', '2011x-Split');

			FlxG.camera.zoom = 1;
			defaultCamZoom = 1;

			for(i in strumLines.members[0].characters) i.x += 400;
			for(i in strumLines.members[0].characters) i.y += 20;
			for(i in strumLines.members[1].characters) i.x -= 920;
			for(i in strumLines.members[1].characters) i.y = 450;

			for(i in strumLines.members[1].characters) i.y += 50;

		case 2112:
			//triggerEventNote('Change Scroll Speed', '0.7', '0.3');

		case 2128:
			//triggerEventNote('Change Scroll Speed', '1.2', '0.6');

		case 2376:
			FlxTween.tween(boyfriend, {x: boyfriend.x + 400}, 0.75, {ease: FlxEase.quartIn});
			FlxTween.tween(camBf, {x: 0}, 0.75, {ease: FlxEase.quartIn});
			FlxTween.tween(camDad, {x: -1280}, 0.75, {ease: FlxEase.quartIn});
			FlxTween.tween(FlxG.camera, {zoom: 2}, 0.75, {ease: FlxEase.quartIn});
			FlxTween.tween(camDiv, {x: -640}, 0.75, {ease: FlxEase.quartIn});

		case 2384:
			divide.visible = false;

			FlxTween.cancelTweensOf(boyfriend);
			FlxTween.cancelTweensOf(FlxG.camera);

			iconP2.visible = false;

			camHUD.flash(0xFF80A8FF, 2.2);

			boyfriend.camera = camGame;
			showRoom();
			// triggerEventNote('Show Room', '', '');
			// triggerEventNote('Change Character', 'boyfriend', 'dahliaXend');

			for(i in strumLines.members[1].characters) i.playAnim('wakeup', 'LOCK');
			for(i in strumLines.members[1].characters) i.x = 180;
			for(i in strumLines.members[0].characters) i.x -= 10000;

			FlxG.camera.zoom = 1.8;
			FlxTween.tween(FlxG.camera, {zoom: 1}, 2.8, {ease: FlxEase.sineOut});
			defaultCamZoom = 1;
			for(i in strumLines.members[0]) i.visible = false;

		case 2416:
			remove(blackScr, true);
			insert(999, blackScr);
			blackScr.visible = true;
			blackScr.screenCenter();
	}
}