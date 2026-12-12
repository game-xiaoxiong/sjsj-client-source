package net.protocol.achieve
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
      
      public static function getRemainTime() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(4364);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendReqMedalList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(4362);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getActList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(4368);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getMedList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(4352);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getAchList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(4358);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getActAward(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(4372);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function getAchAward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(4360);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function getPassMissData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9025);
         SendData.sendGameData(_loc1_);
      }
      
      public static function getPassMissRetrieve(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(9027);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

