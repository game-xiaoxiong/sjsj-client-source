package newFunc.signalCharge
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class signalChargeSend
   {
      
      public function signalChargeSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30896);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestExchangeReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30898);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

