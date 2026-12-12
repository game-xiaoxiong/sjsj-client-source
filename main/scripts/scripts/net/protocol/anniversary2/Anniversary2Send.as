package net.protocol.anniversary2
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Anniversary2Send
   {
      
      public function Anniversary2Send()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8577);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8579);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestAllTaskReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8581);
         SendData.sendGameData(_loc1_);
      }
   }
}

