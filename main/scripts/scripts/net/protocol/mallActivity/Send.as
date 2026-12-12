package net.protocol.mallActivity
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.mallActivity.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function requestMallActivityInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8209);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetMallActivityReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8213);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestChargeInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8209);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSaleFashionBuy(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8655);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

