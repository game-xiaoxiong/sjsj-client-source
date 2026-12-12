package ui.room
{
   import control.compete.CompeteChannelDataControl;
   import control.compete.CompeteModule;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import data.GameData;
   import event.ParameterEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.profile.PKClock;
   import ui.prompt.PromptControl;
   import ui.room.pkInvite.PKAudiencePanel;
   import uiComponent.text.F_label;
   
   public class CompeteRoomPanel extends RoomPanel
   {
      
      private static const ROOM_NUM:int = 3;
      
      private var m_textPassName:F_label;
      
      private var m_textMode:F_label;
      
      private var m_textRoomId:F_label;
      
      protected var m_pkClock:PKClock;
      
      protected var m_mcAdvVec:Vector.<MovieClip>;
      
      protected var m_audiencePanel:PKAudiencePanel;
      
      protected var m_roomName:String = "竞技房间";
      
      public function CompeteRoomPanel(param1:MovieClip)
      {
         super(param1,3);
      }
      
      override protected function initName() : void
      {
         var _loc1_:int = 0;
         super.initName();
         m_audiencePanel = new PKAudiencePanel(m_mainView["fla_mcPlayerAudience"],null,0);
         m_audiencePanel.visible = false;
         m_mcPlayerListInvite = m_mainView["fla_mcPlayerListInvite"];
         m_mcPlayerListInvite.visible = false;
         m_mcAdvVec = new Vector.<MovieClip>();
         this.m_textPassName = new F_label(m_mainView["fla_textPassName"] as TextField);
         this.m_textMode = new F_label(m_mainView["fla_textMode"] as TextField);
         this.m_textRoomId = new F_label(m_mainView["fla_textRoomId"] as TextField);
         m_pkClock = new PKClock(this.m_mainView["fla_mcClock"] as MovieClip);
         m_pkClock.visible = false;
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_mcAdvVec.push(this.m_mainView["fla_mcAdvertisement" + _loc1_] as MovieClip);
            m_mcAdvVec[_loc1_ - 1].visible = false;
            _loc1_++;
         }
      }
      
      override protected function resetRoomData() : void
      {
         super.resetRoomData();
         var _loc2_:RoomData = RoomControl.getInstance().stateData.roomData;
         var _loc1_:int = RoomControl.getInstance().stateData.roomType - 1;
         if(_loc1_ >= 0 && _loc1_ < CompeteChannelDataControl.MODE_NAME.length)
         {
            this.m_textRoomId.text = CompeteChannelDataControl.MODE_NAME[_loc1_] as String;
         }
         else
         {
            this.m_textRoomId.text = "";
            if(_loc1_ == 49)
            {
               this.m_textRoomId.text = "50级场";
            }
            if(_loc1_ == 50)
            {
               this.m_textRoomId.text = "100级场";
            }
         }
         this.m_textMode.text = m_roomName;
         if(RoomControl.getInstance().checkInWheelRoom())
         {
            this.m_textMode.text = "三军约战";
         }
         if(RoomControl.getInstance().checkInRoomType(54))
         {
            this.m_textMode.text = "公平约战";
         }
         this.m_textPassName.text = _loc2_.name;
      }
      
      override public function onStartGame(param1:MouseEvent) : void
      {
         if(!CompeteModule.getInstance().isPKOpen)
         {
            CompeteModule.getInstance().announcePKOpen();
            return;
         }
         var _loc2_:int = RoomControl.getInstance().stateData.roomType;
         if(this.state == 2)
         {
            if(GameData.me.competeLevel < CompeteChannelDataControl.getInstance().getChannelMinLevel(_loc2_) || GameData.me.competeLevel > CompeteChannelDataControl.getInstance().getChannelMaxLevel(_loc2_))
            {
               PromptControl.getInstance().autoDestroyText("你当前的武魂等等级不符合要求，不能开始游戏！");
            }
            else
            {
               this.requestStartMatch();
            }
         }
      }
      
      protected function requestStartMatch() : void
      {
         RoomControl.getInstance().requestStartMatch();
      }
      
      override public function onCancelMatch(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().isRoomOwner)
         {
            this.requestStopMatch();
         }
      }
      
      protected function requestStopMatch() : void
      {
         RoomControl.getInstance().requestStopMatch();
      }
      
      override protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         if(RoomControl.getInstance().checkCurrentType() == 3)
         {
            return true;
         }
         return false;
      }
      
      override protected function resetState() : void
      {
         super.resetState();
         if(!RoomControl.getInstance().isInRoom && RoomControl.getInstance().nowIsInRoom)
         {
            trace("玩家没有真正进入房间");
            m_btnReady.visible = false;
            m_btnCanelMatch.visible = false;
            m_btnCancelReady.visible = false;
            m_btnStart.visible = false;
            m_mcStartGameDisabled.visible = false;
            m_mcReadyDisabled.visible = false;
            return;
         }
         trace("玩家已经真正进入房间");
         if(this.isMatching)
         {
            m_pkClock.visible = true;
            this.setAdvertisementVisible(false);
         }
         else
         {
            m_pkClock.visible = false;
            this.setAdvertisementVisible(true);
            m_pkClock.stopCountDown();
            m_pkClock.removeEventListener("CHANGE_TIME",onClockChangeTime);
         }
      }
      
      protected function setAdvertisementVisible(param1:Boolean) : void
      {
         m_mcAdvVec[0].visible = param1;
      }
      
      public function countDown(param1:int = 30) : void
      {
         this.m_pkClock.startCountDown(param1);
         m_pkClock.addEventListener("CHANGE_TIME",onClockChangeTime);
      }
      
      protected function onClockChangeTime(param1:ParameterEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         if(_loc2_ == 0 || _loc2_ == 1)
         {
            RoomControl.getInstance().stateData.clockRequestStopMatch = true;
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         if(m_pkClock != null)
         {
            this.m_pkClock.stopCountDown();
         }
      }
   }
}

