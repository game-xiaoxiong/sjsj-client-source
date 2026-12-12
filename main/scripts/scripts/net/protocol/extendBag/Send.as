package net.protocol.extendBag
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.extendBag.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function requestExtendBagInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1061);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestExtendBagAddTime(param1:int, param2:int = 1) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1065);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestExtendBagUpgrade(param1:int, param2:int = 1) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1063);
         _loc3_.writeShort(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

