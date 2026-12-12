package ui.story
{
   import flash.display.MovieClip;
   import uiComponent.window.F_window;
   
   public class StoryStepPanel extends F_window
   {
      
      public function StoryStepPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public static function createPanel(param1:int) : StoryStepPanel
      {
         var _loc2_:StoryStepPanel = null;
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = new GhostHunterStoryPanel();
               break;
            default:
               _loc2_ = new GhostHunterStoryPanel();
         }
         return _loc2_;
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         this.dispatchEvent(new NewStoryEvent("SWF_OVER"));
      }
   }
}

