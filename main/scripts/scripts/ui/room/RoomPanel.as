package ui.room
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.room.PK2SwitchServerControl;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import data.DataChatMsg;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import newFunc.qiHunPass.QiHunPassControl;
   import ui.mainUI.MainUIContorl;
   import uiComponent.button.F_button;
   import uiComponent.tip.F_itemTip;
   import uiComponent.window.F_window;
   
   public class RoomPanel extends F_window
   {
      
      protected var m_playerNum:int;
      
      protected var m_mcPlayerListNormal:MovieClip;
      
      protected var m_mcPlayerListInvite:MovieClip;
      
      protected var m_playerArr:Array;
      
      private var m_btnInvite:SimpleButton;
      
      private var m_mcDisInvite:MovieClip;
      
      protected var m_btnReady:SimpleButton;
      
      protected var m_btnCanelMatch:SimpleButton;
      
      protected var m_btnCancelReady:SimpleButton;
      
      protected var m_btnStart:SimpleButton;
      
      protected var m_mcStartGameDisabled:F_itemTip;
      
      protected var m_mcReadyDisabled:F_itemTip;
      
      public var m_relationMarkData:Array;
      
      protected var m_btnClose:F_button;
      
      public function RoomPanel(param1:MovieClip, param2:int)
      {
         this.m_playerNum = param2;
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.isExclusive = true;
         exclusiveType = 2;
         this.moveable = false;
         this.layer = 4;
         this.closeByEsc = false;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.initName();
         this.addAllEventListener();
         this.resetData();
      }
      
      protected function initName() : void
      {
         var _loc1_:int = 0;
         m_mcPlayerListNormal = m_mainView["fla_mcPlayerListSingle"];
         m_mcPlayerListNormal.visible = true;
         m_playerArr = [];
         _loc1_ = 0;
         while(_loc1_ < this.m_playerNum)
         {
            m_playerArr.push(new RoomPlayerItem(m_mcPlayerListNormal["fla_mcPlayer" + _loc1_],_loc1_ + 1));
            _loc1_++;
         }
         trace("m_playerArr",m_playerArr);
         m_btnInvite = m_mainView.fla_btnInvite;
         m_btnInvite.visible = false;
         m_mcDisInvite = m_mainView.fla_mcDisInvite;
         m_mcDisInvite.visible = false;
         m_btnReady = m_mainView.fla_btnReady;
         this.pushMovingObject(m_btnReady);
         m_btnReady.visible = false;
         m_btnCanelMatch = m_mainView.fla_btnCanelMatch;
         m_btnCanelMatch.visible = false;
         m_btnCancelReady = m_mainView.fla_btnCancelReady;
         m_btnCancelReady.visible = false;
         m_btnStart = m_mainView.fla_btnStart;
         this.pushMovingObject(m_btnStart);
         m_btnStart.visible = false;
         m_mcStartGameDisabled = new F_itemTip(m_mainView["fla_mcStartGameDisabled"] as MovieClip);
         m_mcStartGameDisabled.visible = false;
         m_mcStartGameDisabled.tipContent = "";
         m_mcReadyDisabled = new F_itemTip(m_mainView["fla_mcReadyDisabled"] as MovieClip);
         m_mcReadyDisabled.visible = false;
      }
      
      protected function addAllEventListener() : void
      {
         this.m_btnStart.addEventListener("click",onStartGame);
         this.m_btnReady.addEventListener("click",onGetReady);
         this.m_btnCancelReady.addEventListener("click",onCancelReady);
         this.m_btnCanelMatch.addEventListener("click",onCancelMatch);
         Global.g_LocalEvents.addEventListener("TEAM_MEMBER_RELATION_UPDATE",onMemberRelationUpdate);
      }
      
      protected function removeAllEventListener() : void
      {
         this.m_btnStart.removeEventListener("click",onStartGame);
         this.m_btnReady.removeEventListener("click",onGetReady);
         this.m_btnCancelReady.removeEventListener("click",onCancelReady);
         this.m_btnCanelMatch.removeEventListener("click",onCancelMatch);
         Global.g_LocalEvents.removeEventListener("TEAM_MEMBER_RELATION_UPDATE",onMemberRelationUpdate);
      }
      
      private function onMemberRelationUpdate(param1:LocalEvent) : void
      {
         m_relationMarkData = param1.Parameter as Array;
         refreshMemberRelationMark();
      }
      
      private function refreshMemberRelationMark() : void
      {
         var _loc1_:* = null;
         var _loc2_:int = 0;
         if(this.m_relationMarkData)
         {
            _loc2_ = 0;
            while(_loc2_ < this.m_playerNum)
            {
               if(_loc2_ < this.m_playerArr.length)
               {
                  (this.m_playerArr[_loc2_] as RoomPlayerItem).refreshRelationMark(m_relationMarkData);
               }
               _loc2_++;
            }
         }
      }
      
      public function onStartGame(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().isRoomOwner)
         {
            RoomControl.getInstance().requestStartMatch();
         }
      }
      
      public function onCancelMatch(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().isRoomOwner)
         {
            RoomControl.getInstance().requestStopMatch();
         }
      }
      
      public function onGetReady(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().checkCanEnter(RoomControl.getInstance().stateData.roomType))
         {
            if(RoomControl.getInstance().stateData.state == 0)
            {
               if(RoomControl.getInstance().stateData.state == 0)
               {
                  RoomControl.getInstance().requestChangeReadyState(1);
               }
            }
         }
      }
      
      private function onGo() : void
      {
         if(RoomControl.getInstance().stateData.state == 0)
         {
            RoomControl.getInstance().requestChangeReadyState(1);
         }
      }
      
      public function onCancelReady(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().stateData.state == 1)
         {
            RoomControl.getInstance().requestChangeReadyState(0);
         }
      }
      
      override public function show() : void
      {
         super.show();
         this.addAllEventListener();
         MainUIContorl.getInstance().selectIndex = 2;
      }
      
      public function close() : void
      {
         this.hide();
         this.removeAllEventListener();
         clearMemberRelationMark();
         m_relationMarkData = [];
      }
      
      public function clearMemberRelationMark() : void
      {
         var _loc1_:* = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_playerNum)
         {
            if(_loc2_ < this.m_playerArr.length)
            {
               (this.m_playerArr[_loc2_] as RoomPlayerItem).clearMemberRelationMark();
            }
            _loc2_++;
         }
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().checkShouldSwitchLine())
         {
            if(PK2SwitchServerControl.getInstance().isPK2Switch)
            {
               return;
            }
         }
         RoomControl.getInstance().requestLeaveRoom();
      }
      
      public function checkIsAllReady() : void
      {
         this.allReady = RoomControl.getInstance().isAllReady;
      }
      
      protected function get isMatching() : Boolean
      {
         return RoomControl.getInstance().stateData.isStartMatch;
      }
      
      protected function get state() : int
      {
         return RoomControl.getInstance().stateData.state;
      }
      
      public function set allReady(param1:Boolean) : void
      {
         if(!RoomControl.getInstance().isRoomOwner)
         {
            return;
         }
         if(this.isMatching)
         {
            return;
         }
         if(param1)
         {
            this.m_btnStart.visible = true;
            this.m_mcStartGameDisabled.visible = false;
         }
         else
         {
            this.m_mcStartGameDisabled.visible = true;
            this.m_btnStart.visible = false;
         }
      }
      
      private function startCountDown() : void
      {
      }
      
      protected function resetState() : void
      {
         m_btnCanelMatch.visible = false;
         m_btnCancelReady.visible = false;
         m_btnStart.visible = false;
         m_btnReady.visible = false;
         this.m_mcReadyDisabled.visible = false;
         this.m_mcStartGameDisabled.visible = false;
         this.m_btnCanelMatch.visible = false;
         if(!this.isMatching)
         {
            switch(this.state)
            {
               case 0:
                  m_btnReady.visible = true;
                  break;
               case 1:
                  m_btnCancelReady.visible = true;
                  break;
               case 2:
                  m_btnStart.visible = true;
            }
         }
         else if(this.isMatching)
         {
            switch(this.state)
            {
               case 0:
               case 1:
                  break;
               case 2:
                  m_btnCanelMatch.visible = true;
            }
         }
         checkIsAllReady();
      }
      
      public function update() : void
      {
         if(RoomControl.getInstance().stateData.roomType == 181852 || RoomControl.getInstance().stateData.roomType == 182342 || QiHunPassControl.getInstance().isQiHunPassId(RoomControl.getInstance().stateData.roomType))
         {
            trace(RoomControl.getInstance().stateData.roomType + "副本不进入组队页面  RoomPanel");
            return;
         }
         var _loc1_:RoomStateData = RoomControl.getInstance().stateData;
         if((_loc1_.isInBattle || _loc1_.isHideAll || !_loc1_.isRoomOpen) && !staticCFG.isCommonArea())
         {
            if(this.isPopUp)
            {
               this.hide();
            }
         }
         else if(!_loc1_.nowIsInRoom)
         {
            if(this.isPopUp)
            {
               this.hide();
            }
         }
         else if(this.checkIfShow(_loc1_))
         {
            if(!this.isPopUp)
            {
               this.show();
            }
            this.resetData();
         }
         else if(this.isPopUp)
         {
            this.hide();
         }
      }
      
      protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         return false;
      }
      
      protected function resetData() : void
      {
         var _loc1_:int = 0;
         if(!this.m_loadCompleted || !this.isPopUp)
         {
            return;
         }
         this.resetState();
         _loc1_ = 0;
         while(_loc1_ < this.m_playerNum)
         {
            if(_loc1_ < this.m_playerArr.length)
            {
               (this.m_playerArr[_loc1_] as RoomPlayerItem).refresh();
            }
            _loc1_++;
         }
         this.resetRoomData();
         this.refreshMemberRelationMark();
      }
      
      protected function resetRoomData() : void
      {
      }
      
      public function addChatMsgToPlayer(param1:int, param2:DataChatMsg) : void
      {
         var _loc3_:RoomPlayerItem = null;
         for each(_loc3_ in this.m_playerArr)
         {
            _loc3_.addPlayerChat(param1,param2);
         }
      }
   }
}

