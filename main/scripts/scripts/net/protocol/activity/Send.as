package net.protocol.activity
{
   import com.junkbyte.console.Cc;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.activity.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function getSoulCollectInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8192);
         SendData.sendGameData(_loc1_);
         trace("send  getSoulCollectInfo!");
      }
      
      public static function getSoulCollectReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8193);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
         trace("send getSoulCollectReward!",param1);
      }
      
      public static function getSpringGift(param1:int) : void
      {
         Cc.infoch("控制台消息","发送消息","0x" + (8196).toString(16) + " 物品ID:" + param1);
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8196);
         _loc2_.writeInt(param1);
         _loc2_.writeInt(1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendHasOpenNewsPaper() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(814);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetSummerReward() : void
      {
      }
      
      public static function sendGetConvertState() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(313);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetConvert() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(315);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGetTiangou() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8319);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGPRewardData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8389);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestOpenNextGPRewardData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9166);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestGPFashionReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8391);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

