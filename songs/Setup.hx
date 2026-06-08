function postCreate()
{
	countdownSpr = new FlxSprite(0, 0).loadGraphic(Paths.image("game/3"));
	countdownSpr.screenCenter();
	countdownSpr.scale.set(3, 3);
	countdownSpr.antialiasing = false;
	countdownSpr.camera = camHUD;
	countdownSpr.visible = false;
	add(countdownSpr);
	
	//ratingPrefix = "game/ratings/";
	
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
	Paths.getSparrowAtlas('menus/pauseMenu/pauseButtons');
	
	Paths.music("breakfast");
	
	Paths.sound('wacky_pause');
	
	FlxG.camera.snapToTarget();
}


function onGameOver()
{
	//PlayState.deathCounter++;
	FlxG.sound.play(Paths.sound('THEEVILNOISE'), 0.7);
	FlxG.camera.followLerp = 0;
	
	//if (audio.inst != null) audio.pause();
}

function onPlayerMiss(e)
{
	e.cancelAnim();
	e.preventAnim();
	e.cancelStunned();
	if (boyfriend.curCharacter == 'dahlia')
	{
		randomHurtAnim();
		FlxG.sound.play(Paths.soundRandom('missnote', 1, 3), 0.4);
	}
}

function randomHurtAnim()
{
	var r:Int = FlxG.random.int(1, 2);
	boyfriend.playAnim('idle', 'DANCE');

	// sigh
	if (r == 1)
	{
		boyfriend.playAnim('hurt1', 'MISS');
		spawnHurt(0);
	}
	else
	{
		boyfriend.playAnim('hurt2', 'MISS');
		spawnHurt(1);
	}
}

function onCountdown(e)
{
	e.scale = 0;
	switch(e.swagCounter){
		case 0:
			countdownSpr.visible = true;
		case 1:
			countdownSpr.loadGraphic(Paths.image("game/2"));
		case 2:
			countdownSpr.loadGraphic(Paths.image("game/1"));
		case 3:
			countdownSpr.loadGraphic(Paths.image("game/go"));
		case 4:
			FlxTween.tween(countdownSpr, {alpha: 0}, 0.25);
	}
	
	if (e.swagCounter < 4)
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
