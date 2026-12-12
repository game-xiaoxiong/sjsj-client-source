package net.protocol.nightmare
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class NightmareSend
   {
      
      public function NightmareSend()
      {
         super();
      }
      
      public static function requestNightmarePassBattleReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8724);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

