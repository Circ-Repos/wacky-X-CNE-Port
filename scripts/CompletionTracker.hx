/**
 * [CompletionTracker.hx]
 * Used to track completion progress through the mod.
 */

import funkin.scripting.PluginsManager;

var song;
var completedAlready:Bool = false;

function onLoad()
{
	song = Paths.sanitize(PlayState.SONG.song);
}
