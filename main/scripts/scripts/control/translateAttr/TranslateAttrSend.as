package control.translateAttr
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class TranslateAttrSend
   {
      
      public function TranslateAttrSend()
      {
         super();
      }
      
      public static function request_soul_transfer(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1148);
         _loc4_.writeUnsignedInt(param1);
         _loc4_.writeUnsignedInt(param2);
         _loc4_.writeUnsignedInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function request_soulCommon_transfer(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1220);
         _loc4_.writeUnsignedInt(param1);
         _loc4_.writeUnsignedInt(param2);
         _loc4_.writeUnsignedInt(param3);
         SendData.sendGameData(_loc4_);
      }
   }
}

