package func.clientClue.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class ClientClueSend
   {
      
      public function ClientClueSend()
      {
         super();
      }
      
      public static function request_clue_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8731);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_clue_find() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8733);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_clue_next_step(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8771);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function request_clue_reward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8735);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

