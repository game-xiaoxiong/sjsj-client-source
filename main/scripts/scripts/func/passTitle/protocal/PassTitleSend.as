package func.passTitle.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class PassTitleSend
   {
      
      public function PassTitleSend()
      {
         super();
      }
      
      public static function requestGetPassTittle(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5535);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestPassTittleData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5569);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestPutOnTittle(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5571);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestPutOffTittle(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5573);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

