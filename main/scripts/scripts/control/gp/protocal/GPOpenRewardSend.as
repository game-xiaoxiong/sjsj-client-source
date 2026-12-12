package control.gp.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class GPOpenRewardSend
   {
      
      public function GPOpenRewardSend()
      {
         super();
      }
      
      public static function request_get_vip_open_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(6928);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_get_vip_open_reward(param1:int, param2:int = 1, param3:int = 0, param4:int = 0) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(6930);
         _loc5_.writeUnsignedInt(param1);
         _loc5_.writeUnsignedInt(param2);
         _loc5_.writeUnsignedInt(param3);
         _loc5_.writeUnsignedInt(param4);
         SendData.sendGameData(_loc5_);
      }
   }
}

