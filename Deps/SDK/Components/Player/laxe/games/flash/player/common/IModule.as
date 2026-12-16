package net.player.common
{
	import flash.utils.ByteArray;

	
	public interface IModule
	{
		function get isStep():Boolean;
		
		function init(moduleManager:IModuleManager):void;

		function create(orientation:Boolean):void;
		function update(orientation:Boolean, data:Array):void;
		function demo(data:Array):void;
		function spectator(data:Array):void;
		
		function step(step:ByteArray):void;
		
		function tieRequest():void;
		function tieAccept():void;
		function tieReject():void;
	}
}
