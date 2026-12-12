package net.protocol.arenapk
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class ArenaPKSend
   {
      
      public function ArenaPKSend()
      {
         super();
      }
      
      public static function requestArenaPK() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8598);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestArenaPKData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8593);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestAreaRankingData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(6669);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestEnterArenaPKRoom(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8595);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestKillNum() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8601);
         SendData.sendGameData(_loc1_);
      }
   }
}

