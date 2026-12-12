package func.passTitle
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.passTitle.data.PassTitleData;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import wx.events.ItemClickEvent;
   
   public class ShowTitlePanel
   {
      
      private static const ITEM_NUM:int = 6;
      
      private var m_nationBar:F_tabBar;
      
      private var m_content:MovieClip;
      
      private var m_itemList:Array;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 1;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_bagNumLabel:F_label;
      
      private var m_currentPage:int = 1;
      
      private var isShowGroup:Boolean = false;
      
      private var m_mcTage:MovieClip;
      
      private var m_mcShow:MovieClip;
      
      private var m_groupView:PassTitleGroupView;
      
      private var m_btnTage:F_button;
      
      private var m_groupIndex:int = 1;
      
      public function ShowTitlePanel(param1:MovieClip)
      {
         var _loc2_:int = 0;
         super();
         m_content = param1;
         m_nationBar = new F_tabBar();
         m_prePageBtn = new F_button(m_content["fla_btnPrePage"]);
         m_nextPageBtn = new F_button(m_content["fla_btnNextPage"]);
         m_prePageBtn.addEventListener("click",onPrePageBtnClick);
         m_nextPageBtn.addEventListener("click",onNextPageBtnClick);
         m_bagNumLabel = new F_label(m_content["fla_textPageNum"]);
         m_itemList = [];
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            if(m_content["fla_titleItem" + _loc2_])
            {
               m_itemList.push(new PassTitleItem(m_content["fla_titleItem" + _loc2_] as MovieClip,PassTitleData.getShowTitleDataByIndex(_loc2_),2));
            }
            _loc2_++;
         }
         m_mcTage = m_content["fla_mcTage"];
         m_btnTage = new F_button(m_content["fla_btnTage"]);
         m_btnTage.addEventListener("click",onTage);
         m_mcShow = m_content["fla_mcTage"]["fla_mcShow"];
         m_mcShow.gotoAndStop(1);
         m_groupView = new PassTitleGroupView(m_content["fla_mcGroup"] as MovieClip,2);
         m_groupView.setVisible(false);
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function onTage(param1:MouseEvent) : void
      {
         if(!isShowGroup)
         {
            m_groupView.setVisible(true);
            isShowGroup = true;
         }
         else
         {
            m_groupView.setVisible(false);
            isShowGroup = false;
         }
      }
      
      public function CloseTage() : void
      {
         isShowGroup = false;
      }
      
      public function switchTab(param1:int) : void
      {
         if(param1 != m_nationBar.selectIndex)
         {
            this.m_nationBar.setSelectIndexWithoutDispatchEvent(param1);
         }
         refresh();
      }
      
      private function onCountryItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_nationBar.selectIndex;
         m_curPage = 1;
         this.refresh();
      }
      
      private function onPrePageBtnClick(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage -= 1;
            refresh();
         }
      }
      
      private function onNextPageBtnClick(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage += 1;
            refresh();
         }
      }
      
      public function refreshCurPage() : void
      {
         m_curPage = 1;
      }
      
      public function cleanSelect() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            (m_itemList[_loc1_] as PassTitleItem).cleanSelect();
            (m_itemList[_loc1_] as PassTitleItem).removeSelect();
            _loc1_++;
         }
      }
      
      public function refresh() : void
      {
         var _loc2_:PassTitleData = null;
         var _loc5_:int = 0;
         m_groupIndex = PassTitleControl.getInstance().getGroupIndex(2);
         var _loc3_:int = (m_curPage - 1) * 6 + 1;
         var _loc1_:int = m_curPage * 6;
         var _loc4_:int = 0;
         _loc5_ = _loc3_;
         while(_loc5_ <= _loc1_)
         {
            switch(m_groupIndex - 1)
            {
               case 0:
                  _loc2_ = PassTitleData.getShowTitleDataByIndex(_loc5_ - 1);
                  break;
               case 1:
                  _loc2_ = PassTitleData.getShowActivity(_loc5_ - 1);
                  break;
               case 2:
                  _loc2_ = PassTitleData.getShowPk(_loc5_ - 1);
                  break;
               case 3:
                  _loc2_ = PassTitleData.getShowAchieve(_loc5_ - 1);
            }
            if(_loc2_)
            {
               (m_itemList[_loc4_] as PassTitleItem).setShow(true);
               (m_itemList[_loc4_] as PassTitleItem).setData(_loc2_,m_currentPage);
            }
            else
            {
               (m_itemList[_loc4_] as PassTitleItem).setShow(false);
            }
            _loc4_++;
            _loc5_++;
         }
         switch(m_groupIndex - 1)
         {
            case 0:
               m_maxPage = Math.ceil(PassTitleData.getShowTitleDataLength() / 6);
               break;
            case 1:
               m_maxPage = Math.ceil(PassTitleData.getShowActivityLength() / 6);
               break;
            case 2:
               m_maxPage = Math.ceil(PassTitleData.getShowPkLength() / 6);
               break;
            case 3:
               m_maxPage = Math.ceil(PassTitleData.getShowAchieveLength() / 6);
         }
         if(m_maxPage <= 1)
         {
            m_prePageBtn.visible = false;
            m_nextPageBtn.visible = false;
            m_bagNumLabel.visible = false;
         }
         else
         {
            m_prePageBtn.visible = true;
            m_nextPageBtn.visible = true;
            m_bagNumLabel.visible = true;
         }
         this.m_bagNumLabel.text = m_curPage + " / " + m_maxPage;
         m_groupView.refresh();
         m_mcShow.gotoAndStop(PassTitleControl.getInstance().getGroupIndex(2));
      }
   }
}

