package net.protocol.handBook
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.handBook.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function requestSoulCollectInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1071);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSoulHallInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1073);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestPassInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1075);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestAddSoulToBookHandler(param1:int, param2:String) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1077);
         _loc3_.writeInt(param1);
         _loc3_.writeUTF(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestAddSoulToHallHandler(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1079);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestSoulRewardHandler(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1083);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestPassRewardHandler(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1081);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestOthersHandBookInfo(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1085);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestAllSoulSectData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9168);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendSetSectSoul(param1:String) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9170);
         _loc2_.writeUTF(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendActiveSoulSect(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9172);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestWindCloudRewardData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9174);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetWindCloudReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9176);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

