package func.sevenDay
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class SevenDaySend
   {
      
      public function SevenDaySend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9298);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBuy() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9300);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestReward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9302);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

