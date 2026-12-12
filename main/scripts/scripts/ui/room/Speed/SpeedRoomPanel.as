package ui.room.Speed
{
   import cfg.Global;
   import cfg.constCFG;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.passData.PassData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.room.RoomData;
   import ui.room.RoomPanel;
   import uiComponent.text.F_label;
   
   public class SpeedRoomPanel extends RoomPanel
   {
      
      private var m_textPassName:F_label;
      
      private var m_textMode:F_label;
      
      private var m_textRoomId:F_label;
      
      private var m_ad:MovieClip;
      
      private var m_textLimit:F_label;
      
      private var m_textGPLimit:F_label;
      
      public function SpeedRoomPanel(param1:MovieClip, param2:int)
      {
         super(param1,param2);
         initOther();
      }
      
      public function initOther() : void
      {
         this.m_textPassName = new F_label(m_mainView["fla_textPassName"] as TextField);
         this.m_textMode = new F_label(m_mainView["fla_textMode"] as TextField);
         this.m_textRoomId = new F_label(m_mainView["fla_textRoomId"] as TextField);
         this.m_ad = Global.g_ResourcesManager.getResForDisObj("GPIntroduce_Room_LeftTimes_Mc") as MovieClip;
         m_ad.x = 808;
         m_ad.y = 82;
         this.m_mainView.addChildAt(m_ad,1);
         this.m_textLimit = new F_label(m_ad["fla_textLimit"] as TextField);
         this.m_textGPLimit = new F_label(m_ad["fla_textGPLimit"] as TextField);
         Global.g_LocalEvents.addEventListener("UPDATE_ASSIST_FIGHT_CHANGE",onAssistFightChange);
      }
      
      private function onAssistFightChange(param1:LocalEvent) : void
      {
         var _loc2_:RoomData = RoomControl.getInstance().stateData.roomData;
         if(_loc2_ && _loc2_.type > 0)
         {
            if(AdventureModel.getInstance().getDataById(_loc2_.type))
            {
               this.m_textPassName.text = "兵贵神速(" + RoomControl.getInstance().getAdventureTimesDes(_loc2_.type,true) + ")";
            }
         }
      }
      
      private function updateTimes() : void
      {
         if(m_textLimit == null)
         {
            return;
         }
         var _loc1_:int = RoomControl.getInstance().stateData.roomType;
         var _loc2_:Array = RoomControl.getPassTimeStr(_loc1_);
         m_textLimit.text = _loc2_[0];
         m_textGPLimit.text = _loc2_[1];
      }
      
      override protected function resetRoomData() : void
      {
         var _loc2_:PassData = null;
         super.resetRoomData();
         if(!RoomControl.getInstance().isInRoom && RoomControl.getInstance().nowIsInRoom)
         {
            this.m_textMode.text = "";
            this.m_textPassName.text = "";
            this.m_textRoomId.text = "";
            trace("玩家没有真正进入房间");
            m_btnReady.visible = false;
            m_btnCanelMatch.visible = false;
            m_btnCancelReady.visible = false;
            m_btnStart.visible = false;
            m_mcStartGameDisabled.visible = false;
            m_mcReadyDisabled.visible = false;
            return;
         }
         var _loc3_:RoomData = RoomControl.getInstance().stateData.roomData;
         this.m_textRoomId.text = _loc3_.name;
         var _loc1_:int = RoomControl.getInstance().stateData.roomType;
         if(constCFG.SPEED_COMPETE_ROOM_TYPE.indexOf(_loc1_) > 0)
         {
            _loc2_ = GameData.g_passKeyBox.getValue(_loc1_) as PassData;
            this.m_textMode.text = "极速模式";
            this.m_textPassName.text = _loc2_.name;
         }
         else
         {
            this.m_textMode.text = "兵贵神速";
            this.m_textPassName.text = "兵贵神速(" + RoomControl.getInstance().getAdventureTimesDes(_loc3_.type,true) + ")";
         }
      }
      
      override public function show() : void
      {
         super.show();
         updateTimes();
      }
      
      override public function onGetReady(param1:MouseEvent) : void
      {
         var _loc2_:int = RoomControl.getInstance().stateData.roomType;
         if(!RoomControl.canEnterRoom(_loc2_))
         {
            return;
         }
         super.onGetReady(param1);
      }
      
      override public function onStartGame(param1:MouseEvent) : void
      {
         var _loc2_:int = RoomControl.getInstance().stateData.roomType;
         if(!RoomControl.canEnterRoom(_loc2_))
         {
            return;
         }
         RoomControl.getInstance().requestEnterPass(RoomControl.getInstance().stateData.roomData.type);
      }
      
      override protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         if(param1.panelType == 5)
         {
            return true;
         }
         return false;
      }
      
      override public function update() : void
      {
         super.update();
         updateTimes();
      }
   }
}

