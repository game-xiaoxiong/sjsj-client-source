package func.yunTai
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class YunTaiSend
   {
      
      public function YunTaiSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9446);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSelectSoulIndex(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9448);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestLottery(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9450);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9452);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestProgressReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9454);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

