package newFunc.chargeReward
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class ChargeRewardSend
   {
      
      public function ChargeRewardSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9241);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetRewardData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9243);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestReplay() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9245);
         SendData.sendGameData(_loc1_);
      }
   }
}

