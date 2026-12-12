package debuge.newstoryediter
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   
   public class NewStoryStep
   {
      
      private var m_mcView:MovieClip;
      
      private var m_iStep:int;
      
      private var m_isAction:Boolean = false;
      
      public function NewStoryStep(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initStep();
      }
      
      private function initStep() : void
      {
         m_mcView["fla_txtNum"].mouseEnabled = false;
         m_mcView["fla_btnStep"].addEventListener("click",onClick);
      }
      
      public function setNum(param1:int, param2:Boolean = false) : void
      {
         if(param1 == -1)
         {
            m_mcView.visible = false;
         }
         else
         {
            m_mcView.visible = true;
            m_mcView["fla_txtNum"].text = param1.toString();
            m_iStep = param1;
         }
         m_isAction = param2;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(m_isAction)
         {
            NewStoryEditerControl.getInstance().onUpdateActionContent(m_iStep);
         }
         else
         {
            PromptControl.getInstance().debugText(m_iStep.toString());
            NewStoryEditerControl.getInstance().onUpdateStoryStep(m_iStep);
         }
      }
   }
}

