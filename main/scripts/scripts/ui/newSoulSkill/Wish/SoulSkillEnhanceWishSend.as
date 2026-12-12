package ui.newSoulSkill.Wish
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class SoulSkillEnhanceWishSend
   {
      
      public function SoulSkillEnhanceWishSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1630);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestWishSet(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1632);
         _loc4_.writeShort(param1);
         _loc4_.writeShort(param2);
         _loc4_.writeUnsignedInt(param3);
         SendData.sendGameData(_loc4_);
      }
   }
}

