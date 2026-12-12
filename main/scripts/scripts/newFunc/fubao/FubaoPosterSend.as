package newFunc.fubao
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class FubaoPosterSend
   {
      
      public function FubaoPosterSend()
      {
         super();
      }
      
      public static function requestData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9219);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBuffData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9221);
         SendData.sendGameData(_loc1_);
      }
   }
}

