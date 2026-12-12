package net.protocol.buyMagpie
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
      
      public static function sendData(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5478);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

