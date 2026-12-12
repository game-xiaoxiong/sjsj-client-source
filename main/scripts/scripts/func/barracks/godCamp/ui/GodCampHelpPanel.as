package func.barracks.godCamp.ui
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonPageControl;
   import ui.commonComponent.CommonSubUI;
   
   public class GodCampHelpPanel extends GodCampBasePanel
   {
      
      private var m_pageControl:CommonPageControl;
      
      private var m_mcExplain:CommonSubUI;
      
      public function GodCampHelpPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_pageControl = new CommonPageControl(m_mainView["fla_mcExplain"],this,0);
         m_mcExplain = new CommonSubUI(m_mainView["fla_mcExplain"]["fla_mcTxt"],this,1);
         m_pageControl.dataLength = (m_mcExplain.content as MovieClip).totalFrames;
         m_pageControl.pushPageItem(m_mcExplain);
         m_mcExplain.resetAbsUpdate = updatePage;
         m_pageControl.abs_update();
      }
      
      private function updatePage() : void
      {
         (m_mcExplain.content as MovieClip).gotoAndStop(m_mcExplain.cfgIndex);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GodCamp";
         mainViewClass = "GodCamp_Help_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

