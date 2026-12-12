package ui.soul.detailAttr
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import ui.commonComponent.CommonWindow;
   import uiComponent.tip.F_itemTip;
   import wx.collections.ArrayCollection;
   
   public class SoulDetailAttrPanel extends CommonWindow
   {
      
      private var m_dataProvider:ArrayCollection = new ArrayCollection();
      
      private var m_listPanel:DetailAttrListPanel;
      
      private var m_listData:Array;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      public function SoulDetailAttrPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.y = 60;
         m_mainView.x = 235;
         m_btnHelp = m_mainView["fla_btnHelp"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 320;
         m_tip.tipContent = "单一词条属性数值超过一定阈值后，叠加收益会递减";
         initAttrList();
      }
      
      private function initAttrList() : void
      {
         var _loc1_:MovieClip = m_mainView["fla_mcAttr"];
         m_listPanel = new DetailAttrListPanel(_loc1_["fla_mcRewardList"]["fla_mcOutputLayer"],_loc1_["fla_mcRewardList"]["fla_mcScroll"]);
         m_listPanel.visible = true;
         m_listPanel.itemRenderer = new DetailAttrRender();
      }
      
      public function updateAttrList() : void
      {
         var _loc1_:int = 0;
         m_dataProvider.removeAllItem();
         _loc1_ = 0;
         while(_loc1_ < SoulDetailAttrControl.getInstance().totalCount)
         {
            m_dataProvider.addItem(_loc1_);
            _loc1_++;
         }
         m_listPanel.dataProvider = m_dataProvider;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Soul_DetailAttr";
         mainViewClass = "Soul_DetailAttr_Mc";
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
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         updateAttrList();
      }
   }
}

