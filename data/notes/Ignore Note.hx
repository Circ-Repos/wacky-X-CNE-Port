// function setupNote(note)
// {
// 	note.ignoreNote = true;
// 	note.blockHit = true;
// }

function onNoteHit(e){
	if(e.note.noteType == "Ignore Note"){
        e.cancelDeletion();
        e.preventLastSustainHit();
        e.showSplash = false;
        e.displayCombo = false;
        e.displayRating = false;
        e.showRating = false;
        e.countAsCombo = false;
		e.cancel();
		e.countScore = false;
		e.forceAnim = false;
		e.preventAnim();
		e.preventSustainClip();
		e.preventDeletion();
		e.cancelAnim();
		e.cancelLastSustainHit();
		e.cancelStrumGlow();
	}
}