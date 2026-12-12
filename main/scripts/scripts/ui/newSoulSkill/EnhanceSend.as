package ui.newSoulSkill
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class EnhanceSend
   {
      
      public function EnhanceSend()
      {
         super();
      }
      
      public static function requestLottery(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(1614);
         _loc5_.writeShort(param1);
         _loc5_.writeShort(param2);
         _loc5_.writeShort(param3);
         _loc5_.writeShort(param4);
         SendData.sendGameData(_loc5_);
      }
      
      public static function requestSaveRepalce(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1616);
         _loc4_.writeShort(param1);
         _loc4_.writeShort(param2);
         _loc4_.writeShort(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function requestOutStanding(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1618);
         _loc4_.writeShort(param1);
         _loc4_.writeShort(param2);
         _loc4_.writeShort(param3);
         SendData.sendGameData(_loc4_);
      }
   }
}

