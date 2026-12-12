package net.protocol.td
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import ui.log.LogManager;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.td.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function requestJoinTowerDefense(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(6144);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
         LogManager.logTrace("protocol.td.Send"," 请求进入TD：",param1);
         trace("protocol.td.Send"," 请求进入TD：",param1);
      }
      
      public static function requestLeaveTowerDefense() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(6145);
         SendData.sendGameData(_loc1_);
         LogManager.logTrace("protocol.td.Send"," 请求离开TD");
      }
   }
}

