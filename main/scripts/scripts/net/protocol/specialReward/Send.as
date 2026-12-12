package net.protocol.specialReward
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.specialReward.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function requestBagGift() : void
      {
         trace("申请礼包数据 ");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8361);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetBagGift(param1:String) : void
      {
         trace("请领取后台礼包 ");
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8363);
         _loc2_.writeUTF(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

