package net.protocol.inviteFriends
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
      
      public static function sendPlayerData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(3379);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendGetReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(3377);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function getInitPanel() : void
      {
      }
      
      public static function getNewPlayerReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(3390);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

