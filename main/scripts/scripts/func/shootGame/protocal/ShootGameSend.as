package func.shootGame.protocal
{
   import flash.utils.ByteArray;
   import func.shootGame.ShootGameControl;
   import net.BufferFactory;
   import net.SendData;
   
   public class ShootGameSend
   {
      
      public function ShootGameSend()
      {
         super();
      }
      
      public static function request_shoot_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8702);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_shoot_ret(param1:int, param2:int) : void
      {
         ShootGameControl.getInstance().rewardList = [];
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8704);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function request_shoot_reward_record() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8706);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_shoot_shop_exchange(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9238);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

