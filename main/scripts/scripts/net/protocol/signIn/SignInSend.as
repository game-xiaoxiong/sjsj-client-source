package net.protocol.signIn
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class SignInSend
   {
      
      public function SignInSend()
      {
         super();
      }
      
      public static function sendHandleRequest(param1:String, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8232);
         _loc3_.writeUTF(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestSignInInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8233);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendFreeRequest() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8915);
         SendData.sendGameData(_loc1_);
      }
   }
}

