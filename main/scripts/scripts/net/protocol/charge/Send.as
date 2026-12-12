package net.protocol.charge
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.charge.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function sendGetChargeStatus() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8215);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetChargeGift(param1:int, param2:int = 0) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8217);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

