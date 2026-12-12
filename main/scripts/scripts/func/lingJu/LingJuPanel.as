package func.lingJu
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class LingJuPanel extends CommonWindow
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_taskPanel:LingJuTaskPanel;
      
      private var m_bigRewardPanel:LingJuBigRewardPanel;
      
      private var m_currentPage:int;
      
      public function LingJuPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_taskPanel = new LingJuTaskPanel(m_mainView["fla_lingJuTask"] as MovieClip);
         m_bigRewardPanel = new LingJuBigRewardPanel(m_mainView["fla_lingJuBigReward"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "LingJuActivity";
         mainViewClass = "LingJuActivityPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         upCurrent();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         upCurrent();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.upCurrent();
      }
      
      public function upCurrent() : void
      {
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_taskPanel.visible = true;
               m_bigRewardPanel.visible = false;
               break;
            case 1:
               if(LingJuControl.m_bigReward != 1)
               {
                  m_currentPage = 1;
                  this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
                  PromptControl.getInstance().autoDestroyText("领取龙极酒（灵雎）才会开启");
                  return;
               }
               m_tabBar.setButtonEnable(2,true);
               m_taskPanel.visible = false;
               m_bigRewardPanel.visible = true;
         }
         update();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         if(LingJuControl.m_bigReward != 1)
         {
            m_tabBar.setButtonGrey(2,true);
         }
         else
         {
            m_tabBar.setButtonGrey(2,false);
         }
         m_taskPanel.update();
         m_bigRewardPanel.update();
      }
   }
}

