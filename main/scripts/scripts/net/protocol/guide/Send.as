package net.protocol.guide
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.guide.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function requestReliveInGuide() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(311);
         SendData.sendGameData(_loc1_);
      }
   }
}

