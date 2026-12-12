package newFunc.deityWeapon
{
   import data.soul.SoulModel;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class DeityWeaponSend
   {
      
      public function DeityWeaponSend()
      {
         super();
      }
      
      public static function requestBagData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1192);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendEqupWeapon(param1:String, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1194);
         _loc3_.writeUTF(param1);
         _loc3_.writeByte(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendSelectWeaponSkill(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1196);
         _loc3_.writeByte(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendWeaponMake(param1:int, param2:int = 0, param3:int = 0) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1198);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function sendGetPassiveList(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1202);
         _loc2_.writeByte(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendDecompose(param1:String) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1200);
         _loc2_.writeUTF(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendWorldTreasureInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8970);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendWorldTreasureSearch() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8972);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendSelectBuff(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1337);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendSelectSkill(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1342);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendHoleOpen(param1:String, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1208);
         _loc3_.writeUTF(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendHoleInlay(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1210);
         _loc2_.writeUTF(DeityWeaponControl.getInstance().inlaySpecId);
         _loc2_.writeInt(DeityWeaponControl.getInstance().inlayHole);
         _loc2_.writeInt(param1);
         _loc2_.writeInt(SoulModel.getInstance().curShowSoul.slotId);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendGetWeaponPassReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5585);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetWeaponMakeProtect(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1216);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendOutOrbment(param1:Object) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1218);
         _loc2_.writeUTF(param1.specId);
         _loc2_.writeInt(param1.soulSlot);
         _loc2_.writeInt(param1.hole);
         SendData.sendGameData(_loc2_);
      }
   }
}

