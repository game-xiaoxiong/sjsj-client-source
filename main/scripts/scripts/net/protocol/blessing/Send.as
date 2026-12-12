package net.protocol.blessing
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
      
      public static function requestBlessingArr() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8575);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestCommitBless(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8567);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetAnniversaryData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8561);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestBlessing(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8569);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

