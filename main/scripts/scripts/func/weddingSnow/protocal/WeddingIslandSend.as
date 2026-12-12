package func.weddingSnow.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class WeddingIslandSend
   {
      
      public function WeddingIslandSend()
      {
         super();
      }
      
      public static function request_catch_commit(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8759);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_catch_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8757);
         SendData.sendGameData(_loc1_);
      }
   }
}

