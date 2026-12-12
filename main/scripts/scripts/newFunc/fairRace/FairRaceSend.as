package newFunc.fairRace
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public final class FairRaceSend
   {
      
      private static const PACKAGE_STR:String = "protocol.beastRace.Send";
      
      public function FairRaceSend()
      {
         super();
      }
      
      public static function sendGetFairRaceInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28822);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetFairRaceRewardInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28828);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetFairRaceRankInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28826);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetFairRaceSoulSkill(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(28824);
         _loc3_.writeShort(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendGetFairRaceSoulPosition(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(28936);
         _loc4_.writeShort(param1);
         _loc4_.writeShort(param2);
         _loc4_.writeShort(param3);
         SendData.sendGameData(_loc4_);
      }
   }
}

