package func.pkkingSoul.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class PKKingSoulSend
   {
      
      public function PKKingSoulSend()
      {
         super();
      }
      
      public static function requestMainData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8450);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSoulReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8453);
         SendData.sendGameData(_loc1_);
      }
   }
}

