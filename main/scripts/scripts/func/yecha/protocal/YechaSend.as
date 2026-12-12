package func.yecha.protocal
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class YechaSend
   {
      
      public function YechaSend()
      {
         super();
      }
      
      public static function request_dream_battlefield_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8726);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_dream_battlefield_reward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8728);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_dream_bag_data() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8714);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_dream_rewardGPBag() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8716);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_dream_rewardNormalBag() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8718);
         SendData.sendGameData(_loc1_);
      }
      
      public static function request_dream_bag_get_bag_reward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8722);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function request_dream_bag_give_bag(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8720);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

