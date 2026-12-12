package func.chaosDemo
{
   import func.chaosDemo.rewardScroll.CDData;
   import func.chaosDemo.rewardScroll.CDRender;
   import func.chaosDemo.rewardScroll.CDScrollPanel;
   import ui.commonComponent.CommonWindow;
   import wx.collections.ArrayCollection;
   
   public class CDChanllengRewardPanel extends CommonWindow
   {
      
      private var m_dataProvider:ArrayCollection;
      
      private var m_isDataChanged:Boolean;
      
      private var m_List:Vector.<CDData>;
      
      private var m_panel:CDScrollPanel;
      
      public function CDChanllengRewardPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_panel = new CDScrollPanel(m_mainView["fla_mcOutputLayer"],m_mainView["fla_mcScroll"]);
         m_panel.visible = true;
         m_panel.itemRenderer = new CDRender();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         ChaosDemoControl.getInstance().updateCDItemData();
         m_List = ChaosDemoControl.getInstance().m_cdItemList;
         if(!m_List)
         {
            return;
         }
         var _loc2_:ArrayCollection = new ArrayCollection();
         _loc1_ = 0;
         while(_loc1_ < m_List.length)
         {
            _loc2_.addItem(m_List[_loc1_]);
            _loc1_++;
         }
         m_panel.dataProvider = _loc2_;
         m_isDataChanged = true;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ChaosDemoPanel";
         mainViewClass = "SJ_ChaosDemo_ChallengReward";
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
   }
}

