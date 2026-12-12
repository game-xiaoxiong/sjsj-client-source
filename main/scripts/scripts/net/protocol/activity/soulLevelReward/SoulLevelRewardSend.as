package net.protocol.activity.soulLevelReward
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class SoulLevelRewardSend
   {
      
      public function SoulLevelRewardSend()
      {
         super();
      }
      
      public static function requestBLSRewardData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8313);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetBLSReward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8315);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

