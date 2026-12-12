package newFunc.lvBuActivity
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.StarImage.StarImageControl;
   import func.StarImage.StarImageTaskItem;
   import ui.commonComponent.CommonWindow;
   
   public class LvBuActivityTaskPanel extends CommonWindow
   {
      
      private var m_vecStarTask:Vector.<StarImageTaskItem>;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_pageSize:int = 5;
      
      private var m_maxPage:int = 1;
      
      public function LvBuActivityTaskPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_vecStarTask = new Vector.<StarImageTaskItem>();
         _loc1_ = 1;
         while(_loc1_ < 6)
         {
            m_vecStarTask.push(new StarImageTaskItem(m_mainView["fla_mcTaskItem" + _loc1_]));
            _loc1_++;
         }
         m_btnPrePage = m_mainView["fla_mcPage"]["fla_btnPrePage"];
         m_btnNextPage = m_mainView["fla_mcPage"]["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = m_mainView["fla_mcPage"]["fla_textPageNum"];
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            update();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            update();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "LvBuActivity";
         mainViewClass = "LvBuActivityTaskPanel";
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
         var _loc1_:StarImageTaskItem = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         m_maxPage = (StarImageControl.getInstance().taskRewardList.length + m_pageSize - 1) / m_pageSize;
         _loc2_ = 1;
         while(_loc2_ <= m_pageSize)
         {
            _loc3_ = (m_curPage - 1) * m_pageSize + _loc2_ - 1;
            _loc1_ = m_vecStarTask[_loc2_ - 1];
            _loc1_.update(StarImageControl.getInstance().taskRewardList[_loc3_]);
            _loc2_++;
         }
         m_txtPageNum.text = m_curPage + "/" + m_maxPage;
      }
   }
}

