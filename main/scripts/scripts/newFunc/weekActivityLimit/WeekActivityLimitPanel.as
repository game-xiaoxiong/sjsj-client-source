package newFunc.weekActivityLimit
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class WeekActivityLimitPanel extends CommonWindow
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_panel1:SignPanel;
      
      private var m_panel2:LimitBuyPanel;
      
      private var m_panel3:ChallengePanel;
      
      private var m_redPoints1:MovieClip;
      
      private var m_redPoints2:MovieClip;
      
      private var m_redPoints3:MovieClip;
      
      private var m_mcTxt:MovieClip;
      
      public function WeekActivityLimitPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_panel1 = new SignPanel(m_mainView["fla_mcSign"] as MovieClip);
         m_panel2 = new LimitBuyPanel(m_mainView["fla_mcLimitBuy"] as MovieClip);
         m_panel3 = new ChallengePanel(m_mainView["fla_mcChallenge"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage0"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_redPoints1 = m_mainView["fla_mcRedPoint1"];
         m_redPoints2 = m_mainView["fla_mcRedPoint2"];
         m_redPoints3 = m_mainView["fla_mcRedPoint3"];
         m_mcTxt = m_mainView["fla_mcTxt"];
         m_mcTxt.gotoAndStop(1);
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WeekActivityLimit";
         mainViewClass = "WeekActivityLimitPanel";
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
         switch(m_currentPage - 1)
         {
            case 0:
               m_panel1.visible = true;
               m_panel2.visible = false;
               m_panel3.visible = false;
               m_mcTxt.gotoAndStop(1);
               m_panel1.update();
               break;
            case 1:
               m_panel1.visible = false;
               m_panel2.visible = true;
               m_panel3.visible = false;
               m_mcTxt.gotoAndStop(2);
               m_panel2.update();
               break;
            case 2:
               m_panel1.visible = false;
               m_panel2.visible = false;
               m_panel3.visible = true;
               m_mcTxt.gotoAndStop(3);
               m_panel3.update();
         }
         this.updateRedPoints();
      }
      
      public function updateRedPoints() : void
      {
         m_redPoints1.visible = WeekActivityLimitControl.getInstance().m_point1;
         m_redPoints2.visible = WeekActivityLimitControl.getInstance().m_point2;
         m_redPoints3.visible = WeekActivityLimitControl.getInstance().m_point3;
      }
   }
}

