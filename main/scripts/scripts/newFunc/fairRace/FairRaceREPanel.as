package newFunc.fairRace
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import wx.events.ItemClickEvent;
   
   public class FairRaceREPanel extends CommonWindow
   {
      
      private var m_currentPage:int;
      
      private var m_pointsTxt:F_label;
      
      private var m_roundTxt:F_label;
      
      private var m_roundScoreTxt:F_label;
      
      private var m_txtDesc:F_label;
      
      private var m_page1Panel:FairRaceRewardPanel;
      
      private var m_page2Panel:FairRaceShopPanel;
      
      private var m_tabBar:F_tabBar;
      
      public function FairRaceREPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_pointsTxt = new F_label(m_mainView["fla_txtPoints"]);
         m_roundTxt = new F_label(m_mainView["fla_txRound"]);
         m_roundScoreTxt = new F_label(m_mainView["fla_txtRoundScore"]);
         m_page1Panel = new FairRaceRewardPanel(m_mainView["fla_mcRace"] as MovieClip);
         m_page2Panel = new FairRaceShopPanel(m_mainView["fla_mcExchange"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnReward"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnExchange"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_txtDesc = new F_label(m_mainView["fla_txtDesc"] as TextField);
         this.m_txtDesc.text = "提示:每局战斗结束后，满足条件的奖励会自动发放";
         m_txtDesc.visible = false;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FairCompetition";
         mainViewClass = "SJ_FairCompetition_NormalReward";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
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
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         m_pointsTxt.text = FairRaceControl.getInstance().scoreExchange.toString();
         m_roundTxt.text = FairRaceControl.getInstance().round + "/10";
         m_roundScoreTxt.text = FairRaceControl.getInstance().roundScore;
         switch(m_currentPage - 1)
         {
            case 0:
               m_page1Panel.visible = true;
               m_page2Panel.visible = false;
               break;
            case 1:
               m_page1Panel.visible = false;
               m_page2Panel.visible = true;
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.update();
      }
      
      public function updateData() : void
      {
         m_page1Panel.update();
      }
      
      public function updateShop() : void
      {
         m_page2Panel.update();
      }
   }
}

