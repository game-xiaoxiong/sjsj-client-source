package func.OldPlayerBack.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class OldPlayerBackSend
   {
      
      public function OldPlayerBackSend()
      {
         super();
      }
      
      public static function request_old_player_back_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8603);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_old_player_back_reward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8605);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_old_player_back_signin() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8607);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_recurrence_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8761);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_recurrence_reward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8763);
         SendData.sendGameData(_loc1_);
      }
   }
}

