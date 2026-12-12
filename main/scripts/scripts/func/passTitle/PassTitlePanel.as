package func.passTitle
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.passTitle.protocal.PassTitleSend;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class PassTitlePanel extends CommonWindow
   {
      
      private var _playerTitle:PlayerPassTitlePanel;
      
      private var m_btnOnPut:F_button;
      
      private var m_btnGetDown:F_button;
      
      private var m_ownTitle:OwnTitlePanel;
      
      private var m_showTitle:ShowTitlePanel;
      
      private var m_overTitle:OverTitlePanel;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int = 1;
      
      private var m_mcSelect:MovieClip;
      
      private var m_btnSave:F_button;
      
      private var m_titleSelectList:Vector.<PassTitleSelectItem>;
      
      private var m_select:MovieClip;
      
      private var m_selectArr:Vector.<MovieClip>;
      
      public function PassTitlePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = -50;
         _playerTitle = new PlayerPassTitlePanel(m_mainView["fla_mcShowPlayer"]);
         _playerTitle.setPlayer(GameData.me);
         m_btnSave = new F_button(m_mainView["fla_btnSave"] as SimpleButton);
         m_btnSave.addEventListener("click",onBtnOnPutClicked);
         m_ownTitle = new OwnTitlePanel(m_mainView["fla_mcOwnTitle"] as MovieClip);
         m_showTitle = new ShowTitlePanel(m_mainView["fla_mcShowTitle"] as MovieClip);
         m_overTitle = new OverTitlePanel(m_mainView["fla_mcOverTitle"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnOwnTitle"] as SimpleButton);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnShowTitle"] as SimpleButton);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnOverTitle"] as SimpleButton);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_mcSelect = m_mainView["fla_mcSelect"] as MovieClip;
         m_titleSelectList = new Vector.<PassTitleSelectItem>();
         m_select = m_mainView["select"] as MovieClip;
         m_selectArr = new Vector.<MovieClip>();
         var _loc1_:int = PassTitleControl.getInstance().selectTitleId;
         _loc2_ = 1;
         while(_loc2_ <= 2)
         {
            m_titleSelectList.push(new PassTitleSelectItem(m_mcSelect["fla_checkBox" + _loc2_] as MovieClip,_loc2_));
            m_selectArr.push(m_select["select" + _loc2_] as MovieClip);
            m_selectArr[_loc2_ - 1].visible = true;
            _loc2_++;
         }
         m_tabBar.selectIndex = m_currentPage;
      }
      
      public function closeTabBarTage(param1:int) : void
      {
         switch(param1 - 1)
         {
            case 0:
               m_ownTitle.CloseTage();
               break;
            case 1:
               m_showTitle.CloseTage();
               break;
            case 2:
               m_overTitle.CloseTage();
         }
      }
      
      public function updateSelectBool(param1:int, param2:Boolean) : void
      {
         m_selectArr[param1 - 1].visible = param2;
      }
      
      public function updateSelect() : void
      {
         m_ownTitle.updateSelect();
      }
      
      private function onBtnGetDownClicked(param1:MouseEvent) : void
      {
         PassTitleSend.requestPutOffTittle(GameData.me.curPassTitle);
         update();
      }
      
      private function onBtnOnPutClicked(param1:MouseEvent) : void
      {
         var _loc3_:int = PassTitleControl.getInstance().pos1;
         var _loc2_:int = PassTitleControl.getInstance().pos2;
         PassTitleSend.requestPutOnTittle(_loc3_,_loc2_);
         update();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "PassTitlePanel";
         mainViewClass = "SJ_PassTitlePanel";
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
      
      override public function hide() : void
      {
         PassTitleControl.getInstance().setDowmState(false);
         super.hide();
      }
      
      public function setPage(param1:int) : void
      {
         if(m_currentPage != param1)
         {
            m_currentPage = param1;
            this.update();
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _playerTitle.setPlayer(GameData.me);
         switch(m_currentPage - 1)
         {
            case 0:
               this.m_ownTitle.visible = true;
               this.m_showTitle.visible = false;
               this.m_overTitle.visible = false;
               this.m_ownTitle.update();
               break;
            case 1:
               this.m_ownTitle.visible = false;
               this.m_showTitle.visible = true;
               this.m_overTitle.visible = false;
               this.m_showTitle.refresh();
               break;
            case 2:
               this.m_ownTitle.visible = false;
               this.m_showTitle.visible = false;
               this.m_overTitle.visible = true;
               this.m_overTitle.update();
         }
         m_ownTitle.cleanSelect();
         m_showTitle.cleanSelect();
         m_overTitle.cleanSelect();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_titleSelectList[_loc1_].update();
            _loc1_++;
         }
      }
      
      public function updateOwnCurPage() : void
      {
         this.m_ownTitle.refreshCurPage();
      }
      
      public function updateShowCurPage() : void
      {
         this.m_showTitle.refreshCurPage();
      }
      
      public function updateOverCurPage() : void
      {
         this.m_overTitle.refreshCurPage();
      }
      
      public function updateWuShuangBgState(param1:Boolean) : void
      {
         _playerTitle.setWuShuangBgState(param1);
      }
   }
}

