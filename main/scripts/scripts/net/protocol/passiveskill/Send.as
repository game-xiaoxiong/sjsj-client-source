package net.protocol.passiveskill
{
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      public function Send()
      {
         super();
      }
      
      public static function sendGetAwakePassiveSkill() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1164);
         _loc1_.writeInt(SoulModel.getInstance().curShowSoul.slotId);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendIngestAwakePassiveSkill(param1:SoulSlotData) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1166);
         _loc2_.writeInt(param1.slotId);
         _loc2_.writeUTF(param1.ball.specId);
         _loc2_.writeInt(param1.ball.itemId);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendSpeedCDTime(param1:int, param2:SoulSlotData) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1168);
         _loc3_.writeInt(param2.ball.itemId);
         _loc3_.writeInt(param2.slotId);
         _loc3_.writeUTF(param2.ball.specId);
         _loc3_.writeInt(param1);
         SendData.sendGameData(_loc3_);
      }
   }
}

