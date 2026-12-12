package func.driveYearBeast
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class DriveYearBeastSend
   {
      
      public function DriveYearBeastSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8851);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8853);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestRefreshData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8855);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestExchangeReward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8857);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestBeast(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8859);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestBigReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8861);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBeastReset(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8863);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestFire() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9186);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSpeed(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9188);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestCancle(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9226);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

