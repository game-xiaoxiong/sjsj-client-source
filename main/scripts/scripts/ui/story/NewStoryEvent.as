package ui.story
{
   import event.ParameterEvent;
   
   public class NewStoryEvent extends ParameterEvent
   {
      
      public static const STEP_OVER:String = "STEP_OVER";
      
      public static const STORY_OVER:String = "STORY_OVER";
      
      public static const JUMP_OVER:String = "JUMP_OVER";
      
      public static const SWF_OVER:String = "SWF_OVER";
      
      public function NewStoryEvent(param1:String, param2:* = null, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param2,param3,param4);
      }
   }
}

