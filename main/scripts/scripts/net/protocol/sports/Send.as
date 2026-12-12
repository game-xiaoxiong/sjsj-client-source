package net.protocol.sports
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.sports.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function requestSportsAttendInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30208);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetAttendReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30209);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTrainningInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30210);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTrainningReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30211);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTorchInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30212);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGlobalCount() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30236);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestNationMemberCount() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(2323);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTorchReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30213);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestToGetTorch() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30214);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSelfScore() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30215);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestNationScore() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30216);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestNationSportsRank(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(30217);
         _loc5_.writeShort(param1);
         _loc5_.writeShort(param2);
         _loc5_.writeShort(param3);
         _loc5_.writeShort(param4);
         SendData.sendGameData(_loc5_);
      }
      
      public static function requestNationTotalRank(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(30218);
         _loc4_.writeShort(param1);
         _loc4_.writeShort(param2);
         _loc4_.writeShort(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function requestRankCloth(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30239);
         _loc3_.writeShort(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestTotalRankCloth(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30241);
         _loc2_.writeShort(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestAdventureGroupData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30219);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestAdventureGroupRewardData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30220);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetAdventureReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30221);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestBroadCast(param1:int, param2:String) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(2320);
         _loc3_.writeInt(param1);
         _loc3_.writeUTF(param2);
         SendData.sendChatData(_loc3_);
      }
      
      public static function requestBroadCastData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(2321);
         _loc2_.writeInt(param1);
         SendData.sendChatData(_loc2_);
      }
      
      public static function requestScoreBase() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30253);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestDrumGlobalData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30255);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestDrumData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30257);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestDrumCommitScore(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30259);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestDrumReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30261);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestWorldBossRewardInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5488);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestWorldBossReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5490);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestPrizeData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30247);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRankReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30249);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestNationReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30251);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestVoteData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(2329);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestVote(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(2327);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestCountryData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9137);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

