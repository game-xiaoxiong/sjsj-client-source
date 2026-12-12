package net.protocol.catchCat
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.catchCat.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function sendGetDailyReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8201);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendGetMonthlyReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8202);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendAcceptHide(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8204);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendBuyHide(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8205);
         _loc3_.writeInt(param1);
         _loc3_.writeByte(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendCollectItem(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8206);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendSuggest(param1:String) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5485);
         _loc2_.writeUTF(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

