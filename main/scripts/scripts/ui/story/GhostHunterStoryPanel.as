package ui.story
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import uiComponent.button.F_button;
   
   public class GhostHunterStoryPanel extends StoryStepPanel
   {
      
      private var m_mcFirstPage:MovieClip;
      
      private var m_btnNext:F_button;
      
      private var m_isFirstPage:Boolean = true;
      
      public function GhostHunterStoryPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_barType = 2;
         addResourceArr(["ghostHunterStory"]);
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_GhostHunterStory_Mc") as MovieClip;
         m_mcFirstPage = m_mainView["fla_mcFirstPage"] as MovieClip;
         m_btnNext = new F_button(m_mainView["fla_btnNext"] as SimpleButton);
         m_btnNext.addEventListener("click",closeBtn_clickHandler);
         super.createChildren();
      }
      
      override public function windowClose() : void
      {
         if(m_isFirstPage)
         {
            m_isFirstPage = false;
            m_mcFirstPage.visible = false;
         }
         else
         {
            m_isFirstPage = true;
            m_mcFirstPage.visible = true;
            super.windowClose();
         }
      }
   }
}

