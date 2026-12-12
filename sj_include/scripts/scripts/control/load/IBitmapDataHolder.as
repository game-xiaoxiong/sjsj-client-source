package control.load
{
   import control.load.data.LoadMapData;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.utils.ByteArray;
   
   public interface IBitmapDataHolder
   {
      
      function getResXML(param1:String) : XML;
      
      function getResXMLObject(param1:String) : Object;
      
      function getResForBitmap(param1:String, param2:int = 1, param3:IResetResource = null, param4:* = null, param5:int = 0) : BitmapData;
      
      function getResForDisObj(param1:String) : DisplayObject;
      
      function removeRes(param1:String) : void;
      
      function putRes(param1:String, param2:Class) : void;
      
      function putResBitmapData(param1:String, param2:BitmapData) : void;
      
      function hasRes(param1:String) : Boolean;
      
      function parseMap(param1:ByteArray) : void;
      
      function parseFontCSS(param1:ByteArray) : void;
      
      function parseConfigXML(param1:ByteArray, param2:Boolean = false) : void;
      
      function getLoadMapData(param1:int) : LoadMapData;
      
      function onSwitchMap() : void;
   }
}

