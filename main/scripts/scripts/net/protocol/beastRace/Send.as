package net.protocol.beastRace
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public final class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.beastRace.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function sendGetBeastRaceInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28813);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetBeastRaceRewardInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28815);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetBeastRaceRankInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28820);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetBeastRaceStageInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28818);
         SendData.sendGameData(_loc1_);
      }
   }
}

