package event
{
   public class CustomUIEvent extends ParameterEvent
   {
      
      public static const SET_HOTKEY_CHECK:String = "setHotkeyCheck";
      
      public static const PROGRESS_BAR_MAX:String = "ProgressBarMax";
      
      public static const PROGRESS_BAR_MIN:String = "ProgressBarMin";
      
      public function CustomUIEvent(param1:String, param2:Object = null, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param2,param3,param4);
      }
   }
}

