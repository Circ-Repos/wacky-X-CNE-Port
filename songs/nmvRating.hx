import funkin.game.scoring.RatingManager;
import funkin.game.scoring.HitWindowData.WindowPreset;

function postCreate(){
    comboGroup.setPosition(560,600);
    camRating = new FlxCamera();
    camRating.bgColor = 0;
    FlxG.cameras.add(camRating,false);

    FlxG.cameras.remove(camHUD,false);
    FlxG.cameras.add(camHUD,false);
}
function create(){
    PlayState.instance.ratingManager = new RatingManager(WindowPreset.CNE_CLASSIC);
    
    PlayState.instance.ratingManager.addRating({
        name: "epic",
        window: 37.8,   
        accuracy: 1.0,
        score: 350,
        splash: true
    });
}
function postUpdate() {
    for(thingy in comboGroup.group.members){
        thingy.camera = camRating;
    }
        
    camRating.angle = camHUD.angle;
    camRating.zoom = camHUD.zoom;
}

function update(){
    comboGroup.scale.set(CoolUtil.fpsLerp(comboGroup.scale.x,0.6,0.2),CoolUtil.fpsLerp(comboGroup.scale.y,0.6,0.2));

    for(thingy in comboGroup.group.members){
        thingy.velocity.x = 0;
        thingy.velocity.y = 0;
        thingy.acceleration.y = 0;
    }

}

function onPlayerHit(e){
    e.numAntialiasing = false;
    e.ratingAntialiasing = false;
    if(e.note.isSustainNote) return;
    comboGroup.scale.set(0.75,0.75);
    for(thingy in comboGroup.group.members) thingy.visible = false;
}
