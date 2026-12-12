package net.protocol.moonWar
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   
   public class MoonWarSend
   {
      
      private static const PACKAGE_STR:String = "protocol.moonWar.MoonWarSend";
      
      public function MoonWarSend()
      {
         super();
      }
      
      public static function requestAchievementData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8332);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestExploitReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8334);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestFinalReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8336);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

