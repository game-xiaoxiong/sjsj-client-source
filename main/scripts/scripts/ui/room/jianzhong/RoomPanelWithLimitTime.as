package ui.room.jianzhong
{
   import cfg.Global;
   import control.TimeManage;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.DropShadowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import newFunc.teamHall.TeamHallControl;
   import ui.prompt.PromptControl;
   import ui.room.RoomData;
   import ui.room.RoomPanel;
   import ui.room.RoomPlayerItem;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class RoomPanelWithLimitTime extends RoomPanel
   {
      
      private static const TOTOL_COUNT:int = 15;
      
      private static const AFTER_COUNT:int = 10;
      
      protected var m_textPassName:F_label;
      
      protected var m_textMode:F_label;
      
      protected var m_textRoomId:F_label;
      
      protected var m_textLimit:F_label;
      
      protected var m_textGPLimit:F_label;
      
      protected var m_ad:MovieClip;
      
      private var m_tips:F_itemTip;
      
      private var m_isCounting:Boolean = false;
      
      private var m_countingPlayerId:int;
      
      private var m_txtCountDown:TextField;
      
      private var m_startNum:int = 15;
      
      private var m_countDownFilter:DropShadowFilter;
      
      private var m_curCountPlayerNum:int;
      
      public function RoomPanelWithLimitTime(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override public function set allReady(param1:Boolean) : void
      {
         super.allReady = param1;
         if(param1 && m_isCounting == false)
         {
            startCountDown();
         }
         else if(param1 == false)
         {
            afterCountDown();
         }
         if(m_isCounting)
         {
            if(m_txtCountDown && m_txtCountDown.parent)
            {
               getOwnerPlayerItem().mcPlayer.addChild(m_txtCountDown);
            }
            if(getOwnerPlayerItem().getPlayerItemData().playerData.id != m_countingPlayerId || m_curCountPlayerNum != RoomControl.getInstance().stateData.playerCount)
            {
               startCountDown();
            }
         }
      }
      
      private function getOwnerPlayerItem() : RoomPlayerItem
      {
         for each(var _loc1_:RoomPlayerItem in m_playerArr)
         {
            if(_loc1_.getPlayerItemData() && _loc1_.getPlayerItemData().state == 2)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      private function startCountDown() : void
      {
         var _loc3_:TextField = null;
         var _loc2_:TextFormat = null;
         afterCountDown();
         var _loc1_:RoomPlayerItem = getOwnerPlayerItem();
         if(_loc1_ && RoomControl.getInstance().stateData.playerCount > 1)
         {
            m_countingPlayerId = getOwnerPlayerItem().getPlayerItemData().playerData.id;
            if(m_txtCountDown == null)
            {
               _loc3_ = new TextField();
               _loc2_ = _loc3_.defaultTextFormat;
               _loc2_.bold = true;
               _loc2_.size = 100;
               _loc2_.color = 16776960;
               _loc3_.defaultTextFormat = _loc2_;
               m_txtCountDown = _loc3_;
               m_txtCountDown.x = 45;
               m_txtCountDown.y = 140;
            }
            if(m_countDownFilter == null)
            {
               m_countDownFilter = new DropShadowFilter();
            }
            m_txtCountDown.filters = [m_countDownFilter];
            _loc1_.mcPlayer.addChild(m_txtCountDown);
            m_txtCountDown.text = "";
            TimeManage.getInstance().add(1000,countDown);
            m_curCountPlayerNum = RoomControl.getInstance().stateData.playerCount;
            m_isCounting = true;
         }
      }
      
      private function afterCountDown() : void
      {
         TimeManage.getInstance().remove(countDown);
         m_isCounting = false;
         if(m_txtCountDown && m_txtCountDown.parent)
         {
            m_txtCountDown.parent.removeChild(m_txtCountDown);
         }
         m_startNum = 15;
      }
      
      private function countDown() : void
      {
         m_startNum = m_startNum - 1;
         if(m_startNum < 0)
         {
            afterCountDown();
            if(RoomControl.getInstance().stateData.isRoomOwner)
            {
               RoomControl.getInstance().requestLeaveRoom();
               PromptControl.getInstance().autoDestroyText("你太久没开始被请出了房间");
               this.close();
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("房主因为太久没开始被请出了房间");
            }
         }
         else if(m_startNum < 10)
         {
            m_txtCountDown.text = m_startNum.toString();
         }
      }
      
      override protected function initName() : void
      {
         super.initName();
         this.m_textPassName = new F_label(m_mainView["fla_textPassName"] as TextField);
         this.m_textPassName.textField.mouseEnabled = true;
         this.m_tips = new F_itemTip(this.m_textPassName.textField);
         this.m_tips.tipWidth = 240;
         this.m_tips.tipContent = TeamHallControl.ASSIST_FIGHT_DESC;
         this.m_textMode = new F_label(m_mainView["fla_textMode"] as TextField);
         this.m_textRoomId = new F_label(m_mainView["fla_textRoomId"] as TextField);
         this.m_ad = Global.g_ResourcesManager.getResForDisObj("GPIntroduce_Room_LeftTimes_Mc") as MovieClip;
         m_ad.x = 808;
         m_ad.y = 82;
         this.m_mainView.addChildAt(m_ad,1);
         this.m_textLimit = new F_label(m_ad["fla_textLimit"] as TextField);
         this.m_textGPLimit = new F_label(m_ad["fla_textGPLimit"] as TextField);
      }
      
      override protected function resetRoomData() : void
      {
         super.resetRoomData();
         if(!RoomControl.getInstance().isInRoom && RoomControl.getInstance().nowIsInRoom)
         {
            return;
         }
         var _loc1_:RoomData = RoomControl.getInstance().stateData.roomData;
         abs_resetRoomData(_loc1_);
      }
      
      public function abs_resetRoomData(param1:RoomData) : void
      {
      }
      
      override protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         return abs_checkIfShow(param1);
      }
      
      public function abs_checkIfShow(param1:RoomStateData) : Boolean
      {
         return false;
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
         afterCountDown();
         RoomControl.getInstance().requestEnterPass(RoomControl.getInstance().stateData.roomType);
      }
      
      override public function show() : void
      {
         super.show();
         updateTimes();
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
      
      override public function update() : void
      {
         super.update();
         updateTimes();
      }
      
      override public function hide() : void
      {
         afterCountDown();
         super.hide();
      }
   }
}

