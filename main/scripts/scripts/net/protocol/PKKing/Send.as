package net.protocol.PKKing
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
      
      public static function getData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28736);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getShoppingProduct() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28738);
         SendData.sendGameData(_loc1_);
      }
      
      public static function exchangeProduct(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(28740);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function playerDuelValue() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(826);
         SendData.sendGameData(_loc1_);
      }
   }
}

