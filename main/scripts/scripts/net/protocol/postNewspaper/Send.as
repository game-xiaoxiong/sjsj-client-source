package net.protocol.postNewspaper
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.postNewspaper.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function sendRequiredOpenTime() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(829);
         SendData.sendGameData(_loc1_);
         trace("send open time");
      }
      
      public static function sendOpen() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(828);
         SendData.sendGameData(_loc1_);
      }
   }
}

