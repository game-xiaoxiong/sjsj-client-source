package net.protocol.godSelected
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
      
      public static function requestWeaponGhostBag() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1111);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestWeaponGhostAdjust() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1113);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestWeaponGhostEquip(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1116);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param3);
         _loc4_.writeInt(param2);
         SendData.sendGameData(_loc4_);
      }
      
      public static function requestWeaponGhostUnEquip(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1120);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestWeaponGhostMerge(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1118);
         _loc4_.writeUnsignedInt(param1);
         _loc4_.writeUnsignedInt(param2);
         _loc4_.writeUnsignedInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function requestWeaponGhostSearch(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1124);
         _loc3_.writeShort(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestWeaponGhostSearchData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1126);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestWeaponGhostEquipSwap(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1138);
         _loc4_.writeUnsignedInt(param1);
         _loc4_.writeUnsignedInt(param2);
         _loc4_.writeUnsignedInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function requestWeaponGhostDiscard(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1142);
         var _loc4_:int = int(param1.length);
         _loc2_.writeShort(_loc4_);
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc2_.writeInt(param1[_loc3_]);
            _loc3_++;
         }
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSwapWeaponGhost(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1144);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestUnequipSpirit() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8649);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestUnequipSpiritEWARD() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8651);
         SendData.sendGameData(_loc1_);
      }
   }
}

