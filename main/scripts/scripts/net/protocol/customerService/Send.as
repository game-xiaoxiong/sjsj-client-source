package net.protocol.customerService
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
      
      public static function sendChatContent(param1:int, param2:String, param3:String) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(29184);
         _loc4_.writeInt(param1);
         _loc4_.writeUTF("");
         _loc4_.writeUTF(param2);
         _loc4_.writeInt(parseInt(param3));
         SendData.sendGameData(_loc4_);
      }
      
      public static function sendReplyMark(param1:int, param2:int, param3:String) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(29188);
         _loc4_.writeUnsignedInt(param1);
         _loc4_.writeUnsignedInt(param2);
         _loc4_.writeUTF(param3);
         SendData.sendGameData(_loc4_);
      }
   }
}

