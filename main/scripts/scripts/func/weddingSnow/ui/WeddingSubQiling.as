package func.weddingSnow.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonPageControl;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class WeddingSubQiling extends CommonSubUI
   {
      
      private var m_pageControl:CommonPageControl;
      
      private var m_mc:CommonSubUI;
      
      public function WeddingSubQiling(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_pageControl = new CommonPageControl(m_content,m_parentPanel,0);
         m_mc = new CommonSubUI(m_content["fla_mcShit"],m_parentPanel,0);
         m_mc.resetAbsUpdate = updateShit;
         m_pageControl.pushPageItem(m_mc);
      }
      
      private function updateShit() : void
      {
         (m_mc.content as MovieClip).gotoAndStop(m_mc.cfgIndex);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         m_pageControl.dataLength = 3;
         m_pageControl.abs_update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
   }
}

