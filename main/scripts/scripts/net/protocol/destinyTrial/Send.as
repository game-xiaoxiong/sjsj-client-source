package net.protocol.destinyTrial
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public final class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.destinyTrial.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function sendGetDestinyTrialInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5770);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetDestinyTrialTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5772);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendGetDestinyTrialExchange(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5774);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendOpenDestinyTrial(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5776);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendLevelUpDestinyTrial() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5786);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendDestinyTrialSocialData() : void
      {
      }
      
      public static function sendDestinyTrialSocialHelp(param1:int) : void
      {
      }
      
      public static function sendDestinyTrialSocialGetExp() : void
      {
      }
      
      public static function sendDestinyTrialStart() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9223);
         SendData.sendGameData(_loc1_);
      }
   }
}

