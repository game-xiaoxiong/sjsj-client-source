package newFunc.hellSevenGod
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   
   public class HellSevsnGodTaskPanel extends CommonWindow
   {
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 1;
      
      private var m_pageSize:int = 5;
      
      private var m_txtPageNum:TextField;
      
      private var m_vecTask:Vector.<HellSevenGodTaskItem>;
      
      public function HellSevsnGodTaskPanel()
      {
         super();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:int = int(HellSeventGodControl.getInstance().taskRewardList.length);
         if(_loc1_ % m_pageSize == 0)
         {
            m_maxPage = _loc1_ / m_pageSize;
         }
         else
         {
            m_maxPage = Math.floor(_loc1_ / m_pageSize) + 1;
         }
         updatePage(m_curPage);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_vecTask = new Vector.<HellSevenGodTaskItem>();
         _loc1_ = 1;
         while(_loc1_ <= m_pageSize)
         {
            m_vecTask.push(new HellSevenGodTaskItem(m_mainView["fla_taskItem" + _loc1_]));
            _loc1_++;
         }
         m_btnPrePage = m_mainView["fla_mcPage"]["fla_btnPageUp"];
         m_btnNextPage = m_mainView["fla_mcPage"]["fla_btnPageDown"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = m_mainView["fla_mcPage"]["fla_textPageNum"];
         m_curPage = 1;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         hasMask = true;
         resourceName = "HellSevenGod";
         mainViewClass = "HellSevenGod_Task_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            updatePage(m_curPage + 1);
         }
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            updatePage(m_curPage - 1);
         }
      }
      
      private function updatePage(param1:int) : void
      {
         var _loc2_:HellSevenGodTaskItem = null;
         var _loc3_:int = 0;
         m_curPage = param1;
         var _loc4_:int = 0;
         _loc3_ = 1;
         while(_loc3_ <= m_pageSize)
         {
            _loc4_ = (m_curPage - 1) * m_pageSize + _loc3_ - 1;
            _loc2_ = m_vecTask[_loc3_ - 1];
            _loc2_.update(HellSeventGodControl.getInstance().taskRewardList[_loc4_]);
            _loc3_++;
         }
         m_txtPageNum.text = m_curPage + "/" + m_maxPage;
      }
   }
}

