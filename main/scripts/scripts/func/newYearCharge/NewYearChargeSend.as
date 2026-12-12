package func.newYearCharge
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class NewYearChargeSend
   {
      
      public function NewYearChargeSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9428);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9430);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

