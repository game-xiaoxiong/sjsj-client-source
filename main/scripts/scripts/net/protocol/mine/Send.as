package net.protocol.mine
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "protocol.mine.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function startCollect(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1795);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function commitCollect(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1797);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function cancelCollect() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1800);
         SendData.sendGameData(_loc1_);
      }
   }
}

