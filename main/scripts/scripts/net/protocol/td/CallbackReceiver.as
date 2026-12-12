package net.protocol.td
{
   import control.pass.PassControl;
   import flash.utils.ByteArray;
   import net.Gateway;
   import utils.ByteArrayUtilsForRead;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.td.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(6148,receiveNextWaveInfo);
      }
      
      public static function receiveNextWaveInfo(param1:ByteArray) : void
      {
         var _loc5_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         PassControl.getInstance().setNextWave(_loc5_,_loc4_,_loc2_,_loc3_);
      }
   }
}

