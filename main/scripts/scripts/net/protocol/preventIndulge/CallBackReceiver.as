package net.protocol.preventIndulge
{
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.preventIndulge.PreventIndulgeControl;
   
   public class CallBackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.preventIndulge.CallbackReceiver";
      
      public function CallBackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(531,getTimeOver);
      }
      
      public static function getTimeOver(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         trace("get remain time:",_loc2_);
         if(_loc2_ == -1)
         {
            return;
         }
         if(_loc2_ == 0)
         {
            PreventIndulgeControl.getInstance().getTimeOver();
            return;
         }
         PreventIndulgeControl.getInstance().getServerRestTime(_loc2_);
      }
   }
}

