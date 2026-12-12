package net.protocol.specialPass
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      public function Send()
      {
         super();
      }
      
      public static function requestPrepareFightInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5495);
         SendData.sendGameData(_loc1_);
      }
   }
}

