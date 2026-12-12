package net.protocol.superEvolution
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.superEvolution.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function requestPlayerData(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5702);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestEvolveSoul(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5705);
         _loc3_.writeShort(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

