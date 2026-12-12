package net.protocol.pkWheel
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public final class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.pkWheel.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function sendGetWheelInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28768);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendUpdateWheel(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:ByteArray = BufferFactory.createBufferEx(28766);
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc3_.writeInt(param1[_loc2_]);
            _loc2_++;
         }
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendGetWheelBanSoulInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28771);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendVoteBanSoul(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:ByteArray = BufferFactory.createBufferEx(28773);
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc3_.writeInt(param1[_loc2_]);
            _loc2_++;
         }
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendGetWheelBaseInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28775);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendWheelSign() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28777);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetWheelRankInfo(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(28779);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendGetWheelReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(28781);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendGetWheelGroupMatchInfo(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(28783);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendGetWheelGroupRankInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28785);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetMatchPKResult() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28788);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetNormalRewardInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28789);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendPKWheelFinalRankInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28791);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendPKWheelGuess(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(28793);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function sendGetPKModeBanSoulInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28801);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendVotePKModeBanSoul(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:ByteArray = BufferFactory.createBufferEx(28803);
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc3_.writeInt(param1[_loc2_]);
            _loc2_++;
         }
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendEnterSpectate(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(28805);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendLoginSpectate(param1:String, param2:String, param3:int) : void
      {
      }
      
      public static function sendRecordRankList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28833);
         SendData.sendGameData(_loc1_);
      }
   }
}

