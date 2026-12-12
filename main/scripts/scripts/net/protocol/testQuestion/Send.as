package net.protocol.testQuestion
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
      
      public static function requestZhangFeiTestData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8305);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestOneQuestion(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8307);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function answerOneQuestion(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8309);
         _loc2_.writeShort(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

