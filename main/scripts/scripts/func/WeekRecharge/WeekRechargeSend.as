package func.WeekRecharge
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class WeekRechargeSend
   {
      
      public function WeekRechargeSend()
      {
         super();
      }
      
      public static function sendWeekChargeStatus() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8824);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendWeekChargeGift(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8826);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

