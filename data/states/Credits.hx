import flixel.addons.display.FlxBackdrop;
import flixel.text.FlxTextBorderStyle;
import flixel.text.FlxText;
import flixel.text.FlxTextAlign;
import funkin.backend.utils.DiscordUtil;
import funkin.states.MainMenuState;

var controls = controls;
var curSelected = 0;
var visLinks = [];
var mouseControl:Bool = true;
var movable = false;

var data = {
	icon: "bf",
	name: "Max",
	cred: "Programmer",
	links: ["https://github.com"]
};

var credits:Array<Dynamic> = [
	{
		icon: "max",
		name: "MaxOKE",
		cred: "Director / Art / Music /\nSound Design / UI Design",
		links: [
			'https://twitter.com/MaxOKE_',
			'https://www.youtube.com/@MaxOKE',
			'https://bsky.app/profile/maxoke.bsky.social',
			'https://maxoke.newgrounds.com/'
		]
	},
	{
		icon: "soni",
		name: "SoniverseU",
		cred: "Co-Director / Programming / Art / UI Design",
		links: [
			'https://twitter.com/SoniverseU',
			'https://bsky.app/profile/soniverseu.bsky.social',
			'https://soniverseu.newgrounds.com/'
		]
	},
	{
		icon: "mellodi",
		name: "Mellodi",
		cred: "Voice of \"Dahlia\"",
		links: [
			"https://twitter.com/RealMelodyHope",
			"https://www.youtube.com/@RealMelodyHope"
		]
	},
	{
		icon: "nmv",
		name: "Nightmare Vision",
		cred: "Engine of choice",
		links: [
			"https://github.com/DuskieWhy/NightmareVision"
		]
	},
	{
		icon: "honkish",
		name: "honkish",
		cred: "Creator of \"Subterfuge\"",
		links: [
			"https://twitter.com/H0nkish",
			"https://www.youtube.com/@honkish"
		]
	},
	{
		icon: "raven",
		name: "Raven",
		cred: "Creator of \"2017X\"",
		links: [
			"https://twitter.com/corvencarrion",
			"https://bsky.app/profile/corvencarrion.bsky.social"
		]
	}
]; //

function create()
{
	persistentDraw = true;
	persistentUpdate = true;
	DiscordUtil.call("onMenuLoaded", ["Credits Menu"]);


	add(new FlxSprite().makeGraphic(1280, 720, 0xFF191921));
	
	halftone = new FlxBackdrop(Paths.image('menus/mainMenu/halftones'), FlxAxes.XY);
	halftone.velocity.x = -30;
	halftone.velocity.y = -30;
	add(halftone);
	
	topSpike = new FlxBackdrop(Paths.image('menus/horzSpike'), FlxAxes.X);
	topSpike.velocity.x = 40;
	topSpike.x = 30;
	add(topSpike);
	
	botSpike = new FlxBackdrop(Paths.image('menus/horzSpike'), FlxAxes.X);
	botSpike.velocity.x = 40;
	botSpike.flipY = true;
	botSpike.y = 608;
	add(botSpike);
	
	bar = new FlxSprite(610, 0).loadGraphic(Paths.image('menus/creditsMenu/barthing'));
	add(bar);
	
	credTxt = new FlxText(780, 330, 400, "", 28);
	credTxt.setFormat(Paths.font("calibrib.ttf"), 32, FlxColor.WHITE, FlxTextAlign.CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	credTxt.borderSize = 3;
	add(credTxt);
	
	nameTxt = new FlxText(0, 200, null, "MaxOKE", 50);
	nameTxt.setFormat(Paths.font("Cageroll-Standard.otf"), 50, FlxColor.BLACK, FlxTextAlign.CENTER);
	nameTxt.screenCenter(FlxAxes.X);
	nameTxt.x += 350;
	add(nameTxt);
	
	titleTxt = new FlxText(20, 0, null, "CREDITS", 60);
	titleTxt.setFormat(Paths.font("Cageroll-Standard.otf"), 56, FlxColor.WHITE, FlxTextAlign.LEFT);
	add(titleTxt);
	
	team = new FlxSprite(48, 24).loadGraphic(Paths.image('menus/creditsMenu/team'));
	team.scale.set(0.75, 0.75);
	add(team);
	
	thanks = new FlxSprite(-25, 240).loadGraphic(Paths.image('menus/creditsMenu/thanks'));
	thanks.scale.set(0.75, 0.75);
	add(thanks);
	
	icons = new FlxTypedGroup();
	add(icons);
	
	iconHitboxes = new FlxTypedGroup();
	add(iconHitboxes);
	
	if (FlxG.save.data.hesHereNow)
	{
		credits.insert(6,
			{
				icon: "jdb",
				name: "JoeDoughBoi",
				cred: "Creator of \"2011X\"",
				links: [
					"https://twitter.com/losermakesgames",
					"https://bsky.app/profile/losermakesgames.bsky.social"
				]
			});
		credits.insert(7,
			{
				icon: "expressvo",
				name: "ExpresslyVOs",
				cred: "Outcome Memories 2011X Voice Clips",
				links: [
					"https://twitter.com/expresslyvos",
					"https://www.youtube.com/@expresslyvos"
				]
			});
		credits.insert(8,
			{
				icon: "mayo",
				name: "MaimyMayo",
				cred: "\"RUNAWAY\" Backing Vocals",
				links: [
					"https://twitter.com/MaimyMayo",
					"https://www.youtube.com/@MaimyMayo",
					"https://bsky.app/profile/maimymayo.bsky.social"
				]
			});
	}
	
	lScl = 0.8;
	
	ng = new FlxSprite().loadGraphic(Paths.image('menus/creditsMenu/links/ng'));
	ng.scale.set(lScl, lScl);
	ng.updateHitbox();
	add(ng);
	bsky = new FlxSprite().loadGraphic(Paths.image('menus/creditsMenu/links/bsky'));
	bsky.scale.set(lScl, lScl);
	bsky.updateHitbox();
	add(bsky);
	git = new FlxSprite().loadGraphic(Paths.image('menus/creditsMenu/links/git'));
	git.scale.set(lScl, lScl);
	git.updateHitbox();
	add(git);
	twit = new FlxSprite().loadGraphic(Paths.image('menus/creditsMenu/links/twitter'));
	twit.scale.set(lScl, lScl);
	twit.updateHitbox();
	add(twit);
	yt = new FlxSprite().loadGraphic(Paths.image('menus/creditsMenu/links/yt'));
	yt.scale.set(lScl, lScl);
	yt.updateHitbox();
	add(yt);
	
	for (i in 0...credits.length)
	{
		var button:FlxSprite = new FlxSprite(0, 0).loadGraphic(Paths.image('menus/creditsMenu/icons/' + credits[i].icon));
		button.scale.set(0.9, 0.9);
		button.ID = i;
		
		// to prevent the icons overlapping each other when mousing
		var hitbox = new FlxSprite(button.x, button.y).makeGraphic(155, 148, FlxColor.RED);
		hitbox.visible = false;
		hitbox.ID = i;
		iconHitboxes.add(hitbox);
		
		icons.add(button);
	}
	
	icons.forEach(function(spr:FlxSprite) {
		if (spr.ID == 0) spr.setPosition(125, 110);
		if (spr.ID == 1) spr.setPosition(295, 110);
		if (spr.ID == 2) spr.setPosition(465, 110);
		if (spr.ID == 3) spr.setPosition(90, 330);
		if (spr.ID == 4) spr.setPosition(260, 330);
		if (spr.ID == 5) spr.setPosition(430, 330);
		if (spr.ID == 6) spr.setPosition(67, 490);
		if (spr.ID == 7) spr.setPosition(237, 490);
		if (spr.ID == 8) spr.setPosition(407, 490);
	});
	
	if (!FlxG.save.data.hesHereNow)
	{
		thanks.x -= 30;
		thanks.y += 80;
		team.x -= 30;
		team.y += 80;
		icons.forEach(function(spr:FlxSprite) {
			spr.x -= 30;
			spr.y += 80;
		});
	}
	
	iconHitboxes.forEach(function(hbx:FlxSprite) {
		icons.forEach(function(spr:FlxSprite) {
			if (hbx.ID == spr.ID)
			{
				hbx.x = spr.x + 17;
				hbx.y = spr.y + 9;
			}
		});
	});
	
	updateInfo(0);
}

function update(elapsed)
{
	if (((FlxG.mouse.deltaScreenX != 0 && FlxG.mouse.deltaScreenY != 0) || FlxG.mouse.justPressed))
	{
		iconHitboxes.forEach(function(spr:FlxSprite) {
			if (FlxG.mouse.overlaps(spr))
			{
				if (FlxG.mouse.justPressed)
				{
					curSelected = spr.ID;
					updateInfo(0, true);
				}
			}
		});
	}
	
	if (controls.LEFT_P)
	{
		if (curSelected == 0 || curSelected == 3 || curSelected == 6) updateInfo(2);
		else updateInfo(-1);
	}
	
	if (controls.RIGHT_P)
	{
		if (curSelected == 2 || curSelected == 5 || curSelected == 8) updateInfo(-2);
		else updateInfo(1);
	}
	
	if (controls.UP_P) updateInfo(-3);
	
	if (controls.DOWN_P) updateInfo(3);
	
	if (visLinks.length >= 1)
	{
		for (i in visLinks)
		{
			if (FlxG.mouse.overlaps(i))
			{
				i.scale.set(FlxMath.lerp(i.scale.x, lScl * 1.1, FlxMath.bound(elapsed * 36, 0, 1)), FlxMath.lerp(i.scale.y, lScl * 1.1, FlxMath.bound(elapsed * 36, 0, 1)));
				if (FlxG.mouse.justPressed)
				{
					FlxG.sound.play(Paths.sound('confirmMenu'), 0.8);
					FlxTween.cancelTweensOf(i);
					i.scale.set(lScl * 1.4, lScl * 0.8);
					FlxTween.tween(i.scale, {x: lScl * 1.1, y: lScl * 1.1}, 0.5, {ease: FlxEase.elasticOut});
					new FlxTimer().start(0.3, (_) -> {
						FlxG.openURL(credits[curSelected].links[i.ID]);
					});
				}
				break;
			}
			else i.scale.set(FlxMath.lerp(i.scale.x, lScl, FlxMath.bound(elapsed * 36, 0, 1)), FlxMath.lerp(i.scale.x, lScl, FlxMath.bound(elapsed * 36, 0, 1)));
		}
	}
	
	if (controls.BACK || FlxG.mouse.justPressedRight)
	{
		FlxG.sound.play(Paths.sound('cancelMenu'), 0.7);
		FlxG.switchState(new MainMenuState());
	}
}

var lID = -1;

function updateInfo(huh:Int, ?doTween:Bool)
{
	curSelected = FlxMath.wrap(curSelected + huh, 0, credits.length - 1);
	
	nameTxt.text = credits[curSelected].name;
	credTxt.text = credits[curSelected].cred;
	
	nameTxt.screenCenter(FlxAxes.X);
	nameTxt.x += 346;
	
	FlxG.sound.play(Paths.sound('scrollMenu'), 0.8);
	
	for (i in [ng, bsky, git, yt, twit])
		i.visible = false;
		
	lID = -1;
	visLinks = [];
	
	if (credits[curSelected].links != null)
	{
		for (i in credits[curSelected].links)
		{
			if (StringTools.contains(i, 'github')) visLinks.push(git);
			if (StringTools.contains(i, 'youtube')) visLinks.push(yt);
			if (StringTools.contains(i, 'twitter')) visLinks.push(twit);
			if (StringTools.contains(i, 'newgrounds')) visLinks.push(ng);
			if (StringTools.contains(i, 'bsky')) visLinks.push(bsky);
		}
		for (i in visLinks)
		{
			lID += 1;
			i.x = (980 + (120 * lID)) - ((120 * visLinks.length) / 2);
			i.y = 470;
			i.ID = lID;
			i.visible = true;
		}
	}
	
	icons.forEach(function(spr:FlxSprite) {
		FlxTween.cancelTweensOf(spr.scale);
		if (spr.ID == curSelected)
		{
			spr.scale.set(1.1, 0.85);
			FlxTween.tween(spr.scale, {x: 1, y: 1}, 0.5, {ease: FlxEase.elasticOut});
		}
		if (spr.ID != curSelected) spr.scale.set(0.9, 0.9);
	});
}
