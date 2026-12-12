package net.protocol.forbidden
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
      
      public static function requestForbiddenSkills(param1:String) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5695);
         _loc2_.writeUTF(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function forbiddenEquipSoul(param1:String, param2:String, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(5697);
         _loc4_.writeUTF(param1);
         _loc4_.writeUTF(param2);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function forbiddenCancelSoul(param1:String, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5699);
         _loc3_.writeUTF(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

