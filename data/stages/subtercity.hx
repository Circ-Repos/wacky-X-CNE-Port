import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.addons.display.FlxBackdrop;
import flixel.addons.transition.FlxTransitionableState;
import openfl.display.BlendMode;
var imagePath = 'backgrounds/subtercity/';
var fakeCity:FlxTypedGroup;
var realCity:FlxTypedGroup;
var songName = PlayState.SONG.meta.displayName;
function create()
{
	fakeCity = new FlxTypedGroup();
	add(fakeCity);
	fakeCity.visible = false;
	
	fBg = new FlxSprite(-500, -500).makeGraphic(2000, 2000, FlxColor.WHITE);
	fBg.scrollFactor.set(0, 0);
	fakeCity.add(fBg);
	
	fLayer4 = new FlxSprite(140, 250).loadGraphic(Paths.image(imagePath + 'subtercity4'));
	fLayer4.scale.set(3, 3);
	fLayer4.antialiasing = false;
	fLayer4.updateHitbox();
	fLayer4.scrollFactor.set(0.86, 0.9);
	fakeCity.add(fLayer4);
	
	fLayer3 = new FlxSprite(-200, -80).loadGraphic(Paths.image(imagePath + 'subtercity3'));
	fLayer3.scale.set(3, 3);
	fLayer3.antialiasing = false;
	fLayer3.updateHitbox();
	fLayer3.scrollFactor.set(0.9, 0.94);
	fakeCity.add(fLayer3);
	
	fLayer2 = new FlxSprite(500, -20).loadGraphic(Paths.image(imagePath + 'subtercity2'));
	fLayer2.scale.set(3, 3);
	fLayer2.antialiasing = false;
	fLayer2.updateHitbox();
	fLayer2.scrollFactor.set(0.96, 0.96);
	fakeCity.add(fLayer2);
	
	fog2 = new FlxBackdrop(Paths.image(imagePath + 'fog'), FlxAxes.X, 0);
	fog2.flipX = true;
	fog2.y = 600;
	fog2.alpha = 0.05;
	fog2.blend = BlendMode.ADD;
	fog2.scale.set(2, 2);
	fog2.updateHitbox();
	fog2.antialiasing = false;
	fog2.velocity.x = -10;
	fog2.scrollFactor.set(0.97, 0.97);
	fakeCity.add(fog2);
	
	fLayer1 = new FlxSprite(-650, -70).loadGraphic(Paths.image(imagePath + 'subtercity1'));
	fLayer1.scale.set(3, 3);
	fLayer1.antialiasing = false;
	fLayer1.updateHitbox();
	fakeCity.add(fLayer1);
	
	fBg2 = new FlxSprite(-500, -500).makeGraphic(2000, 2000, FlxColor.BLACK);
	fBg2.scrollFactor.set(0, 0);
	fBg2.alpha = 0;
	fakeCity.add(fBg2);
	
	fog = new FlxBackdrop(Paths.image(imagePath + 'fog'), FlxAxes.X, 0);
	//fog.zIndex = 999;
	fog.blend = BlendMode.ADD;
	fog.x -= 240;
	fog.y = 800;
	fog.alpha = 0.1;
	fog.scale.set(3, 3);
	fog.updateHitbox();
	fog.antialiasing = false;
	fog.velocity.x = -20;
	fog.visible = false;
	add(fog);
	
	realCity = new FlxTypedGroup();
	add(realCity);
	
	bg = new FlxSprite(-500, -500).makeGraphic(2000, 2000, 0xFF240000);
	bg.scrollFactor.set(0, 0);
	realCity.add(bg);
	
	cloud5 = new FlxBackdrop(Paths.image(imagePath + 'cloud5'), 0x01, 0);
	cloud5.y = 140;
	cloud5.scale.set(3, 3);
	cloud5.updateHitbox();
	cloud5.antialiasing = false;
	cloud5.velocity.x = -20;
	cloud5.scrollFactor.set(0.08, 0.08);
	realCity.add(cloud5);
	
	cloud4 = new FlxBackdrop(Paths.image(imagePath + 'cloud4'), 0x01, 0);
	cloud4.y = 100;
	cloud4.scale.set(3, 3);
	cloud4.updateHitbox();
	cloud4.antialiasing = false;
	cloud4.velocity.x = -35;
	cloud4.scrollFactor.set(0.10, 0.10);
	realCity.add(cloud4);
	
	layer5 = new FlxSprite(440, 50).loadGraphic(Paths.image(imagePath + 'CityLayer5'));
	layer5.scale.set(3, 3);
	layer5.antialiasing = false;
	layer5.updateHitbox();
	layer5.scrollFactor.set(0.6, 0.2);
	realCity.add(layer5);
	
	cloud3 = new FlxBackdrop(Paths.image(imagePath + 'cloud3'), 0x01, 0);
	cloud3.y = 60;
	cloud3.scale.set(3, 3);
	cloud3.updateHitbox();
	cloud3.antialiasing = false;
	cloud3.velocity.x = -50;
	cloud3.scrollFactor.set(0.12, 0.12);
	realCity.add(cloud3);
	
	cloud2 = new FlxBackdrop(Paths.image(imagePath + 'cloud2'), 0x01, 0);
	cloud2.y = -20;
	cloud2.scale.set(3, 3);
	cloud2.updateHitbox();
	cloud2.antialiasing = false;
	cloud2.velocity.x = -65;
	cloud2.scrollFactor.set(0.14, 0.14);
	realCity.add(cloud2);
	
	cloud1 = new FlxBackdrop(Paths.image(imagePath + 'cloud1'), 0x01, 0);
	cloud1.y = -80;
	cloud1.scale.set(3, 3);
	cloud1.updateHitbox();
	cloud1.antialiasing = false;
	cloud1.velocity.x = -80;
	cloud1.scrollFactor.set(0.16, 0.16);
	realCity.add(cloud1);
	
	layer4 = new FlxSprite(140, 250).loadGraphic(Paths.image(imagePath + 'CityLayer4'));
	layer4.scale.set(3, 3);
	layer4.antialiasing = false;
	layer4.updateHitbox();
	layer4.scrollFactor.set(0.86, 0.9);
	realCity.add(layer4);
	
	static3 = new FlxSprite(64, 82).setFrames(Paths.getSparrowAtlas('backgrounds/subtercity/CityStatic'));
	static3.animation.addByPrefix('idle', 'layer 3 static', 24, true);
	static3.animation.addByPrefix('runaway', 'layer 3 runaway', 24, true);
	static3.animation.play('idle');
	static3.scale.set(3, 3);
	static3.updateHitbox();
	static3.antialiasing = false;
	static3.scrollFactor.set(0.9, 0.94);
	realCity.add(static3);
	
	layer3 = new FlxSprite(-200, -80).loadGraphic(Paths.image(imagePath + 'CityLayer3'));
	layer3.scale.set(3, 3);
	layer3.antialiasing = false;
	layer3.updateHitbox();
	layer3.scrollFactor.set(0.9, 0.94);
	realCity.add(layer3);
	
	static2 = new FlxSprite(534, 334).setFrames(Paths.getSparrowAtlas('backgrounds/subtercity/CityStatic'));
	static2.animation.addByPrefix('idle', 'layer 2 static', 24, true);
	static2.animation.addByPrefix('runaway', 'layer 2 runaway', 24, true);
	static2.animation.play('idle');
	static2.scale.set(3, 3);
	static2.updateHitbox();
	static2.antialiasing = false;
	static2.scrollFactor.set(0.96, 0.96);
	realCity.add(static2);
	
	layer2 = new FlxSprite(500, -20).loadGraphic(Paths.image(imagePath + 'CityLayer2'));
	layer2.scale.set(3, 3);
	layer2.antialiasing = false;
	layer2.updateHitbox();
	layer2.scrollFactor.set(0.96, 0.96);
	realCity.add(layer2);
	
	static1 = new FlxSprite(-714, -187).setFrames(Paths.getSparrowAtlas('backgrounds/subtercity/CityStatic'));
	static1.animation.addByPrefix('idle', 'layer 1 static', 24, true);
	static1.animation.addByPrefix('runaway', 'layer 1 runaway', 24, true);
	static1.animation.play('idle');
	static1.scale.set(3, 3);
	static1.updateHitbox();
	static1.antialiasing = false;
	realCity.add(static1);
	
	layer1 = new FlxSprite(-650, -70).loadGraphic(Paths.image(imagePath + 'CityLayer1'));
	layer1.scale.set(3, 3);
	layer1.antialiasing = false;
	layer1.updateHitbox();
	realCity.add(layer1);
	
	room = new FlxSprite(-90, 0).loadGraphic(Paths.image('backgrounds/room'));
	room.scrollFactor.set();
	room.scale.set(1, 1);
	room.visible = false;
	add(room);
	
	layer1.color = 0xFFB68686;
	layer2.color = 0xFFB68686;
	layer3.color = 0xFFB68686;
	layer4.color = 0xFFB68686;
	layer5.color = 0xFFB68686;
	
	static1.color = FlxColor.BLACK;
	static2.color = FlxColor.BLACK;
	static3.color = FlxColor.BLACK;
	if (songName == 'Subterfuge (Wacky Mix)')
	{
		hideOrShow(false);
		fog.visible = true;
	}
}

function postCreate()
{
	//dadGroup.zIndex = 8;	
	remove(dad, true);
	remove(boyfriend, true);
	insert(99, dad);
	insert(99, boyfriend);
	boyfriend.flipX = false;
	
	//boyfriendGroup.zIndex = 8;

}

public function hideOrShow(well:Bool)
{
	realCity.visible = well;
	fakeCity.visible = !well;
	fog.visible = !well;
}
public function brightenCity(){
	layer1.color = FlxColor.WHITE;
	layer2.color = FlxColor.WHITE;
	layer3.color = FlxColor.WHITE;
	layer4.color = FlxColor.WHITE;
	layer5.color = FlxColor.WHITE;
}
public function cityStat(value1:String){
	switch (value1.toLowerCase())
	{
		case 'static':
			static1.color = FlxColor.WHITE;
			static2.color = FlxColor.WHITE;
			static3.color = FlxColor.WHITE;
			static1.animation.play('idle');
			static2.animation.play('idle');
			static3.animation.play('idle');
		case 'runaway':
			static1.animation.play('runaway');
			static2.animation.play('runaway');
			static3.animation.play('runaway');
		case 'dark':
			static1.color = FlxColor.BLACK;
			static2.color = FlxColor.BLACK;
			static3.color = FlxColor.BLACK;
		case 'slight dark':
			static1.color = 0xFF8D8D8D;
			static2.color = 0xFF8D8D8D;
			static3.color = 0xFF8D8D8D;
		case 'bright':
			static1.color = FlxColor.WHITE;
			static2.color = FlxColor.WHITE;
			static3.color = FlxColor.WHITE;
	}
}
function stepHit(curStep){
	if(songName == 'Subterfuge (Wacky Mix)')
	{
		switch(curStep){
			case 280:
				var tT = 2;
				FlxTween.tween(fBg2, {alpha: 1}, tT);
				FlxTween.tween(fog, {alpha: 0}, tT);
		}
	}
}
public function showRoom() room.visible = true;
public function hideall() fakeCity.visible = realCity.visible = false;
			