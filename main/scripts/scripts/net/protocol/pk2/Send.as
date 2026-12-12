package net.protocol.pk2
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public final class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.pk2.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function sendLoadResOK() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5922);
         SendData.sendGameData(_loc1_);
      }
   }
}

