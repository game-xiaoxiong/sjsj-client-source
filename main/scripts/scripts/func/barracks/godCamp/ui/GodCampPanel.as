package func.barracks.godCamp.ui
{
   import cfg.Global;
   import control.TimeManage;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.friendData.ReceiveChatMsgData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.godCamp.GodCampFuncCfg;
   import func.barracks.godCamp.godcampBless.GodCampBlessDataControl;
   import func.barracks.protocal.GodCampSend;
   import func.mission.MissionModule;
   import newFunc.ActivitySend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonChatPanel;
   import ui.newGuide.NewGuideControl;
   import uiComponent.button.F_tabBar;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.StringUtil;
   import utils.easing.TweenUtil;
   import wx.events.ItemClickEvent;
   
   public class GodCampPanel extends GodCampBasePanel
   {
      
      private var m_hasShowTip:Dictionary;
      
      private var m_txtTitleName:TextField;
      
      private var m_campInfo:GodCampInfoUI;
      
      private var m_missionItemUIVec:Vector.<GodCampMissionItemUI>;
      
      private var m_mcLastMsg:MovieClip;
      
      private var m_chatCoppoment:CommonChatPanel;
      
      private var m_txtRefreshTime:TextField;
      
      private var m_btnRefresh:GodCampFuncBtn;
      
      private var m_btnChangeAnnouncement:GodCampFuncBtn;
      
      private var m_btnMember:SimpleButton;
      
      private var m_btnActivity:SimpleButton;
      
      private var m_btnImpeach:SimpleButton;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_mcMemberList:MovieClip;
      
      private var m_currentMsgVec:Vector.<ReceiveChatMsgData>;
      
      private var m_lastSaveMsgVec:Vector.<ReceiveChatMsgData>;
      
      private var m_subPageContainer:GodCampSubPageContainer;
      
      private var m_tabbar:F_tabBar;
      
      private var m_getSpecialReward:GodCampSpecialReward;
      
      private var m_txtAnnounce:TextField;
      
      private var m_waitAlertPrompt:Boolean;
      
      private var guide:int = 21;
      
      private var m_upDing:Boolean = false;
      
      private var m_downDing:Boolean = false;
      
      public function GodCampPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public function setTextFocus() : void
      {
         m_chatCoppoment.setFocus();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_currentMsgVec = new Vector.<ReceiveChatMsgData>();
         m_lastSaveMsgVec = new Vector.<ReceiveChatMsgData>();
         m_hasShowTip = new Dictionary();
         m_btnHelp = m_mainView["fla_btnHelp"];
         m_btnHelp.addEventListener("click",onHelpClick);
         m_txtTitleName = m_mainView["fla_txtTitleName"];
         m_btnActivity = m_mainView["fla_btnActivity"];
         m_btnMember = m_mainView["fla_btnMember"];
         m_btnImpeach = m_mainView["fla_btnImpeach"];
         m_mcLastMsg = m_mainView["fla_mcLastMsg"];
         m_mcLastMsg.buttonMode = true;
         m_mcLastMsg.addEventListener("click",onClickLastMsg);
         m_subPageContainer = new GodCampSubPageContainer(m_mainView["fla_mcSubPageContainer"],this,0);
         m_mcMemberList = m_mainView["fla_mcMemberList"];
         m_chatCoppoment = new CommonChatPanel(m_mainView["fla_mcItmGrp"],this,0);
         m_chatCoppoment.panelType = 1;
         m_chatCoppoment.initDestination("for_barracks",0);
         m_chatCoppoment.addEventListener("link",onTextClick);
         m_chatCoppoment.content.addEventListener("mouseMove",onMouseMove);
         m_tabbar = new F_tabBar();
         m_tabbar.pushSimpleBtn(m_mainView["fla_btnMember"]);
         m_tabbar.pushSimpleBtn(m_mainView["fla_btnActivity"]);
         m_tabbar.pushSimpleBtn(m_mainView["fla_btnImpeach"]);
         m_tabbar.addEventListener("itemClick",onSwitchTab);
         m_tabbar.setSelectIndexWithoutDispatchEvent(1);
         updateImpeachTab();
         m_missionItemUIVec = new Vector.<GodCampMissionItemUI>();
         m_getSpecialReward = new GodCampSpecialReward(m_mainView["fla_mcGetReward"],this,0);
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_missionItemUIVec.push(new GodCampMissionItemUI(m_mainView["fla_mcMissionItem" + _loc1_],this,_loc1_));
            _loc1_++;
         }
         m_campInfo = new GodCampInfoUI(m_mainView["fla_mcCampInfo"],this,0);
         m_txtRefreshTime = m_mainView["fla_txtRefreshTime"];
         m_btnRefresh = new GodCampFuncBtn(m_mainView["fla_btnRefresh"],5,this);
         m_btnChangeAnnouncement = new GodCampFuncBtn(m_mainView["fla_btnAnnouncement"],110,this);
         m_txtAnnounce = m_mainView["fla_mcAnnouncement"]["fla_txtAnnounce"];
         switchActivityTab();
      }
      
      protected function onMouseOUt(param1:MouseEvent) : void
      {
         showLastMsg(1);
      }
      
      private function onMouseMove(param1:MouseEvent) : void
      {
         if(param1.localY < 25 && param1.localY > 0)
         {
            showLastMsg(2);
         }
         else
         {
            showLastMsg(1);
         }
      }
      
      private function showLastMsg(param1:int = 1) : void
      {
         var _upOrDown:int = param1;
         var upComplete:* = function(param1:*):void
         {
            m_downDing = false;
            m_upDing = false;
         };
         var downComplete:* = function(param1:*):void
         {
            m_downDing = false;
            m_upDing = false;
         };
         var _item:MovieClip = m_mcLastMsg["fla_mcMoveItem"];
         if(m_lastSaveMsgVec.length == 0)
         {
            if(m_upDing == false && _item.y != -30)
            {
               TweenUtil.removeTween(_item);
               TweenUtil.tweenTo(_item,0.6,{
                  "y":-30,
                  "onComplete":upComplete
               });
               m_upDing = true;
            }
            return;
         }
         if(_upOrDown == 1)
         {
            if(m_upDing == false)
            {
               TweenUtil.removeTween(_item);
               TweenUtil.tweenTo(_item,0.6,{
                  "y":-30,
                  "onComplete":upComplete
               });
               m_upDing = true;
            }
         }
         else if(m_downDing == false)
         {
            TweenUtil.removeTween(_item);
            TweenUtil.tweenTo(_item,0.6,{
               "y":-6,
               "onComplete":downComplete
            });
            m_downDing = true;
         }
      }
      
      private function onClickLastMsg(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(m_lastSaveMsgVec.length == 0)
         {
            return;
         }
         m_chatCoppoment.clearMsgContainer();
         while(m_lastSaveMsgVec.length > 0)
         {
            recvBarrackMsg(m_lastSaveMsgVec.shift());
         }
         _loc2_ = 0;
         while(_loc2_ < m_currentMsgVec.length)
         {
            recvBarrackMsg(m_currentMsgVec[_loc2_]);
            _loc2_++;
         }
      }
      
      private function onConfirmEnterImpeach() : void
      {
         GodCampSend.request_set_impeach();
      }
      
      public function showImpeachList() : void
      {
         m_subPageContainer.showSubPage(9);
      }
      
      public function showMemberList() : void
      {
         m_tabbar.setSelectIndexWithoutDispatchEvent(1);
         m_subPageContainer.showSubPage(1);
      }
      
      public function refreshImpeachList() : void
      {
         if(m_subPageContainer.isShowingPage(9))
         {
            m_subPageContainer.updateSubPage(9);
         }
      }
      
      private function onTextClick(param1:TextEvent) : void
      {
         var _loc2_:Array = param1.text.split(/,/);
         switch(_loc2_[0])
         {
            case "GodCampBless":
               m_subPageContainer.showSubPage(4);
               break;
            case "GodCampVerify":
               GodCampControl.getInstance().openGodCampPanel("Verify");
         }
      }
      
      private function onHelpClick(param1:MouseEvent) : void
      {
         GodCampControl.getInstance().openGodCampPanel("Help");
      }
      
      private function updateImpeachTab() : void
      {
         if(!m_funcData || !m_funcData.memberPlayerVec)
         {
            return;
         }
         var _loc2_:Boolean = false;
         for each(var _loc1_:Object in m_funcData.memberPlayerVec)
         {
            if(int(_loc1_.memberType) == 1)
            {
               _loc2_ = int(_loc1_.playerData.id) != int(GameData.me.id) && int(_loc1_.offLineDay) >= 7;
               break;
            }
         }
         m_btnImpeach.visible = _loc2_;
      }
      
      private function onSwitchTab(param1:ItemClickEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         switch(int(m_tabbar.selectIndex) - 1)
         {
            case 0:
               m_subPageContainer.showSubPage(1);
               break;
            case 1:
               m_subPageContainer.showSubPage(2);
               break;
            case 2:
               if(GodCampControl.getInstance().m_isJointImpeach == 1)
               {
                  showImpeachList();
                  break;
               }
               _loc2_ = new PromptMsgCanCallBack("弹劾军营长并加入弹劾队伍，你确定要弹劾？","提示",4,onConfirmEnterImpeach);
               _loc2_.closeCallBack = showMemberList;
               _loc2_.noCallBack = showMemberList;
               PromptWindowControl.getInstance().prompt(_loc2_);
         }
      }
      
      public function recvBarrackMsg(param1:ReceiveChatMsgData) : void
      {
         m_chatCoppoment.pushMessage(param1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GodCamp";
         mainViewClass = "GodCamp_MainView_Mc";
         moveable = false;
         addResourceArr(["GodCamp_Activity","RoomCommonResource"]);
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function readyToUpdateWhenMainData(... rest) : void
      {
         super.readyToUpdateWhenMainData();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var i:int;
         var _msg:ReceiveChatMsgData;
         var _prompt:PromptMsgCanCallBack;
         var onOk:*;
         super.updateWhenMainDataChange();
         switch(m_refreshType)
         {
            case 0:
               while(m_funcData.chatVec.length > 0)
               {
                  _msg = m_funcData.chatVec[0];
                  m_currentMsgVec.push(_msg);
                  m_funcData.chatVec.splice(0,1);
                  recvBarrackMsg(_msg);
               }
               m_campInfo.abs_update();
               m_txtTitleName.text = m_funcData.godCampName;
               m_btnChangeAnnouncement.abs_update();
               m_txtAnnounce.htmlText = "<font color=\'#ffff00\'>公告：</font>" + (m_funcData.internalNotice == "" ? "这个军营长很懒,什么都没有留下" : m_funcData.internalNotice);
               i = 0;
               while(i < m_missionItemUIVec.length)
               {
                  m_missionItemUIVec[i].abs_update();
                  i = i + 1;
               }
               m_getSpecialReward.abs_update();
               m_subPageContainer.updateSubPage(1);
               m_subPageContainer.updateSubPage(9);
               m_subPageContainer.updateSubPage(4);
               m_subPageContainer.updateSubPage(5);
               m_subPageContainer.updateSubPage(6);
               m_subPageContainer.updateSubPage(3);
               updateImpeachTab();
               checkAndShowTip();
               break;
            case 1:
               m_campInfo.abs_update();
               break;
            case 2:
               m_campInfo.abs_update();
               m_subPageContainer.updateSubPage(4);
               break;
            case 3:
               m_subPageContainer.updateSubPage(1);
               m_subPageContainer.updateSubPage(9);
               updateImpeachTab();
               m_getSpecialReward.abs_update();
               break;
            case 4:
               m_txtAnnounce.htmlText = "<font color=\'#ffff00\'>公告：</font>" + (m_funcData.internalNotice == "" ? "这个军营长很懒,什么都没有留下" : m_funcData.internalNotice);
               break;
            case 6:
               i = 0;
               while(i < m_missionItemUIVec.length)
               {
                  m_missionItemUIVec[i].abs_update();
                  i = i + 1;
               }
               break;
            case 7:
               m_subPageContainer.updateSubPage(3);
               break;
            case 8:
               m_subPageContainer.updateSubPage(4);
               break;
            case 9:
               m_campInfo.abs_update();
         }
         if(m_waitAlertPrompt)
         {
            m_waitAlertPrompt = false;
            if(GodCampControl.getInstance().m_isAlert == 1)
            {
               onOk = function():void
               {
               };
               _prompt = new PromptMsgCanCallBack("军营长已7天未登录游戏，军营成员可发起弹劾","警告",3,onOk);
               PromptWindowControl.getInstance().prompt(_prompt);
            }
         }
         if(m_funcData.internalNotice != "")
         {
            if(StringUtil.getMaskWord().IsKeyWord(m_funcData.internalNotice) == 1)
            {
               m_funcData.internalNotice = "公告" + CommonUtils.getBadDefaultName();
               m_txtAnnounce.htmlText = "<font color=\'#ffff00\'>公告：</font>" + m_funcData.internalNotice;
            }
         }
      }
      
      private function checkAndShowTip() : void
      {
         if(m_hasShowTip[4] != 1 && m_funcData.applicantPlayerVec.length > 0 && GodCampFuncCfg.checkHaveRight(m_funcData.myMemberData.memberType - 1,111))
         {
            GodCampControl.getInstance().pushCampTip(4);
            m_hasShowTip[4] = 1;
         }
         if(m_hasShowTip[7] != 1 && GodCampBlessDataControl.getInstance().checkIsCharged() == false)
         {
            GodCampControl.getInstance().pushCampTip(7);
            m_hasShowTip[7] = 1;
         }
         if(m_hasShowTip[8] != 1 && GodCampBlessDataControl.getInstance().checkCanPray() == true)
         {
            GodCampControl.getInstance().pushCampTip(8);
            m_hasShowTip[8] = 1;
         }
      }
      
      private function resetShowTip() : void
      {
         for(var _loc1_ in m_hasShowTip)
         {
            delete m_hasShowTip[_loc1_];
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         MissionModule.getInstance().taskListVisible = false;
         m_waitAlertPrompt = true;
         m_txtAnnounce.x = 490;
         TweenUtil.tweenTo(m_txtAnnounce,10,{
            "x":-360,
            "onComplete":restartTween
         });
         GodCampSend.requestBarracksRemote(0,1);
         TimeManage.getInstance().add(1000,updateRefreshTime);
         m_subPageContainer.resetPKList();
         switchActivityTab();
      }
      
      private function onGuideEnd(param1:GameEvent) : void
      {
         ActivitySend.requestTypeGuide(0,3);
         Global.g_LocalEvents.removeEventListener("Orbment_Guide_End",onGuideEnd);
         m_mainView.removeEventListener("click",onClickPanel);
      }
      
      private function onClickPanel(param1:MouseEvent) : void
      {
         param1.stopPropagation();
      }
      
      private function switchActivityTab() : void
      {
         if(!NewGuideControl.getInstance().isInGuide())
         {
            if(m_tabbar)
            {
               m_tabbar.selectIndex = 2;
               onSwitchTab(null);
            }
         }
         else
         {
            m_subPageContainer.showSubPage(1);
         }
      }
      
      public function openShowMethod() : void
      {
         m_subPageContainer.showSubPage(1);
      }
      
      private function updateRefreshTime() : void
      {
         var _loc1_:int = DateManage.getInstance().getTodayTimeStamp(23,59,59) / 1000;
         var _loc2_:int = DateManage.getInstance().getTime().getTime() / 1000;
         m_txtRefreshTime.text = CommonUtils.getChangeTimeFormat(_loc1_ - _loc2_,1,3);
      }
      
      private function restartTween(param1:*) : void
      {
         m_txtAnnounce.x = 490;
         if(this.isPopUp == true)
         {
            TweenUtil.tweenTo(m_txtAnnounce,10,{
               "x":-360,
               "onComplete":restartTween
            });
         }
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         MissionModule.getInstance().taskListVisible = true;
         TimeManage.getInstance().remove(updateRefreshTime);
         resetShowTip();
         if(m_currentMsgVec.length >= 20)
         {
            m_lastSaveMsgVec = m_currentMsgVec.slice(m_currentMsgVec.length - 20);
         }
         else
         {
            m_lastSaveMsgVec = m_currentMsgVec.concat();
         }
         while(m_currentMsgVec.length > 0)
         {
            m_currentMsgVec.pop();
         }
         m_chatCoppoment.clearMsgContainer();
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         m_subPageContainer.resetPage();
      }
   }
}

