package net.protocol.areavote
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class AreaVoteSend
   {
      
      public function AreaVoteSend()
      {
         super();
      }
      
      public static function sendAreaVoteData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8547);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendVote(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8549);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

