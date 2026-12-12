package func.sportGameThird.ui.subPage
{
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportGameScoreData;
   import func.sportGameThird.ui.subPage.render.SportGameSeeOtherItem;
   import func.sportGameThird.ui.subPage.render.SportGameSeeOtherScroll;
   import ui.commonComponent.CommonWindow;
   import wx.collections.ArrayCollection;
   import wx.events.ItemClickEvent;
   
   public class SportGameSeeOtherPanel extends CommonWindow
   {
      
      private var m_panel:SportGameSeeOtherScroll;
      
      private var m_itemList:Vector.<SportGameScoreData>;
      
      private var m_dataProvider:ArrayCollection;
      
      private var m_isDataChanged:Boolean;
      
      private var m_itemVec:Vector.<SportGameSeeOtherItem>;
      
      public function SportGameSeeOtherPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = 203;
         m_mainView.y = 5;
         m_itemVec = new Vector.<SportGameSeeOtherItem>();
         _loc1_ = 0;
         while(_loc1_ < 9)
         {
            m_itemVec.push(new SportGameSeeOtherItem(m_mainView["fla_mcItem" + _loc1_],_loc1_ + 1));
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SportGameThirdSelf";
         mainViewClass = "SportGameThirdSelf_SeeOther_Mc";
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
      
      private function onRenderClickHandler(param1:ItemClickEvent) : void
      {
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Array = SportGameThirdControl.getInstance().m_exchList;
         _loc3_ = 0;
         while(_loc3_ < 9)
         {
            m_itemVec[_loc3_].update(_loc1_[_loc3_]);
            _loc3_++;
         }
      }
   }
}

