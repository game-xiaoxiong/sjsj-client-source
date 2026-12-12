package ui.room
{
   import cfg.Global;
   import control.TimeManage;
   import control.escapemonster.EscapeMonsterController;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.ButtonLogCfg;
   import data.vip.VipEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.DropShadowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import newFunc.qiHunPass.QiHunPassControl;
   import ui.prompt.PromptControl;
   import ui.room.quickBuy.PassRoomQuickBuy;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.DateManage;
   
   public class PassRoomPanel extends RoomPanel
   {
      
      private static const TOTOL_COUNT:int = 15;
      
      private static const AFTER_COUNT:int = 10;
      
      private var m_textPassName:F_label;
      
      private var m_tips:F_itemTip;
      
      private var m_textMode:F_label;
      
      private var m_textRoomId:F_label;
      
      private var m_GPAd:MovieClip;
      
      private var m_ad:MovieClip;
      
      private var m_textLimit:F_label;
      
      private var m_textGPLimit:F_label;
      
      private var m_goGP:SimpleButton;
      
      private var m_quickBuy:PassRoomQuickBuy;
      
      private var m_isCounting:Boolean = false;
      
      private var m_countingPlayerId:int;
      
      private var m_txtCountDown:TextField;
      
      private var m_startNum:int = 15;
      
      private var m_countDownFilter:DropShadowFilter;
      
      private var m_curCountPlayerNum:int;
      
      public function PassRoomPanel(param1:MovieClip, param2:int)
      {
         super(param1,param2);
         initOther();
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
            if(RoomControl.getInstance().stateData.roomType == 181852 || RoomControl.getInstance().stateData.roomType == 182342 || QiHunPassControl.getInstance().isQiHunPassId(RoomControl.getInstance().stateData.roomType))
            {
               return;
            }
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
      
      public function initOther() : void
      {
         this.m_textPassName = new F_label(m_mainView["fla_textPassName"] as TextField);
         this.m_textPassName.textField.mouseEnabled = true;
         this.m_textMode = new F_label(m_mainView["fla_textMode"] as TextField);
         this.m_textRoomId = new F_label(m_mainView["fla_textRoomId"] as TextField);
         this.m_ad = Global.g_ResourcesManager.getResForDisObj("GPIntroduce_Room_LeftTimes_Mc") as MovieClip;
         m_ad.x = 808;
         m_ad.y = 82;
         this.m_textLimit = new F_label(m_ad["fla_textLimit"] as TextField);
         this.m_textGPLimit = new F_label(m_ad["fla_textGPLimit"] as TextField);
         this.m_mainView.addChildAt(m_ad,1);
         m_ad.visible = false;
         this.m_quickBuy = new PassRoomQuickBuy();
         m_quickBuy.x = 807;
         m_quickBuy.y = 79;
         this.m_mainView.addChildAt(m_quickBuy,1);
         m_GPAd = Global.g_ResourcesManager.getResForDisObj("Fla_GPAd_Mc") as MovieClip;
         m_GPAd.x = 300;
         m_GPAd.y = 78;
         this.m_mainView.addChildAt(m_GPAd,m_mainView.numChildren - 1);
         m_goGP = m_GPAd["fla_btnMSQJ"] as SimpleButton;
         m_goGP.addEventListener("click",onActive);
         m_GPAd.visible = false;
         this.pushMovingObject(m_goGP);
         Global.g_LocalEvents.addEventListener("UPDATE_ASSIST_FIGHT_CHANGE",onAssistFightChange);
      }
      
      private function onAssistFightChange(param1:LocalEvent) : void
      {
         updatePassCount();
      }
      
      private function updatePassCount() : void
      {
         var _loc3_:int = 0;
         var _loc1_:AdventureData = null;
         var _loc2_:int = 0;
         if(RoomControl.getInstance().isInRoom)
         {
            _loc3_ = RoomControl.getInstance().stateData.roomType;
            _loc1_ = AdventureModel.getInstance().getDataById(_loc3_);
            if(_loc1_)
            {
               _loc2_ = int(AdventureModel.getInstance().getLimitCount(_loc3_));
               if(_loc2_ > 0)
               {
                  this.m_textPassName.text = _loc1_.title + "(" + RoomControl.getInstance().getAdventureTimesDes(_loc3_,true) + ")";
               }
            }
         }
      }
      
      private function onActive(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.GainGP_AdventureRoom]));
         Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
      }
      
      override protected function resetRoomData() : void
      {
         var _loc4_:String = null;
         var _loc1_:AdventureData = null;
         var _loc2_:Array = null;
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
         if(RoomControl.getInstance().checkRoomType(_loc3_.type) == 1)
         {
            this.m_textMode.text = "剧情模式";
            this.m_textPassName.text = AdventureModel.getInstance().curTarget.title;
            this.m_GPAd.visible = true;
         }
         else if(RoomControl.getInstance().checkRoomType(_loc3_.type) == 2)
         {
            this.m_textMode.text = "组队模式";
            this.m_textPassName.text = AdventureModel.getInstance().curTarget.title;
            this.m_GPAd.visible = false;
         }
         this.updatePassCount();
         this.m_mcReadyDisabled.tipContent = "";
         this.m_mcStartGameDisabled.tipContent = "";
         if(!RoomControl.getInstance().checkTime(RoomControl.getInstance().stateData.roomType))
         {
            _loc4_ = "开启时间：";
            _loc1_ = AdventureModel.getInstance().getDataById(RoomControl.getInstance().stateData.roomType);
            if(_loc1_)
            {
               for each(_loc2_ in _loc1_.timeList)
               {
                  if(!(int(_loc2_[4]) == 1 && !DateManage.getInstance().isHoliday))
                  {
                     _loc4_ = _loc4_ + _loc2_[0] + ":" + (_loc2_[1] > 9 ? _loc2_[1] : "0" + _loc2_[1]) + "-" + _loc2_[2] + ":" + (_loc2_[3] > 9 ? _loc2_[3] : "0" + _loc2_[3]);
                     _loc4_ = _loc4_ + "  ";
                  }
               }
            }
            m_mcStartGameDisabled.tipContent = _loc4_;
            m_mcReadyDisabled.tipContent = _loc4_;
            switch(RoomControl.getInstance().stateData.state)
            {
               case 0:
                  m_btnReady.visible = false;
                  m_mcReadyDisabled.visible = true;
                  break;
               case 2:
                  m_btnStart.visible = false;
                  m_mcStartGameDisabled.visible = true;
            }
         }
         resetCount();
      }
      
      private function resetCount() : void
      {
         var _loc2_:Array = null;
         var _loc1_:RoomData = RoomControl.getInstance().stateData.roomData;
         if(EscapeMonsterController.isDragonTower(_loc1_.type))
         {
            m_quickBuy.visible = false;
            this.m_ad.visible = true;
            _loc2_ = RoomControl.getPassTimeStr(_loc1_.type);
            m_textLimit.text = _loc2_[0];
            m_textGPLimit.text = _loc2_[1];
         }
         else
         {
            m_quickBuy.visible = true;
            this.m_ad.visible = false;
         }
      }
      
      override public function onStartGame(param1:MouseEvent) : void
      {
         var _result:int;
         var _prompt:PromptMsgBuyFoodAndWood;
         var evt:MouseEvent = param1;
         var _callBack:* = function():void
         {
            RoomControl.getInstance().requestEnterPass(RoomControl.getInstance().stateData.roomData.type);
         };
         var _type:int = RoomControl.getInstance().stateData.roomData.type;
         afterCountDown();
         if(EscapeMonsterController.isDragonTower(_type))
         {
            if(!RoomControl.canEnterRoom(_type))
            {
               return;
            }
         }
         _result = 0;
         if(_result != 0)
         {
            _prompt = new PromptMsgBuyFoodAndWood(AdventureModel.getInstance().curTarget,_callBack);
            PromptWindowControl.getInstance().prompt(_prompt);
         }
         else
         {
            RoomControl.getInstance().requestEnterPass(RoomControl.getInstance().stateData.roomData.type);
         }
      }
      
      override public function onGetReady(param1:MouseEvent) : void
      {
         var _loc2_:int = RoomControl.getInstance().stateData.roomData.type;
         if(EscapeMonsterController.isDragonTower(_loc2_))
         {
            if(!RoomControl.canEnterRoom(_loc2_))
            {
               return;
            }
         }
         super.onGetReady(param1);
      }
      
      override public function show() : void
      {
         super.show();
         this.m_quickBuy.addInit();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.m_quickBuy.removeInit();
         afterCountDown();
         this.clearMemberRelationMark();
      }
      
      override protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         if(param1.panelType == 1)
         {
            return true;
         }
         return false;
      }
   }
}

