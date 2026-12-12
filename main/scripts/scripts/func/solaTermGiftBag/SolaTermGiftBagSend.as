package func.solaTermGiftBag
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class SolaTermGiftBagSend
   {
      
      public function SolaTermGiftBagSend()
      {
         super();
      }
      
      public static function sendSolaTermGiftBagStatus() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8834);
         SendData.sendGameData(_loc1_);
      }
   }
}

