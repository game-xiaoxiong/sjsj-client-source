package net.protocol.speedCompete
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.speedCompete.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function requestSpeedCompeteInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28744);
         trace("请求SpeedCompeteInfo");
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSpeedCompeteList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28746);
         trace("请求SpeedCompeteList");
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSpeedCompeteReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28748);
         trace("请求SpeedCompeteReward");
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestTopsSpeedBoardList(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(28757);
         trace("请求SpeedCompeteReward");
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestTopsSpeedHistoryList(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(28759);
         trace("请求SpeedCompeteReward");
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestTopsSpeedReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(28761);
         trace("请求SpeedCompeteReward");
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestTopsSpeedRewardInfo(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(28763);
         trace("请求SpeedCompeteReward");
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

