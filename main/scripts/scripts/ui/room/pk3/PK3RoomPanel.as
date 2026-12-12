package ui.room.pk3
{
   import control.compete.CompeteChannelData;
   import control.compete.CompeteChannelDataControl;
   import control.room.PK2Control;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import event.ParameterEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import ui.room.CompeteRoomPanel;
   
   public class PK3RoomPanel extends CompeteRoomPanel
   {
      
      private var m_hasShowSoulLevelNotMatch:Boolean;
      
      public function PK3RoomPanel(param1:MovieClip)
      {
         super(param1);
         m_roomName = "3V3房间";
      }
      
      override protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         if(RoomControl.getInstance().checkCurrentType() == 9)
         {
            return true;
         }
         return false;
      }
      
      override public function hide() : void
      {
         m_hasShowSoulLevelNotMatch = false;
         super.hide();
      }
      
      override protected function requestStartMatch() : void
      {
         if(RoomControl.getInstance().stateData.playerCount < 3)
         {
            PromptControl.getInstance().autoDestroyText("房间需要三个人才能开始游戏");
            return;
         }
         PK2Control.getInstance().checkStartPK2Match();
      }
      
      override protected function requestStopMatch() : void
      {
         PK2Control.getInstance().requestStopPK2Match();
      }
      
      override protected function onClockChangeTime(param1:ParameterEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         if(_loc2_ == 0)
         {
            this.m_pkClock.startCountDown(30);
         }
      }
      
      override protected function setAdvertisementVisible(param1:Boolean) : void
      {
         m_mcAdvVec[2].visible = param1;
      }
      
      override protected function resetState() : void
      {
         super.resetState();
         if(PK3ChannelNormal.checkIsPk3Compete() && !PK3ChannelNormal.checkIsOpen())
         {
            if(!this.isMatching)
            {
               switch(this.state)
               {
                  case 0:
                     m_btnReady.visible = false;
                     m_mcReadyDisabled.visible = true;
                     m_mcReadyDisabled.tipContent = "未到开放时间";
                     break;
                  case 1:
                     m_btnCancelReady.visible = true;
                     break;
                  case 2:
                     m_btnStart.visible = false;
                     m_mcStartGameDisabled.visible = true;
                     m_mcStartGameDisabled.tipContent = "未到开放时间";
               }
            }
         }
         var _loc1_:int = RoomControl.getInstance().stateData.roomType;
         if(!CompeteChannelDataControl.getInstance().curSoulCanEnter(_loc1_))
         {
            if(!this.isMatching)
            {
               this.showSoulLevelMsg();
               m_hasShowSoulLevelNotMatch = true;
            }
         }
      }
      
      private function showSoulLevelMsg() : void
      {
         var _loc2_:int = RoomControl.getInstance().stateData.roomType;
         var _loc1_:CompeteChannelData = CompeteChannelDataControl.getInstance().getChannelData(_loc2_);
         PromptControl.getInstance().autoDestroyText(_loc1_.getSoulLevelDesc());
      }
      
      override public function onStartGame(param1:MouseEvent) : void
      {
         var _loc2_:int = RoomControl.getInstance().stateData.roomType;
         if(!CompeteChannelDataControl.getInstance().curSoulCanEnter(_loc2_))
         {
            showSoulLevelMsg();
         }
         else
         {
            super.onStartGame(param1);
         }
      }
      
      override public function onGetReady(param1:MouseEvent) : void
      {
         var _loc2_:int = RoomControl.getInstance().stateData.roomType;
         if(!CompeteChannelDataControl.getInstance().curSoulCanEnter(_loc2_))
         {
            showSoulLevelMsg();
         }
         else
         {
            super.onGetReady(param1);
         }
      }
   }
}

