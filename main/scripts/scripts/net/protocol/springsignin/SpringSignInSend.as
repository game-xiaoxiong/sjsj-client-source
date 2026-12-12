package net.protocol.springsignin
{
   import flash.utils.ByteArray;
   import func.springsignin.SpringSignInData;
   import net.BufferFactory;
   import net.SendData;
   
   public class SpringSignInSend
   {
      
      public function SpringSignInSend()
      {
         super();
      }
      
      public static function requestMallActivityInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8209);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestActivityReweard(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8213);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestNextRound() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8211);
         SendData.sendGameData(_loc1_);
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
      
      public static function requestChangeSoul(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8414);
         _loc3_.writeInt(SpringSignInData.instance.iHunJieIndex);
         _loc3_.writeShort(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

