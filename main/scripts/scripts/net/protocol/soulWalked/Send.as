package net.protocol.soulWalked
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
      
      public static function sendSoulWalkedInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5744);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendSoulWalkedIReset() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8887);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendSoulWalkedSelect(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5746);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendSoulWalkedExchange(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5748);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

