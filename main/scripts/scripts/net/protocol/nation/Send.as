package net.protocol.nation
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      public function Send()
      {
         super();
      }
      
      public static function requestPrivateInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8236);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTotalInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8238);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestEnterNation(param1:int, param2:int = 0) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8240);
         _loc3_.writeShort(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8242);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestDonate(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8244);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBuy(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8248);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestDonateInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8250);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestContribute() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8246);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestLottery() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8252);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetWeekReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8258);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestNationRankInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8254);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestNationLastRankInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8256);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestNationInvestInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8260);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestNationInvestSet() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8262);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestNationInvestGet(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8264);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestChargeInvestInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8266);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestChargeInvestGet() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8268);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestOldBag() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8438);
         SendData.sendGameData(_loc1_);
      }
   }
}

