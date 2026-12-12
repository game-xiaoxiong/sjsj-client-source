package net.protocol.vip
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import ui.log.LogManager;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.vip.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function sendBuyVip(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(6913);
         _loc2_.writeByte(param1);
         SendData.sendGameData(_loc2_);
         LogManager.logTrace("protocol.vip.Send","购买VIP：",param1);
      }
      
      public static function sendBrooding() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(6920);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetWeekReward() : void
      {
         trace("请求领取每周奖励");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(6924);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetDayReward() : void
      {
         trace("请求领取每日奖励");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(6926);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendResearch(param1:int, param2:Array) : void
      {
         var _loc4_:Object = null;
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1555);
         _loc3_.writeInt(param1);
         for each(_loc4_ in param2)
         {
            if(int(_loc4_.type) == 0)
            {
               _loc3_.writeByte(int(_loc4_["answer"]));
            }
            else
            {
               _loc3_.writeUTF(String(_loc4_["answer"]));
            }
         }
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestGPSurvey() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1577);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSpringBackData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8377);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSpringBackReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8379);
         SendData.sendGameData(_loc1_);
      }
   }
}

