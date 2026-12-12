package newFunc.bonFire
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class BonFireSend
   {
      
      public function BonFireSend()
      {
         super();
      }
      
      public static function sendCookDrinkReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9004);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendBonFireAnswerData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9006);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendBonFireAnswerSelect(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9008);
         _loc3_.writeInt(param2);
         _loc3_.writeInt(param1);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendBonFireAnswerRank() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9010);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendBonFireToastData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9012);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendBonFireToastReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9014);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendBonFireToast(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9016);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

