package net.protocol.playerInfo
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.playerInfo.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function sendRequestPlayerInfo(param1:int, param2:int) : void
      {
         trace("protocol.playerInfo.Send","向服务器请求玩家信息：",param1);
         var _loc3_:ByteArray = BufferFactory.createBufferEx(815);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestPlayerSportsInfo(param1:int) : void
      {
         trace("protocol.playerInfo.Send","向服务器请求玩家武运会信息：",param1);
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30244);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

