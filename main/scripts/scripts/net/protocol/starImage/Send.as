package net.protocol.starImage
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      public function Send()
      {
         super();
      }
      
      public static function sendStarImageInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5750);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetTaskReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5752);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendGetStarReward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5754);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendGetBigReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5756);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetDrinkInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5758);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendDrink() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5760);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendReset() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5762);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendCall() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5766);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendExchangeBox() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5764);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendActiveStarPoint(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5768);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

