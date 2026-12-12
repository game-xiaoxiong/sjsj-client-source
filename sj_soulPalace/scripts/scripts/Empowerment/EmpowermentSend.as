package Empowerment
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import net.protocol.Msg;
   
   public class EmpowermentSend
   {
      
      public function EmpowermentSend()
      {
         super();
      }
      
      public static function requestSoulSlotLockState(param1:int, param2:Boolean) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(Msg.PT_LOCK_SOUL_LEVEL);
         _loc3_.writeInt(param1);
         _loc3_.writeBoolean(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

