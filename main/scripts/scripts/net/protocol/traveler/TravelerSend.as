package net.protocol.traveler
{
   import data.soul.SoulModel;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class TravelerSend
   {
      
      public function TravelerSend()
      {
         super();
      }
      
      public static function requestWalkerChooseBranch(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(5708);
         _loc5_.writeUnsignedInt(param1);
         _loc5_.writeUnsignedInt(param2);
         _loc5_.writeUnsignedInt(param3);
         _loc5_.writeUnsignedInt(param4);
         SendData.sendGameData(_loc5_);
      }
      
      public static function requestWalkerShieldActive(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5710);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestWalkerRevengeActive() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5711);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestExchange(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5712);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendTravelerWash(param1:int, param2:Array = null) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5726);
         _loc3_.writeUnsignedInt(1);
         _loc3_.writeUnsignedInt(SoulModel.getInstance().curShowSoul.slotId);
         _loc3_.writeUnsignedInt(param1);
         if(param2)
         {
            _loc4_ = 0;
            while(_loc4_ < param2.length)
            {
               _loc3_.writeUnsignedInt(param2[_loc4_]);
               _loc4_++;
            }
         }
         SendData.sendGameData(_loc3_);
      }
   }
}

