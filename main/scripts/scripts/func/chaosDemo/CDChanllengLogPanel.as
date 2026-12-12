package func.chaosDemo
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.chaosDemo.logScroll.logData;
   import func.chaosDemo.logScroll.logRender;
   import func.chaosDemo.logScroll.logScrollPanel;
   import ui.commonComponent.CommonWindow;
   import wx.collections.ArrayCollection;
   
   public class CDChanllengLogPanel extends CommonWindow
   {
      
      private var m_dataProvider:ArrayCollection;
      
      private var m_isDataChanged:Boolean;
      
      private var m_List:Vector.<logData>;
      
      private var m_panel:logScrollPanel;
      
      private var m_mcOutputLayer:MovieClip;
      
      private var m_mcScroll:MovieClip;
      
      private var m_txtSelfDmg:TextField;
      
      private var m_mcNoLog:MovieClip;
      
      public function CDChanllengLogPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcOutputLayer = m_mainView["fla_mcOutputLayer"];
         m_mcScroll = m_mainView["fla_mcScroll"];
         m_panel = new logScrollPanel(m_mcOutputLayer,m_mcScroll);
         m_panel.visible = true;
         m_panel.itemRenderer = new logRender();
         m_txtSelfDmg = m_mainView["fla_txtTotalSelfDmg"];
         m_txtSelfDmg.text = "0";
         m_mcNoLog = m_mainView["fla_mcNoLog"];
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_txtSelfDmg.text = "今日个人有效累计伤害:" + ChaosDemoControl.getInstance().m_totalSelfDmgToday;
         m_mcNoLog.visible = ChaosDemoControl.getInstance().m_logList.length <= 0;
         ChaosDemoControl.getInstance().updateLogItemData();
         m_List = ChaosDemoControl.getInstance().m_logItemList;
         var _loc3_:Boolean = m_List != null && m_List.length > 0;
         m_mcOutputLayer.visible = _loc3_;
         m_mcScroll.visible = _loc3_;
         if(!_loc3_)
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
         mainViewClass = "SJ_ChaosDemo_Log";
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

