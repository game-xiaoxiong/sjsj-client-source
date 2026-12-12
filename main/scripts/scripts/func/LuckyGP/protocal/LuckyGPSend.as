package func.LuckyGP.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class LuckyGPSend
   {
      
      public function LuckyGPSend()
      {
         super();
      }
      
      public static function requestMainData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8464);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestStartTickCount() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8466);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8468);
         SendData.sendGameData(_loc1_);
      }
   }
}

