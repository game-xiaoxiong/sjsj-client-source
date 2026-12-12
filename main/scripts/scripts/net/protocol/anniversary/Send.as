package net.protocol.anniversary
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
      
      public static function requestAnniversaryVoteInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8563);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestVote(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8565);
         _loc3_.writeShort(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestGetAnniversaryData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8561);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBlessing(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8569);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGPGiftInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8283);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGPGiftReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8285);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBlessingArr() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8575);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestCommitBless(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8567);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetTaskRewardHandler(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8571);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetPuzzleRewardHandler(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8573);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

