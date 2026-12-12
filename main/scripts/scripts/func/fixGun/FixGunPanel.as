package func.fixGun
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import uiComponent.tip.F_itemTip;
   import wx.events.ItemClickEvent;
   
   public class FixGunPanel extends CommonWindow
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_fixDrawingPanel:FixGunFixDrawingPanel;
      
      private var m_exchangePanel:FixGunExchangePanel;
      
      private var m_currentPage:int;
      
      private var m_help:F_itemTip;
      
      public function FixGunPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_fixDrawingPanel = new FixGunFixDrawingPanel(m_mainView["fla_mcFixDrawing"] as MovieClip);
         m_exchangePanel = new FixGunExchangePanel(m_mainView["fla_mcExchange"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnCutpage1"] as SimpleButton);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnCutpage2"] as SimpleButton);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_help = new F_itemTip(m_mainView["fla_btnHelp"]);
         m_help.tipWidth = 300;
         m_help.tipContent = "规则说明：\n1、通过【活动大厅】挑战副本可以获得构造图纸残页，使用构造图纸残页可以拼凑出修复图纸的拼图（共16张拼图）\n2、凑齐16张拼图即可打造1个枪魂，在【奖励兑换】界面兑换丰厚奖励\n3、多余的拼图也可以转化为残余魂力，在【奖励兑换】界面兑换丰厚奖励";
         update();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FixGun";
         mainViewClass = "FixGunPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      override protected function updateWhenHide() : void
      {
         FixGunControl.playEff = false;
         super.updateWhenHide();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_fixDrawingPanel.visible = true;
               m_exchangePanel.visible = false;
               break;
            case 1:
               m_fixDrawingPanel.visible = false;
               m_exchangePanel.visible = true;
         }
         if(FixGunControl.playEff == false)
         {
            m_fixDrawingPanel.update();
         }
         m_exchangePanel.update();
      }
      
      public function playStar(param1:int) : void
      {
         m_fixDrawingPanel.starAnimation(param1);
      }
   }
}

