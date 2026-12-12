package net.protocol.broadcast
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class BroadcastSend
   {
      
      private static const PACKAGE_STR:String = "net.protocol.broadcast.BroadcastSend";
      
      public function BroadcastSend()
      {
         super();
      }
      
      public static function requestBroadCastData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(2321);
         _loc2_.writeInt(param1);
         SendData.sendChatData(_loc2_);
      }
      
      public static function requestBroadCast(param1:int, param2:String) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(2320);
         _loc3_.writeInt(param1);
         _loc3_.writeUTF(param2);
         SendData.sendChatData(_loc3_);
      }
   }
}

