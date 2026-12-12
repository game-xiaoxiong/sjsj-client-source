package newFunc.fiveYear
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class FiverYearSend
   {
      
      public function FiverYearSend()
      {
         super();
      }
      
      public static function requestAllData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30908);
         _loc2_.writeShort(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBook() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30910);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestLotteryData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9350);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestLottery() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9352);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestLotteryReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9354);
         SendData.sendGameData(_loc1_);
      }
   }
}

