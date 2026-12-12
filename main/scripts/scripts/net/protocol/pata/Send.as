package net.protocol.pata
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
      
      public static function getBoard() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(4614);
         SendData.sendGameData(_loc1_);
      }
      
      public static function passTower() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5415);
         SendData.sendGameData(_loc1_);
      }
   }
}

