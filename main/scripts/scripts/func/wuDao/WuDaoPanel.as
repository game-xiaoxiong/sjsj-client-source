package func.wuDao
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class WuDaoPanel extends CommonWindow
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_taskPanel:WuDaoTaskPanel;
      
      private var m_exchangePanel:WuDaoExchangePanel;
      
      private var m_currentPage:int;
      
      private var m_txtDate:TextField;
      
      public function WuDaoPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         super.abs_initChildrenName();
         m_taskPanel = new WuDaoTaskPanel(m_mainView["fla_mcTask"] as MovieClip);
         m_exchangePanel = new WuDaoExchangePanel(m_mainView["fla_mcExchange"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_txtDate = m_mainView["fla_txtDate"];
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByEvent("WU_DAO");
         var _loc5_:String = _loc1_["Param1"];
         var _loc4_:Array = _loc5_.split(";");
         _loc2_ = [];
         _loc3_ = [];
         _loc2_ = _loc4_[0].split(",");
         _loc3_ = _loc4_[1].split(",");
         m_txtDate.text = _loc2_[0] + "." + _loc2_[1] + "\n-\n" + _loc3_[0] + "." + _loc3_[1];
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WuDao";
         mainViewClass = "WuDaoPanel";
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
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.update();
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
               m_taskPanel.visible = true;
               m_exchangePanel.visible = false;
               m_taskPanel.update();
               break;
            case 1:
               m_taskPanel.visible = false;
               m_exchangePanel.visible = true;
               m_exchangePanel.update();
         }
      }
   }
}

