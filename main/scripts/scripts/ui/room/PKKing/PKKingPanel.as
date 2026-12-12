package ui.room.PKKing
{
   import cfg.Global;
   import control.compete.CompeteChannelDataControl;
   import control.data.DataSoulAvatarControl;
   import control.data.PKKingDanData;
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import cookie.CacheData;
   import data.GameData;
   import data.SoulAvatarData;
   import event.LocalEvent;
   import event.ParameterEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.PKKing.Send;
   import net.protocol.room.Send;
   import render.role.PlayerFashion;
   import ui.commonComponent.CommonWindow;
   import ui.mainUI.MainUIContorl;
   import ui.pkkingevaluate.PKKingEvaluateControl;
   import ui.profile.PKClock;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.ui.PKKingSoulGroup;
   import ui.room.PKKingDan;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class PKKingPanel extends CommonWindow
   {
      
      private var m_pkModeTab:F_tabBar;
      
      private var m_headHoder:MovieClip;
      
      private var m_soulBitmap:ResetBitmap;
      
      private var m_playerHoder:MovieClip;
      
      private var m_playerFashion:PlayerFashion;
      
      private var m_lookRulesBtn:F_button;
      
      private var m_startGameBtn:F_button;
      
      private var m_cancelGameBtn:F_button;
      
      private var m_exchangeBtn:F_button;
      
      private var m_playerPKValue:PlayerPKValue;
      
      private var m_rulesPanel:RulePanel;
      
      private var m_exchangePanel:ExchangePanel;
      
      private var m_mask:MovieClip;
      
      private var m_mcTime:PKClock;
      
      private var m_duelBtn:F_button;
      
      private var m_isMatching:Boolean;
      
      private var m_activityTimeTxt:F_label;
      
      private var m_time:Date;
      
      private var rootNum:int = 1;
      
      private var m_txtCompeteLast:F_label;
      
      private var m_txtCompeteTime:F_label;
      
      private var m_btnLv50:F_button;
      
      private var m_btnLv100:F_button;
      
      private var m_soulGroupUI:PKKingSoulGroup;
      
      private var m_zhouTai:PKKingZhouTai;
      
      private var m_pkDan:PKKingDan;
      
      private var m_pkModeBtnVec:Vector.<SimpleButton>;
      
      public function PKKingPanel()
      {
         super();
         closeByEsc = false;
      }
      
      public function unableBtns() : void
      {
         m_startGameBtn.enabled = false;
      }
      
      public function comeInRoom() : void
      {
         var _loc1_:RoomStateData = RoomControl.getInstance().stateData;
         if(!m_loadCompleted)
         {
            return;
         }
         if(_loc1_.isInRoom)
         {
            if(PKKingControl.getInstance().isCanEnter())
            {
               if(m_startGameBtn)
               {
                  m_startGameBtn.enabled = true;
                  m_cancelGameBtn.visible = false;
               }
            }
            else if(m_startGameBtn)
            {
               m_startGameBtn.enabled = false;
               m_cancelGameBtn.visible = false;
               if(_loc1_.isStartMatch)
               {
                  this.onCancelGame(null);
               }
            }
            btnIsOpen();
         }
         this.resetView();
      }
      
      private function initListener() : void
      {
         m_lookRulesBtn.addEventListener("click",onLookRules);
         m_exchangeBtn.addEventListener("click",onExchange);
         m_startGameBtn.addEventListener("click",onStartGame);
         m_cancelGameBtn.addEventListener("click",onCancelGame);
         m_duelBtn.addEventListener("click",onLookDuelValue);
         m_soulGroupUI.abs_addInit();
      }
      
      private function onLookDuelValue(param1:MouseEvent) : void
      {
         m_playerPKValue.openPanel();
         net.protocol.PKKing.Send.playerDuelValue();
      }
      
      private function onCancelGame(param1:MouseEvent) : void
      {
         net.protocol.room.Send.requestStop1V1Match();
      }
      
      private function onStartGame(param1:MouseEvent) : void
      {
         if(PKKingControl.getInstance().changingSoul)
         {
            PromptControl.getInstance().autoDestroyText("正在切换武魂");
            return;
         }
         var _loc3_:int = int(GameData.me.soulID);
         var _loc2_:int = int(GameData.me.level);
         var _loc4_:int = CompeteChannelDataControl.getInstance().getChannelBySoul(_loc3_,_loc2_);
         if(_loc4_ != PKKingControl.getInstance().channelId)
         {
            PKKingControl.getInstance().changePKKingChannle(_loc4_);
         }
         else
         {
            PKKingControl.getInstance().requestStartPKKingMatch();
         }
      }
      
      public function resetView() : void
      {
         if(GameData.me.level > 50)
         {
            this.m_btnLv50.visible = true;
            this.m_btnLv100.visible = true;
            this.m_btnLv100.selected = true;
            this.m_btnLv100.button.mouseEnabled = false;
            this.m_btnLv50.selected = false;
            this.m_btnLv50.visible = false;
            this.m_btnLv50.button.mouseEnabled = false;
         }
         else if(GameData.me.level <= 50)
         {
            this.m_btnLv50.visible = true;
            this.m_btnLv100.visible = true;
            this.m_btnLv50.selected = true;
            this.m_btnLv50.button.mouseEnabled = false;
            this.m_btnLv100.selected = false;
            this.m_btnLv100.visible = false;
            this.m_btnLv100.button.mouseEnabled = false;
         }
         else
         {
            this.m_btnLv50.visible = false;
            this.m_btnLv100.visible = false;
         }
         if(RoomControl.getInstance().stateData.isStartMatch)
         {
            if(!m_isMatching)
            {
               m_mcTime.startCountDown(30);
               m_mcTime.addEventListener("CHANGE_TIME",onClockChangeTime);
            }
            m_isMatching = true;
            m_mcTime.visible = true;
            m_playerHoder.visible = false;
            m_startGameBtn.visible = false;
            m_cancelGameBtn.visible = true;
         }
         else
         {
            if(m_isMatching)
            {
               m_mcTime.stopCountDown();
               m_mcTime.removeEventListener("CHANGE_TIME",onClockChangeTime);
            }
            m_isMatching = false;
            m_mcTime.visible = false;
            m_playerHoder.visible = true;
            m_startGameBtn.visible = true;
            m_cancelGameBtn.visible = false;
         }
      }
      
      private function onClockChangeTime(param1:ParameterEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         if(_loc2_ == 0 || _loc2_ == 1)
         {
            RoomControl.getInstance().stateData.clockRequestStopMatch = true;
         }
      }
      
      private function editorText(param1:F_label, param2:Boolean) : void
      {
      }
      
      private function onExchange(param1:MouseEvent) : void
      {
         m_exchangePanel.openPanel();
      }
      
      private function onLookRules(param1:MouseEvent) : void
      {
         m_rulesPanel.openRulePanel();
      }
      
      private function onOpenPKPanel(param1:MouseEvent) : void
      {
         switch(param1.target.name)
         {
            case "new":
               rootNum = 1;
               break;
            case "mid":
               rootNum = 2;
               break;
            case "sen":
               rootNum = 3;
         }
         closePanel();
      }
      
      private function onClosePanel(param1:MouseEvent) : void
      {
         rootNum = 1;
         closePanel();
      }
      
      private function closePanel(param1:Function = null) : void
      {
         if(!RoomControl.getInstance().stateData.isInRoom)
         {
            PromptControl.getInstance().debugText("还没在房间里面");
            return;
         }
         RoomControl.getInstance().requestLeaveRoom_ForAwake(param1);
         lastClosePanel();
      }
      
      public function lastClosePanel() : void
      {
         m_exchangePanel.closePanel();
         m_rulesPanel.closeRulePanel();
         m_playerPKValue.closePanel();
         MainUIContorl.getInstance().mainUIView.onDuelOpenPK(rootNum);
      }
      
      private function changeSoulHead(param1:LocalEvent) : void
      {
         var _loc3_:int = int(GameData.me.avatarResId);
         var _loc2_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(_loc3_);
         if(_loc2_)
         {
            m_soulGroupUI.abs_update();
            this.m_soulBitmap.getBitmapDataByStr(_loc2_.avatarName,15);
         }
      }
      
      private function showActivityTime() : void
      {
         var _loc1_:int = m_time.getTime() / 1000;
         if(_loc1_ >= PKKingData.endTime1 && _loc1_ < PKKingData.endTime2)
         {
            m_activityTimeTxt.text = "每天活动时间:" + changeTime(PKKingData.startTime2) + "-" + changeTime(PKKingData.endTime2);
         }
         else
         {
            m_activityTimeTxt.text = "每天活动时间:" + changeTime(PKKingData.startTime1) + "-" + changeTime(PKKingData.endTime1);
         }
      }
      
      private function changeTime(param1:int) : String
      {
         var _loc2_:Date = new Date();
         _loc2_.time = param1 * 1000;
         return _loc2_.hours + ":" + _loc2_.minutes;
      }
      
      private function btnIsOpen() : void
      {
      }
      
      public function updateData() : void
      {
         if(!m_loadCompleted)
         {
            return;
         }
         m_playerPKValue.updateData();
         m_exchangePanel.updateProduct();
         comeInRoom();
      }
      
      override public function hide() : void
      {
         super.hide();
         Global.g_LocalEvents.removeEventListener("SOUL_CHANGE",changeSoulHead);
      }
      
      public function forceChangeType(param1:int) : void
      {
         this.m_btnLv50.visible = true;
         this.m_btnLv100.visible = true;
         if(param1 == 100)
         {
            this.m_btnLv100.selected = true;
            this.m_btnLv100.button.mouseEnabled = false;
            this.m_btnLv50.selected = false;
            this.m_btnLv50.button.mouseEnabled = false;
         }
         else
         {
            this.m_btnLv50.selected = true;
            this.m_btnLv50.button.mouseEnabled = false;
            this.m_btnLv100.selected = false;
            this.m_btnLv100.button.mouseEnabled = false;
         }
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:int = 0;
         var _loc4_:Date = null;
         var _loc2_:Date = null;
         m_mainView.x -= 35;
         super.abs_initChildrenName();
         m_pkModeBtnVec = new Vector.<SimpleButton>();
         _loc3_ = 1;
         while(_loc3_ <= 3)
         {
            m_pkModeBtnVec.push(m_mainView["fla_btnChannel" + _loc3_] as SimpleButton);
            m_pkModeBtnVec[_loc3_ - 1].addEventListener("click",onPkModeClick);
            _loc3_++;
         }
         m_pkModeBtnVec[2].visible = false;
         m_headHoder = m_mainView["fla_mcTouXian"];
         m_soulBitmap = new ResetBitmap();
         m_headHoder.addChild(m_soulBitmap);
         m_playerHoder = m_mainView["fla_mcPlaceHolder"];
         m_playerFashion = new PlayerFashion();
         m_playerFashion.reset(GameData.me);
         m_playerHoder.addChild(m_playerFashion);
         this.m_mask = m_mainView["fla_mcCardMask"] as MovieClip;
         m_playerFashion.setMask(this.m_mask);
         m_lookRulesBtn = new F_button(m_mainView["fla_btnXiZe"]);
         m_startGameBtn = new F_button(m_mainView["fla_txtKaiShiYouXi"]);
         this.pushMovingObject(m_startGameBtn.button);
         m_startGameBtn.enabled = false;
         m_cancelGameBtn = new F_button(m_mainView["fla_btnCancel"]);
         m_exchangeBtn = new F_button(m_mainView["fla_btnDuiHuan"]);
         m_playerPKValue = new PlayerPKValue(m_mainView["fla_mcMyPKValue"]);
         m_rulesPanel = new RulePanel(m_mainView["fla_mcRules"]);
         m_exchangePanel = new ExchangePanel(m_mainView["fla_mcExchange"]);
         m_duelBtn = new F_button(m_mainView["fla_btnWarResult"]);
         m_activityTimeTxt = new F_label(m_mainView["fla_txtActivityTime"]);
         m_time = DateManage.getInstance().getTime();
         m_txtCompeteLast = new F_label(m_mainView["fla_txtCompeteLast"]);
         var _loc1_:Date = DateManage.getInstance().getCheckedTime();
         if(PKKingControl.getInstance().IS_SHOW)
         {
            m_txtCompeteLast.text = "正在进行中";
         }
         else
         {
            _loc4_ = DateManage.getInstance().getCheckedTime();
            _loc2_ = new Date(_loc4_.fullYear,_loc4_.month + 1);
            _loc2_.time -= 1;
            m_txtCompeteLast.text = _loc4_.fullYear + "." + (_loc4_.month + 1) + ".1-" + _loc4_.fullYear + "." + (_loc4_.month + 1) + "." + _loc2_.date;
         }
         m_txtCompeteTime = new F_label(m_mainView["fla_txtCompeteTime"]);
         m_txtCompeteTime.text = "每天13:00-15:00、19:00-21:00";
         m_btnLv50 = new F_button(m_mainView["fla_btnLV50"] as SimpleButton);
         m_btnLv100 = new F_button(m_mainView["fla_btnLV100"] as SimpleButton);
         m_soulGroupUI = new PKKingSoulGroup(m_mainView["fla_mcSoulGroup"],this,0);
         m_zhouTai = new PKKingZhouTai(m_mainView["fla_mcZhouTai"],this);
         m_pkDan = new PKKingDan(m_mainView["fla_mcPKDan"]);
         m_soulGroupUI.abs_update();
         initListener();
         m_mcTime = new PKClock(m_mainView["fla_mcTime"]);
         m_mcTime.visible = false;
         addElement(m_mainView);
         comeInRoom();
      }
      
      private function onPkModeClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_pkModeBtnVec.indexOf(SimpleButton(param1.currentTarget));
         RoomControl.getInstance().rootSelectIndex = _loc2_ + 1;
         closePanel();
      }
      
      private function openRoomAllPanel() : void
      {
         RoomControl.getInstance().openAllPkRoomListPanel(RoomControl.getInstance().rootSelectIndex,-1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         if(initialized)
         {
            return;
         }
         m_layer = 7;
         exclusiveType = 2;
         tabEnabled = false;
         resourceName = "PKKing_RES";
         mainViewClass = "SJ_PKKing_MainPanel";
         m_barType = 2;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         updateData();
         updateDanData();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         if(PKKingControl.getInstance().soulFuncData.needMovie)
         {
            PKKingControl.getInstance().startMovie();
         }
         else
         {
            updateSoulMask();
         }
      }
      
      public function updateSoulMask() : void
      {
         if(m_zhouTai)
         {
            m_zhouTai.updateSoulMask();
         }
         updateData();
         updateDanData();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         unableBtns();
         m_soulGroupUI.abs_update();
         var _loc2_:int = int(GameData.me.avatarResId);
         var _loc1_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(_loc2_);
         if(_loc1_)
         {
            this.m_headHoder.visible = true;
            this.m_soulBitmap.getBitmapDataByStr(_loc1_.avatarName,15);
         }
         else
         {
            this.m_headHoder.visible = false;
         }
         net.protocol.PKKing.Send.getShoppingProduct();
         updateData();
         updateDanData();
         Global.g_LocalEvents.addEventListener("SOUL_SUIT_CHANGE",changeSoulHead);
         showPkkingAdjust();
      }
      
      private function showPkkingAdjust() : void
      {
         var _loc1_:String = "2014/01/01 00:00:00";
         if(PKKingControl.getInstance().checkCanShowCurrentMatch())
         {
            if(PKKingControl.getInstance().iRewardStatus == 0 && PKKingControl.getInstance().iLastIdx != 0)
            {
               PKKingEvaluateControl.instance.showPKKingEvaluatePanel(2);
               CacheData.getInstance().setCache("PKKING_ADJUST",_loc1_);
            }
            else if(CacheData.getInstance().getCache("PKKING_ADJUST") != _loc1_)
            {
               PKKingEvaluateControl.instance.showPKKingEvaluatePanel();
               CacheData.getInstance().setCache("PKKING_ADJUST",_loc1_);
            }
         }
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.windowClose();
         onClosePanel(null);
      }
      
      public function updateDanData() : void
      {
         if(m_pkDan)
         {
            m_pkDan.updateDanData();
         }
         PKKingDanData.instance.IS_SHOW = PKKingControl.getInstance().IS_SHOW;
      }
   }
}

