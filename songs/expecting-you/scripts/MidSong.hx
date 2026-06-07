import flixel.addons.transition.FlxTransitionableState;
import modchart.Manager;
import modchart.engine.PlayField;
import flixel.tweens.FlxTweenType;
import modchart.Config;

var camDad:FlxCamera;
var camBf:FlxCamera;

function create()
{
	modManager = new Manager();
    state.add(modManager);
	Config.HOLDS_BEHIND_STRUM = true;
	Config.OPTIMIZE_HOLDS = true;
	dadCam = [500, 850];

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
	// addCharacterToList('dahlia-Split', 0);
	// addCharacterToList('2011x-Split', 1);
	// addCharacterToList('dahliaXend', 0);
	// followingCams.push(camDad);
	// followingCams.push(camBf);
	// followingCams.push(camDiv);
	
	blackScr = new FlxSprite().makeGraphic(1280, 720, FlxColor.BLACK);
	blackScr.camera = camHUD;
	blackScr.visible = false;
	add(blackScr);
	
	expecting = new FlxSprite(0, 0).loadGraphic(Paths.image('backgrounds/subtercity/expecting'));
	expecting.camera = camHUD;
	expecting.visible = false;
	add(expecting);


	remove(dad, true);
	remove(boyfriend, true);
	insert(99, dad);
	insert(99, boyfriend);
	boyfriend.flipX = false;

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
	
	// numericForInterval(1792, 2044, 8, (s) -> {
	// 	modManager.queueFuncOnce(s, (s, s2) -> {
	// 		//triggerEventNote('Add Camera Zoom', '0.03', '0.05');
	// 		camDad.angle += 2;
	// 		camBf.angle += 2;
	// 		camGame.angle += 2;
	// 		camHUD.angle += 1;
	// 		camHUD.x += 15;
	// 		FlxTween.tween(camDad, {angle: 0}, 0.23, {ease: FlxEase.quartOut});
	// 		FlxTween.tween(camBf, {angle: 0}, 0.23, {ease: FlxEase.quartOut});
	// 		FlxTween.tween(camGame, {angle: 0}, 0.23, {ease: FlxEase.quartOut});
	// 		FlxTween.tween(camHUD, {x: 0, angle: 0}, 0.23, {ease: FlxEase.quartOut});
	// 	});
	// });
	
	// numericForInterval(1796, 2048, 8, (s) -> {
	// 	modManager.queueFuncOnce(s, (s, s2) -> {
	// 		//triggerEventNote('Add Camera Zoom', '0.03', '0.05');
	// 		camDad.angle -= 2;
	// 		camBf.angle -= 2;
	// 		camGame.angle -= 2;
	// 		camHUD.angle -= 1;
	// 		camHUD.x -= 15;
	// 		FlxTween.tween(camDad, {angle: 0}, 0.23, {ease: FlxEase.quartOut});
	// 		FlxTween.tween(camBf, {angle: 0}, 0.23, {ease: FlxEase.quartOut});
	// 		FlxTween.tween(camGame, {angle: 0}, 0.23, {ease: FlxEase.quartOut});
	// 		FlxTween.tween(camHUD, {x: 0, angle: 0}, 0.23, {ease: FlxEase.quartOut});
	// 	});
	// });
	if (curStep >= 640 && curStep <= 896 && curStep % 8 == 0) {
		camGame.angle += 2;
		camHUD.angle += 1;
		camHUD.x += 15;
		FlxTween.tween(camGame, {angle: 0}, 0.36, {ease: FlxEase.quartOut});
		FlxTween.tween(camHUD, {x: 0, angle: 0}, 0.36, {ease: FlxEase.quartOut});
	}

	if (curStep >= 644 && curStep <= 900 && curStep % 8 == 4) {
		camGame.angle -= 2;
		camHUD.angle -= 1;
		camHUD.x -= 15;
		FlxTween.tween(camGame, {angle: 0}, 0.36, {ease: FlxEase.quartOut});
		FlxTween.tween(camHUD, {x: 0, angle: 0}, 0.36, {ease: FlxEase.quartOut});
	}

	if (curStep >= 1152 && curStep <= 1404 && curStep % 8 == 0) {
		cityStat('runaway');
	}

	if (curStep >= 1156 && curStep <= 1404 && curStep % 8 == 4) {
		cityStat('static');
	}
	if (curStep >= 1792 && curStep <= 2044 && curStep % 8 == 0) {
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
	if (curStep >= 1796 && curStep <= 2048 && curStep % 8 == 4) {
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

	switch (curStep) {
	case 1:
		opponentCamOffset = playCamOffset = [-20, 20, -20, 20];

	case 248:
		camFollow.setPosition(dadCam[0], dadCam[1]);
		FlxG.camera.snapToTarget();
		FlxG.camera.zoom = 0.9;
		defaultCamZoom = 0.9;
		dad.playAnim('laugh', 'SING');
	case 250:
		FlxG.camera.zoom = 1;
		defaultCamZoom = 1;
		dad.playAnim('laugh', 'SING');
	case 252:
		FlxG.camera.zoom = 1.1;
		defaultCamZoom = 1.1;
		dad.playAnim('laugh', 'SING');
	case 254:
		FlxG.camera.zoom = 1.2;
		defaultCamZoom = 1.2;
		dad.playAnim('laugh', 'SING');

	case 256:
		FlxG.camera.flash(0xFFFF8080, 1.6);
		defaultCamZoom = 0.8;
		brightenCity();
		cityStat('static');
		// triggerEventNote('Brighten City', '', '');
		// triggerEventNote('City Static', 'static', '');
		// triggerEventNote('Change Scroll Speed', '1.1', '0.6');

	case 352:
		//triggerEventNote('Middle Camera', "on", "");
		middleCam('on');
	case 384:
		//triggerEventNote('Middle Camera', "off", "");
		middleCam('off');

	case 636:
		camFollow.setPosition(dadCam[0], dadCam[1]);
		FlxG.camera.snapToTarget();
		FlxG.camera.zoom = 1.1;
		defaultCamZoom = 1.1;
		dad.playAnim('laugh', 'SING');

	case 638:
		FlxG.camera.zoom = 1.2;
		defaultCamZoom = 1.2;
		dad.playAnim('laugh', 'SING');

	case 640:
		defaultCamZoom = 0.8;

	case 780:
		FlxTween.tween(FlxG.camera, {zoom: 1.3}, 0.2, {ease: FlxEase.circOut});
		defaultCamZoom = 1.3;

	case 784:
		defaultCamZoom = 0.8;

	case 812:
		FlxTween.tween(FlxG.camera, {zoom: 1.1}, 0.2, {ease: FlxEase.circOut});
		defaultCamZoom = 1.1;

	case 816:
		defaultCamZoom = 0.8;

	case 860, 862, 864:
		dad.playAnim('laugh', true);

	case 880:
		//triggerEventNote('Middle Camera', "on", "");
		middleCam('on');

	case 896:
		//triggerEventNote('Middle Camera', "off", "");
		middleCam('off');

		cameraSpeed = 1.1;
		defaultCamZoom = 0.9;

	case 1120:
		//triggerEventNote('Middle Camera', "on", "");
		middleCam('on');

	case 1146:
		//triggerEventNote('Middle Camera', "off", "");
		middleCam('off');
		cameraSpeed = 1.95;
		defaultCamZoom = 1;

	case 1152:
		FlxG.camera.flash(0xFF80A8FF, 1.6);
		//triggerEventNote('City Static', 'runaway', '');
		cityStat('runaway');
		FlxTween.tween(FlxG.camera, {zoom: 0.8}, 0.6, {ease: FlxEase.circOut});
		defaultCamZoom = 0.8;

	case 1280:
		defaultCamZoom = 0.95;

	case 1296:
		defaultCamZoom = 0.8;

	case 1312:
		FlxTween.tween(FlxG.camera, {zoom: 0.95}, 3.4, {ease: FlxEase.sineInOut});
		defaultCamZoom = 0.95;

	case 1344:
		//triggerEventNote('Middle Camera', "on", "");
		middleCam('on');

	case 1408:
		//triggerEventNote('Middle Camera', "off", "");
		middleCam('off');	
		cityStat('dark');
		//triggerEventNote('City Static', 'dark', '');
		FlxG.camera.fade(FlxColor.BLACK, 1.6);

	case 1409:
		//triggerEventNote('City Static', 'static', '');

	case 1504:
		//triggerEventNote('Change Scroll Speed', '1.2', '0.6');
		for(i in strumLines.members[0].characters) i.camera = camDad;
		for(i in strumLines.members[1].characters) i.camera = camBf;
	case 1536:
		opponentCamOffset = playCamOffset = [0, 0, 0, 0];
		divide.visible = true;
		FlxG.camera.fade(0xFFFF8080, 0.01, true);
		camHUD.flash(0xFFFF8080, 1.6);
		camFollow.setPosition(680, 800);
		FlxG.camera.snapToTarget();
		//triggerEventNote('Change Character', 'boyfriend', 'dahlia-Split');
		//triggerEventNote('Change Character', 'dad', '2011x-Split');

		// dadGroup.camera = camDad;
		// boyfriendGroup.camera = camBf;

		FlxG.camera.zoom = 1;
		defaultCamZoom = 1;

		dad.x += 400;
		dad.y += 20;

		boyfriend.x -= 920;
		boyfriend.y += 50;

	case 1776:
		//triggerEventNote('Change Scroll Speed', '0.7', '0.3');

	case 1792:
		//triggerEventNote('Change Scroll Speed', '1.2', '0.6');

	case 2040:
		FlxTween.tween(boyfriend, {x: boyfriend.x + 400}, 0.75, {ease: FlxEase.quartIn});
		FlxTween.tween(camBf, {x: 0}, 0.75, {ease: FlxEase.quartIn});
		FlxTween.tween(camDad, {x: -1280}, 0.75, {ease: FlxEase.quartIn});
		FlxTween.tween(FlxG.camera, {zoom: 2}, 0.75, {ease: FlxEase.quartIn});
		FlxTween.tween(camDiv, {x: -640}, 0.75, {ease: FlxEase.quartIn});

	case 2048:
		alpha = 100;

		divide.visible = false;

		FlxTween.cancelTweensOf(boyfriend);
		FlxTween.cancelTweensOf(FlxG.camera);
		for(i in strumLines.members[0]) i.visible = false;
		iconP2.visible = false;

		camHUD.flash(0xFF80A8FF, 2.2);

		boyfriend.camera = camGame;

		//triggerEventNote('Show Room', '', '');
		//triggerEventNote('Change Character', 'boyfriend', 'dahliaXend');
		showRoom();
		for(i in strumLines.members[0].characters) i.playAnim('wakeup', 'lock');
		for(i in strumLines.members[0].characters) i.x = -180;

		dad.x -= 10000;

		FlxG.camera.zoom = 1.8;
		FlxTween.tween(FlxG.camera, {zoom: 1}, 2.8, {ease: FlxEase.sineOut});

		defaultCamZoom = 1;
	case 2080:
		blackScr.visible = true;

}
}
function onSongEnd(e)
{
	e.cancel();

	FlxG.save.data.completedEXESong = true;
	FlxTransitionableState.skipNextTransIn = true;
	FlxTransitionableState.skipNextTransOut = true;
	camHUD.alpha = 0;
	FlxG.switchState(new ModState('VideoCredits'));
}
