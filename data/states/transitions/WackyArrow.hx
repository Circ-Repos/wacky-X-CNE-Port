import flixel.FlxSprite;
import openfl.display.BlendMode;

var chars = [
	'dahlia',
	'2017x'
];

var assetPath = 'loading/';
var randomChar = FlxG.save.data.randomLoadChar;
var loading:Bool = FlxG.save.data.loading;

var tweenTime = 0.35;
var status:Int = 0;

function create(e)
{	
	transitionCamera.flipY = false;
	blackSpr?.visible = false;
	transitionSprite?.visible = false;
	blackSpr?.destroy();
	transitionSprite?.destroy();
	transitionTween?.cancel();
	transitionCamera.scroll.y = 0;

	if(newState != null) {
		status = 0;
	} else {
		status = 1;
	}

	arrow = new FlxSprite(0, 0).loadGraphic(Paths.image(assetPath + "transitionArrowYellow"));
	arrow.x = status == 0 ? 1285 : -650;
	arrow.scrollFactor.set();
	arrow.camera = transitionCamera;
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
	art.camera = transitionCamera;
	art.blend = BlendMode.MULTIPLY;
	add(art);
	
	bars = new FlxSprite(1285, 0).loadGraphic(Paths.image(assetPath + "transitionBars"));
	bars.x = status == 0 ? 1285 : -650;
	bars.scrollFactor.set();
	bars.camera = transitionCamera;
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
	new FlxTimer().start(tweenTime, function(_) {
		finish();
	});
	e.cancel();
}
function onFinish(e) {
    if (!e.cancelled) {
        e.cancel();

        if (newState != null)
            FlxG.switchState(newState);
        else close();

        transitionScript.call('onPostFinish');
    }
}