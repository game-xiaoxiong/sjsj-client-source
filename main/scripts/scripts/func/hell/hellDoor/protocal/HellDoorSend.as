package func.hell.hellDoor.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class HellDoorSend
   {
      
      public function HellDoorSend()
      {
         super();
      }
      
      public static function request_helldoor_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8621);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_helldoor_task_take() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8623);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_helldoor_task_reward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8625);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_helldoor_restore(param1:int, param2:Boolean) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8627);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2 ? 1 : 0);
         SendData.sendGameData(_loc3_);
      }
   }
}

