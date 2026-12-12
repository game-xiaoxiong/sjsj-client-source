package func.guardianHeart
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class GuardianHeartSend
   {
      
      public function GuardianHeartSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9434);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSignReward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9436);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestRetroReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9438);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestOnlineReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9440);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestLotteryReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9442);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestExchangeReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9444);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestCardData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9460);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestCardReward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9462);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

