package func.handBook.ui.soulLog
{
   import flash.display.SimpleButton;
   import func.handBook.HandBookModule;
   import ui.commonComponent.CommonWindow;
   import uiComponent.tip.F_itemTip;
   import wx.collections.ArrayCollection;
   
   public class WindCloudRecordPanel extends CommonWindow
   {
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_dataProvider:ArrayCollection = new ArrayCollection();
      
      private var m_listPanel:WindCloudListPanel;
      
      public function WindCloudRecordPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = 30;
         this.m_btnHelp = m_mainView["fla_btnHelp"] as SimpleButton;
         this.m_tip = new F_itemTip(m_btnHelp);
         this.m_tip.tipWidth = 320;
         m_tip.tipContent = HandBookModule.getInstance().getSoulSectTips();
         this.m_listPanel = new WindCloudListPanel(m_mainView["fla_mcRewardList"]["fla_mcOutputLayer"],m_mainView["fla_mcRewardList"]["fla_mcScroll"]);
         this.m_listPanel.itemRenderer = new WindCloudRender();
      }
      
      public function refreshView() : void
      {
         var _loc1_:Array = null;
         if(this.m_mainView)
         {
            _loc1_ = HandBookModule.getInstance().windCloudRewardXmlList;
            updateList(_loc1_);
         }
      }
      
      public function updateList(param1:Array) : void
      {
         m_dataProvider.removeAllItem();
         var _loc2_:int = int(param1.length);
         _index = 0;
         while(_index < _loc2_)
         {
            m_dataProvider.addItem(param1[_index]);
            _index = Number(_index) + 1;
         }
         m_listPanel.dataProvider = m_dataProvider;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "HandBookPanel";
         mainViewClass = "Fla_WindCloudRecord_MC";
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
         this.refreshView();
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
      }
   }
}

