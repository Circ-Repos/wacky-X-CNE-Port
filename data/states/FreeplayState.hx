import flixel.addons.transition.FlxTransitionableState;

function update(){
    FlxG.camera.alpha = 0;
    FlxTransitionableState.skipNextTransIn = true;
    FlxTransitionableState.skipNextTransOut = true;
    FlxG.switchState(new MainMenuState());
}