package signal
{
   import flash.utils.Dictionary;
   import org.osflash.signals.Signal;
   
   public class SignalManager
   {
      
      public static var g_localSignal:Dictionary = new Dictionary();
      
      public static var siSendToGame:Signal = new Signal();
      
      public static var siMouseControl:Signal = new Signal();
      
      public static var siLogTrace:Signal = new Signal();
      
      public static var siAddChildToSceneLAYER_ALERT:Signal = new Signal();
      
      public static var siOptionsHideList:Signal = new Signal();
      
      public static var siMouseDown:Signal = new Signal();
      
      public function SignalManager()
      {
         super();
      }
      
      public static function getLoaclSignal(param1:int) : Signal
      {
         if(!g_localSignal[param1])
         {
            g_localSignal[param1] = new Signal();
         }
         return g_localSignal[param1];
      }
   }
}

