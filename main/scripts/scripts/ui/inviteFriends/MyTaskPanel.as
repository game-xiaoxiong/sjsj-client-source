package ui.inviteFriends
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   
   public class MyTaskPanel
   {
      
      public static const ITEM_NUM:int = 5;
      
      private var m_mainView:MovieClip;
      
      private var m_vecTask:Vector.<MyTaskItemPanel>;
      
      private var m_prePage:SimpleButton;
      
      private var m_nextPage:SimpleButton;
      
      private var m_numPage:F_label;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      public function MyTaskPanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
      
      private function init() : void
      {
         var _loc2_:int = 0;
         m_vecTask = new Vector.<MyTaskItemPanel>();
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            m_vecTask.push(new MyTaskItemPanel(m_mainView["fla_taskItem" + _loc2_],1,_loc2_ + 1));
            _loc2_++;
         }
         var _loc1_:MovieClip = m_mainView["fla_mcPageOptions"] as MovieClip;
         m_prePage = _loc1_["fla_btnPrePage"] as SimpleButton;
         m_prePage.addEventListener("click",onPrePage);
         m_nextPage = _loc1_["fla_btnNextPage"] as SimpleButton;
         m_nextPage.addEventListener("click",onNextPage);
         m_numPage = new F_label(m_mainView["fla_mcPageOptions"]["fla_txtPageNum"] as TextField);
         m_curPage = 1;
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
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         if(!m_mainView)
         {
            return;
         }
         InviteFriendsControl.getInstance().sortTask();
         var _loc1_:Array = InviteFriendsControl.getInstance().taskRewardList;
         m_maxPage = (InviteFriendsControl.getInstance().taskRewardList.length + 5 - 1) / 5;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _index = (m_curPage - 1) * 5 + _loc2_;
            _loc3_ = InviteFriendsControl.getInstance().taskRewardList[_index];
            m_vecTask[_loc2_].update(_loc3_);
            _loc2_++;
         }
         m_numPage.text = m_curPage + "/" + m_maxPage;
      }
   }
}

