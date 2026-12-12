package newFunc.weekActivityLimit
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class WeekActivityLimitSend
   {
      
      public function WeekActivityLimitSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1598);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestChallengeRewardData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1600);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSignRewardData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1602);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBuyLimit(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1604);
         _loc4_.writeUnsignedInt(param1);
         _loc4_.writeUnsignedInt(param2);
         _loc4_.writeUnsignedInt(param3);
         SendData.sendGameData(_loc4_);
      }
   }
}

