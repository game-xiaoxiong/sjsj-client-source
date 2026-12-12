package net.protocol.worldBoss
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.worldBoss.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function sendGetWorldBossTime() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5468);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendEnterWorldBossScene() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5470);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetNextEnterTime() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5480);
         SendData.sendGameData(_loc1_);
      }
   }
}

