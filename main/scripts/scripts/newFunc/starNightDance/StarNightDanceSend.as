package newFunc.starNightDance
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class StarNightDanceSend
   {
      
      public function StarNightDanceSend()
      {
         super();
      }
      
      public static function requestRedLineData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1590);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestRedLineLink(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1592);
         _loc4_.writeUnsignedInt(param1);
         _loc4_.writeUnsignedInt(param2);
         _loc4_.writeUnsignedInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function requestShareLink(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1592);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1596);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSupport(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(1606);
         _loc5_.writeUnsignedInt(param1);
         _loc5_.writeUnsignedInt(param2);
         _loc5_.writeUnsignedInt(param3);
         _loc5_.writeUnsignedInt(param4);
         SendData.sendGameData(_loc5_);
      }
   }
}

