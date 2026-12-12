package net.protocol.activity.laborday
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class LabordaySend
   {
      
      public function LabordaySend()
      {
         super();
      }
      
      public static function requestBadgeInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8773);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBadgeReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8775);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestNumBadgeReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8777);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestLottery(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8779);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestManWangLottery() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30622);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestManWangCityInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30614);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestManWangExchangeReward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30616);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestManWangTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30618);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestManWangProgressReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30620);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSunceInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8276);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSunceReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8278);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

