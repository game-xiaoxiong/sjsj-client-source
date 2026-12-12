package ui.room
{
   import control.compete.CompeteChannelDataControl;
   import control.room.PK2Control;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.PKKingControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_buttonWithTip;
   import uiComponent.button.F_tabBar;
   import uiComponent.tip.F_itemTip;
   import wx.events.ItemClickEvent;
   
   public class CompeteRoomList extends RoomListPanel
   {
      
      private var m_levelBar:F_tabBar;
      
      private var m_tabBarVec:Vector.<F_button>;
      
      private var m_disableMcVec:Vector.<MovieClip>;
      
      private var m_pkKingBtn:F_button;
      
      private var m_roomPaper:Vector.<MovieClip>;
      
      private var m_btnGO:F_buttonWithTip;
      
      public function CompeteRoomList(param1:MovieClip)
      {
         this.m_roomItemType = 2;
         super(param1,"Fla_CompeteRoomList_Mc",["CompeteRoomResource"]);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.layer = 7;
         moveable = false;
      }
      
      override protected function initName() : void
      {
         super.initName();
         initOther();
      }
      
      private function initOther() : void
      {
         var _loc2_:int = 0;
         var _loc1_:F_itemTip = null;
         m_levelBar = new F_tabBar();
         m_tabBarVec = new Vector.<F_button>();
         m_disableMcVec = new Vector.<MovieClip>();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            this.m_tabBarVec.push(new F_button(this.m_mainView["fla_btnLevel" + (_loc2_ + 1)]));
            m_levelBar.pushButton(this.m_tabBarVec[_loc2_]);
            m_disableMcVec.push(this.m_mainView["fla_mcBtnDisable" + (_loc2_ + 1)] as MovieClip);
            _loc1_ = new F_itemTip(m_disableMcVec[_loc2_]);
            _loc1_.tipContent = CompeteChannelDataControl.getInstance().getChannelInfo(_loc2_ + 1);
            if(_loc2_ == 0)
            {
               this.m_tabBarVec[_loc2_].visible = false;
               m_disableMcVec[_loc2_].visible = false;
            }
            _loc2_++;
         }
         m_pkKingBtn = new F_button(m_mainView["fla_btnJueDouWang"]);
         m_pkKingBtn.addEventListener("click",onOpenPKKingPanel);
         m_btnGO = new F_buttonWithTip(m_mainView["fla_btn2V2"]);
         m_btnGO.tipContent = "前往2V2PK";
         m_btnGO.addEventListener("click",onGO2V2);
         m_roomPaper = new Vector.<MovieClip>();
         m_roomPaper.push(m_mainView["fla_mcNewPlayer"]);
         m_roomPaper.push(m_mainView["fla_mcPrimary"]);
         m_roomPaper.push(m_mainView["fla_mcSenior"]);
      }
      
      private function onOpenPKKingPanel(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().stateData.isInRoom)
         {
            PromptControl.getInstance().debugText("已经在房间里面");
            return;
         }
         PKKingControl.getInstance().enterPKKingRoom();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = int(param1.index);
         var _loc3_:int = int(CompeteChannelDataControl.ROOM_TYPE_ARR[_loc2_]);
         RoomControl.getInstance().setRoomType(_loc3_);
         m_pkKingBtn.selected = false;
         _loc4_ = 0;
         while(_loc4_ < m_roomPaper.length)
         {
            if(_loc4_ + 1 == _loc2_)
            {
               m_roomPaper[_loc4_].visible = true;
            }
            else
            {
               m_roomPaper[_loc4_].visible = false;
            }
            _loc4_++;
         }
      }
      
      override public function show() : void
      {
         super.show();
      }
      
      override public function hide() : void
      {
         super.hide();
         m_levelBar.removeEventListener("itemClick",onItemClick);
      }
      
      override protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         if(RoomControl.getInstance().stateData.panelType == 3)
         {
            return true;
         }
         return false;
      }
      
      override protected function resetData() : void
      {
         var _loc1_:int = 0;
         if(this.m_loadCompleted && Boolean(this.isPopUp))
         {
            super.resetData();
            m_levelBar.addEventListener("itemClick",onItemClick);
            _loc1_ = CompeteChannelDataControl.typeToIndex(RoomControl.getInstance().stateData.roomType);
            this.m_levelBar.selectIndex = _loc1_;
            this.showNormal();
         }
      }
      
      override public function onlyShowCreat() : void
      {
         super.onlyShowCreat();
         m_btnQuickEnter.visible = false;
      }
      
      override public function showNormal() : void
      {
         var _loc1_:int = 0;
         super.showNormal();
         m_btnQuickEnter.visible = false;
         _loc1_ = 1;
         while(_loc1_ < 3)
         {
            if(GameData.me.competeLevel < CompeteChannelDataControl.getInstance().getChannelMinLevel(_loc1_ + 1) || GameData.me.competeLevel > CompeteChannelDataControl.getInstance().getChannelMaxLevel(_loc1_ + 1))
            {
               this.m_tabBarVec[_loc1_].visible = false;
               m_disableMcVec[_loc1_].visible = true;
            }
            else
            {
               this.m_tabBarVec[_loc1_].visible = true;
               m_disableMcVec[_loc1_].visible = false;
            }
            _loc1_++;
         }
      }
      
      private function onGO2V2(param1:MouseEvent) : void
      {
         this.closeBtn_clickHandler(param1);
         PK2Control.getInstance().openPK2RoomList();
      }
   }
}

