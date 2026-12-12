package func.theRevenant.share
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.theRevenant.TheRevenantControl;
   import func.theRevenant.TheRevenantSend;
   import ui.commonComponent.CommonWindow;
   
   public class TheRevenantShare extends CommonWindow
   {
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 9;
      
      private var m_itemList:Vector.<TheRevenantShareItem>;
      
      private var m_btnShare:SimpleButton;
      
      private var m_list:Array;
      
      public function TheRevenantShare()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_curPage = 1;
         var _loc2_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc2_["fla_btnPrePage"];
         m_btnNextPage = _loc2_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc2_["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
         m_btnShare = m_mainView["fla_btnShare"];
         m_btnShare.addEventListener("click",onShare);
         m_itemList = new Vector.<TheRevenantShareItem>();
         _loc1_ = 0;
         while(_loc1_ < m_pageSize)
         {
            m_itemList.push(new TheRevenantShareItem(m_mainView["fla_mcItem" + _loc1_],_loc1_ + 1));
            _loc1_++;
         }
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_list = TheRevenantControl.getInstance().m_friendList;
         var _loc1_:int = int(m_list.length);
         this.m_maxPage = 0;
         if(_loc1_ % this.m_pageSize == 0)
         {
            this.m_maxPage = _loc1_ / this.m_pageSize;
         }
         else
         {
            this.m_maxPage = int(_loc1_ / this.m_pageSize) + 1;
         }
         if(this.m_maxPage == 0)
         {
            this.m_curPage = 0;
         }
         this.refreshPage();
      }
      
      private function onShare(param1:MouseEvent) : void
      {
         var _loc2_:int = TheRevenantControl.getInstance()._selectId;
         TheRevenantSend.requestShareBoss(_loc2_);
      }
      
      private function refreshView() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Object = null;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            _loc1_ = m_list[_loc3_ + _loc2_];
            m_itemList[_loc3_].update(_loc1_);
            _loc3_++;
         }
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(this.m_curPage > 1)
         {
            this.m_curPage--;
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(this.m_curPage < this.m_maxPage)
         {
            this.m_curPage++;
            refreshPage();
         }
      }
      
      public function refreshPage() : void
      {
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
         this.refreshView();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TheRevenantPanel";
         mainViewClass = "SJ_TheRevenantPanel_Share";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         TheRevenantControl.getInstance()._selectId = 0;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

