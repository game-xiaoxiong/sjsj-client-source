package net.protocol.specialPass
{
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.room.prepareFight.PrepareFightControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5496,receivePrepareFightInfo);
      }
      
      private static function receivePrepareFightInfo(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc2_:Array = ByteArrayUtils.readArrayInfo(param1,1,2);
         PrepareFightControl.getInstance().receiveInfo(_loc3_,_loc2_);
      }
   }
}

