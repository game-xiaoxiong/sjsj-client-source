package ui.social
{
   import cfg.Global;
   import control.ui.SocialControl;
   import data.GameData;
   import data.friendData.FriendRoleData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.masterApprentice.MasterApprenticeApplyData;
   import ui.masterApprentice.MasterApprenticeSend;
   import uiComponent.button.F_button;
   
   public class FriendApplyListPanel extends CommonWindow
   {
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 5;
      
      private var m_gridVec:Vector.<FriendApplyListGrid>;
      
      private var m_recordVec:Vector.<MyApplyRecordGrid>;
      
      private var m_vecTabBtn:Vector.<F_button>;
      
      private var m_tabIndex:int = 0;
      
      private var m_mcApplyList:MovieClip;
      
      private var m_mcMyApply:MovieClip;
      
      private var m_mcFriendRed:MovieClip;
      
      private var m_mcRelationRed:MovieClip;
      
      private var m_list:Array = [];
      
      public function FriendApplyListPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc4_:FriendApplyListGrid = null;
         var _loc2_:int = 0;
         var _loc1_:MyApplyRecordGrid = null;
         _loc2_ = 0;
         _loc2_ = 0;
         super.abs_initChildrenName();
         m_mainView.y = 30;
         m_mainView.x = 113;
         m_mcApplyList = m_mainView["fla_mcApplyList"];
         m_mcMyApply = m_mainView["fla_mcMyApply"];
         m_mcMyApply.visible = false;
         m_gridVec = new Vector.<FriendApplyListGrid>();
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc4_ = new FriendApplyListGrid(_loc2_,m_mcApplyList["fla_mcItem" + _loc2_]);
            m_gridVec.push(_loc4_);
            _loc2_++;
         }
         m_recordVec = new Vector.<MyApplyRecordGrid>();
         _loc2_ = 0;
         while(_loc2_ < 11)
         {
            _loc1_ = new MyApplyRecordGrid(_loc2_,m_mcMyApply["fla_mcItem" + _loc2_]);
            m_recordVec.push(_loc1_);
            _loc2_++;
         }
         var _loc3_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc3_["fla_btnPrePage"];
         m_btnNextPage = _loc3_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc3_["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
         updateApplyList(this.m_list);
         Global.g_LocalEvents.addEventListener("new_list_update",this.refreshApplyList);
         m_mcFriendRed = m_mainView["fla_mcFriendRed"];
         m_mcFriendRed.visible = false;
         m_mcRelationRed = m_mainView["fla_mcRelationRed"];
         m_mcRelationRed.visible = false;
         m_vecTabBtn = new Vector.<F_button>();
         _loc2_ = 1;
         while(_loc2_ < 4)
         {
            m_vecTabBtn.push(new F_button(m_mainView["fla_btnTab" + _loc2_]));
            m_vecTabBtn[_loc2_ - 1].index = _loc2_;
            m_vecTabBtn[_loc2_ - 1].addEventListener("click",OnBtnTabClicked);
            _loc2_++;
         }
         this.switchTab(1);
      }
      
      public function checkFriendApplyRed() : void
      {
         m_mcFriendRed.visible = GameData.g_newList.values() && GameData.g_newList.values().length > 0;
      }
      
      public function checkRelationApplyRed() : void
      {
         m_mcRelationRed.visible = SocialControl.getInstance().relationApplyList.length > 0;
      }
      
      private function OnBtnTabClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         if(this.m_tabIndex != _loc2_.index)
         {
            switchTab(_loc2_.index);
         }
      }
      
      public function switchTab(param1:int) : void
      {
         if(this.m_mainView)
         {
            for each(var _loc2_:F_button in m_vecTabBtn)
            {
               _loc2_.selected = false;
            }
            if(this.m_tabIndex != param1)
            {
               this.m_tabIndex = param1;
               this.refreshView();
               this.m_mcApplyList.visible = this.m_tabIndex != 3;
               this.m_mcMyApply.visible = this.m_tabIndex == 3;
            }
            m_vecTabBtn[this.m_tabIndex - 1].selected = true;
         }
      }
      
      private function refreshApplyList(param1:Event) : void
      {
         this.updateApplyList(GameData.g_newList.values());
         this.checkFriendApplyRed();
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
         var _loc3_:MyApplyRecordGrid = null;
         var _loc5_:int = 0;
         var _loc6_:FriendApplyListGrid = null;
         var _loc1_:FriendRoleData = null;
         _loc5_ = 0;
         _loc6_ = null;
         var _loc4_:MasterApprenticeApplyData = null;
         _loc5_ = 0;
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         if(this.m_tabIndex == 3)
         {
            _loc5_ = 0;
            while(_loc5_ < this.m_pageSize)
            {
               _loc3_ = m_recordVec[_loc5_];
               _loc3_.setData(m_list[_loc5_ + _loc2_]);
               _loc5_++;
            }
         }
         else if(this.m_tabIndex == 1)
         {
            _loc5_ = 0;
            while(_loc5_ < this.m_pageSize)
            {
               _loc6_ = m_gridVec[_loc5_];
               _loc1_ = m_list[_loc5_ + _loc2_];
               _loc6_.setData(_loc1_);
               _loc5_++;
            }
         }
         else if(this.m_tabIndex == 2)
         {
            _loc5_ = 0;
            while(_loc5_ < this.m_pageSize)
            {
               _loc6_ = m_gridVec[_loc5_];
               _loc4_ = m_list[_loc5_ + _loc2_];
               _loc6_.setApplyData(_loc4_);
               _loc5_++;
            }
         }
      }
      
      private function refreshView() : void
      {
         switch(this.m_tabIndex - 1)
         {
            case 0:
               this.updateApplyList(GameData.g_newList.values());
               break;
            case 1:
               MasterApprenticeSend.requestGetRelationApplyList();
               break;
            case 2:
               MasterApprenticeSend.requestGetMyApplyRelationList();
         }
      }
      
      public function updateRelationApplyList(param1:Array) : void
      {
         updateApplyList(param1);
         this.checkRelationApplyRed();
      }
      
      public function updateApplyList(param1:Array) : void
      {
         var _loc2_:int = 0;
         this.m_list = param1;
         if(this.m_mainView)
         {
            _loc2_ = int(m_list.length);
            this.m_maxPage = 0;
            if(_loc2_ % this.m_pageSize == 0)
            {
               this.m_maxPage = _loc2_ / this.m_pageSize;
            }
            else
            {
               this.m_maxPage = int(_loc2_ / this.m_pageSize) + 1;
            }
            if(this.m_maxPage == 0)
            {
               this.m_curPage = 0;
            }
            else
            {
               this.m_curPage = 1;
            }
            this.refreshPage();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Friend_Res";
         mainViewClass = "SJ_FriendApplyList_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         this.m_tabIndex = 0;
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.switchTab(1);
         this.checkFriendApplyRed();
         this.checkRelationApplyRed();
      }
   }
}

