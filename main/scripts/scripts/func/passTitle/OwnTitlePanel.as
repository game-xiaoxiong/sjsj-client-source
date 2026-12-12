package func.passTitle
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.passTitle.data.PassTitleData;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   
   public class OwnTitlePanel
   {
      
      private var m_content:MovieClip;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_bagNumLabel:F_label;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 1;
      
      private var m_itemList:Vector.<PassTitleItem>;
      
      private var m_curSlot:MovieClip;
      
      private var m_viewTab:F_tabBar;
      
      private var isShowGroup:Boolean = false;
      
      private var m_mcTage:MovieClip;
      
      private var m_mcShow:MovieClip;
      
      private var m_groupView:PassTitleGroupView;
      
      private var m_btnTage:F_button;
      
      private var m_groupIndex:int = 1;
      
      public function OwnTitlePanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc2_:PassTitleItem = null;
         var _loc1_:int = 0;
         m_prePageBtn = new F_button(m_content["fla_btnPrePage"]);
         m_nextPageBtn = new F_button(m_content["fla_btnNextPage"]);
         m_prePageBtn.addEventListener("click",onPrePageBtnClick);
         m_nextPageBtn.addEventListener("click",onNextPageBtnClick);
         m_bagNumLabel = new F_label(m_content["fla_textPageNum"]);
         m_viewTab = new F_tabBar();
         m_itemList = new Vector.<PassTitleItem>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            if(m_content["fla_titleItem" + _loc1_])
            {
               m_curSlot = m_content["fla_titleItem" + _loc1_] as MovieClip;
               m_curSlot.buttonMode = true;
               _loc2_ = new PassTitleItem(m_curSlot,PassTitleData.getOwnTitleDataByIndex(_loc1_),1);
               m_itemList.push(_loc2_);
            }
            _loc1_++;
         }
         m_mcTage = m_content["fla_mcTage"];
         m_btnTage = new F_button(m_content["fla_btnTage"]);
         m_btnTage.addEventListener("click",onTage);
         m_mcShow = m_content["fla_mcTage"]["fla_mcShow"];
         m_mcShow.gotoAndStop(1);
         m_groupView = new PassTitleGroupView(m_content["fla_mcGroup"] as MovieClip,1);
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
         m_groupView.setVisible(false);
         isShowGroup = false;
      }
      
      private function onPrePageBtnClick(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage -= 1;
            update();
         }
      }
      
      private function onNextPageBtnClick(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage += 1;
            update();
         }
      }
      
      public function updateSelect() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            (m_itemList[_loc1_] as PassTitleItem).setSelect();
            _loc1_++;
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
            _loc1_++;
         }
      }
      
      public function update() : void
      {
         var _loc2_:PassTitleData = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         m_groupIndex = PassTitleControl.getInstance().getGroupIndex(1);
         var _loc3_:int = (m_curPage - 1) * 6 + 1;
         var _loc1_:int = m_curPage * 6;
         var _loc4_:int = 0;
         _loc5_ = _loc3_;
         while(_loc5_ <= _loc1_)
         {
            switch(m_groupIndex - 1)
            {
               case 0:
                  _loc2_ = PassTitleData.getOwnTitleDataByIndex(_loc5_ - 1);
                  break;
               case 1:
                  _loc2_ = PassTitleData.getOwnActivity(_loc5_ - 1);
                  break;
               case 2:
                  _loc2_ = PassTitleData.getOwnPk(_loc5_ - 1);
                  break;
               case 3:
                  _loc2_ = PassTitleData.getOwnAchieve(_loc5_ - 1);
            }
            if(_loc2_)
            {
               _loc6_ = PassTitleControl.getInstance().getTitleLeftTimeHash(_loc2_.titleId);
               (m_itemList[_loc4_] as PassTitleItem).setShow(true);
               (m_itemList[_loc4_] as PassTitleItem).setData(_loc2_,1,_loc6_);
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
               m_maxPage = Math.ceil(PassTitleData.getOwnTitleDataLength() / 6);
               break;
            case 1:
               m_maxPage = Math.ceil(PassTitleData.getOwnActivityLength() / 6);
               break;
            case 2:
               m_maxPage = Math.ceil(PassTitleData.getOwnPkLength() / 6);
               break;
            case 3:
               m_maxPage = Math.ceil(PassTitleData.getOwnAchieveLength() / 6);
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
         m_mcShow.gotoAndStop(PassTitleControl.getInstance().getGroupIndex(1));
      }
   }
}

