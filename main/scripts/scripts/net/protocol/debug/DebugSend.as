package net.protocol.debug
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class DebugSend
   {
      
      public function DebugSend()
      {
         super();
      }
      
      public static function requestMonAIInfo(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(29189);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSubmitMonAI(param1:int, param2:String) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(29191);
         _loc3_.writeInt(param1);
         _loc3_.writeUTF(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestCallMon(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(29192);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

