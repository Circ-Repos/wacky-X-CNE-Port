import funkin.game.scoring.RatingManager;
import funkin.game.scoring.HitWindowData.WindowPreset;

function postCreate(){
    comboGroup.setPosition(560,600);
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
var ii:Int = 0;

function postUpdate() {
    for(thingy in comboGroup.group.members){
        thingy.camera = camHUD;
    }

    ii = 1;

    comboGroup.scale.set(CoolUtil.fpsLerp(comboGroup.scale.x, 0.6, 0.2), CoolUtil.fpsLerp(comboGroup.scale.y, 0.6, 0.2));

    var start = Math.max(0, comboGroup.group.members.length - 4);
    for(comboNum in 0...10) for(sex in comboGroup.group.members) if(sex.graphic.key == Paths.image('game/score/num${comboNum}')) sex.alpha = 0;
    for (idx in start...comboGroup.group.members.length) {
        var thingy = comboGroup.group.members[idx];
        if (thingy == null || thingy.graphic == null || thingy.graphic.key == null)
            continue;

        thingy.velocity.set();
        thingy.acceleration.set();

        for (i in 0...10) {
            if (thingy.graphic.key == Paths.image('game/score/num${i}')) {
                thingy.x = (FlxG.width / 2 - 100) + ii * 50;
                thingy.alpha = 1;
                thingy.y = 100;
                ii++;
                break;
            }
        }
    }
}
function onPlayerHit(e){
    e.numAntialiasing = false;
    e.ratingAntialiasing = false;
    if(e.note.isSustainNote) return;
    comboGroup.scale.set(0.75,0.75);
    for(thingy in comboGroup.group.members) thingy.visible = false;

}