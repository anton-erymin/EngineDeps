package net.player.common
{
	import flash.utils.ByteArray;
	
	
	public interface IModuleManager
	{
		function onStep(step:ByteArray):void;
		
		function onWinn():void;
		function onLost():void;
		
		function onTieRequest():void;
		function onTieAccept():void;
		function onTieReject():void;
		
		function onThrowGame():void;
	}
}
