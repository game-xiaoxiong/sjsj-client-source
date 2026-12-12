package net.protocol.adventure
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.adventure.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function getAdventureList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5446);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getAdventureGoldList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5515);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestFlipReward(param1:int) : void
      {
         trace("发送翻牌消息，翻第[",param1,"]张牌");
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5448);
         _loc2_.writeByte(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestAIStart() : void
      {
         trace("发送AI开始的消息");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5459);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestMatch(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5527);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestCancelMatch() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5529);
         SendData.sendGameData(_loc1_);
      }
   }
}

