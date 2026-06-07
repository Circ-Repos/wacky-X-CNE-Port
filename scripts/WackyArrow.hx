import flixel.FlxSprite;

import funkin.utils.CameraUtil;

var chars = [
	'dahlia',
	'2017x'
];

var assetPath = 'UI/loading/';
var randomChar = FlxG.save.data.randomLoadChar;
var tweenTime = 0.35;

function onLoad()
{
	arrow = new FlxSprite(0, 0).loadGraphic(Paths.image(assetPath + "transitionArrowYellow"));
	arrow.x = status == 0 ? 1285 : -650;
	arrow.scrollFactor.set();
	arrow.camera = CameraUtil.lastCamera;
	add(arrow);
	
	if (FlxG.save.data.hesHereNow)
	{
		chars.remove('2017x');
		chars.remove('dahlia');
		chars.insert(1, 'x');
	}
	
	if (status == 0)
	{
		FlxG.save.data.randomLoadChar = FlxG.random.int(0, (chars.length - 1));
		randomChar = FlxG.save.data.randomLoadChar;
	}
	
	art = new FlxSprite(0, 0).loadGraphic(Paths.image(assetPath + "art/" + chars[randomChar]));
	art.x = status == 0 ? 1280 : -80;
	art.scrollFactor.set();
	art.alpha = 0.5;
	art.camera = CameraUtil.lastCamera;
	art.blend = BlendMode.MULTIPLY;
	add(art);
	
	bars = new FlxSprite(1285, 0).loadGraphic(Paths.image(assetPath + "transitionBars"));
	bars.x = status == 0 ? 1285 : -650;
	bars.scrollFactor.set();
	bars.camera = CameraUtil.lastCamera;
	add(bars);
	
	if (status == 0)
	{
		FlxTween.tween(bars, {x: -650}, tweenTime, {ease: FlxEase.sineOut});
		FlxTween.tween(art, {x: -80}, tweenTime, {ease: FlxEase.sineOut});
		FlxTween.tween(arrow, {x: -650}, tweenTime, {ease: FlxEase.cubeOut});
	}
	else
	{
		FlxTween.tween(bars, {x: -2600}, 0.2, {ease: FlxEase.sineIn, startDelay: 0.08});
		FlxTween.tween(art, {x: -1280}, 0.2, {ease: FlxEase.sineIn, startDelay: 0.08});
		FlxTween.tween(arrow, {x: -2600}, 0.2, {ease: FlxEase.sineIn, startDelay: 0.08});
	}
	if(skipNextTransIn) for(i in [bars, art, arrow]) i.alpha = 0;
	if(skipNextTransOut) for(i in [bars, art, arrow]) i.alpha = 0;

	FlxTimer.wait(0.4, dispatchFinish);
}
