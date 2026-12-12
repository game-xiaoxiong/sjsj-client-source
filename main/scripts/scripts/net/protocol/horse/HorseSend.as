package net.protocol.horse
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class HorseSend
   {
      
      public function HorseSend()
      {
         super();
      }
      
      public static function requestHorsetData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8487);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestHorsePassBattleData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8489);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestHorseRewardData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8491);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

