package net.protocol.halloween2013
{
   import flash.utils.ByteArray;
   import func.kingdom.KingdomModule;
   import net.BufferFactory;
   import net.SendData;
   import net.protocol.kingdom.KingdomSend;
   
   public class HalloweenSend
   {
      
      public function HalloweenSend()
      {
         super();
      }
      
      public static function requestHalloweenData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8691);
         SendData.sendGameData(_loc1_);
         KingdomModule.getInstance().requestAllData();
      }
      
      public static function requestChangeAdv() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8693);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestScare(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8695);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestDontCry() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8697);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8699);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBeScaredData() : void
      {
         KingdomSend.requestMoonCakeData();
      }
      
      public static function requestPumpkinData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8683);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestVoteHandler(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8685);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestExchangeHandler(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8687);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestDaqiaoReward(param1:int = 0) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8689);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

