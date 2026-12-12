package ui.mainUI
{
   import cfg.Global;
   import control.MoneyControl;
   import control.map.MapControl;
   import control.ui.UIEnableControl;
   import data.GameData;
   import data.ServerList;
   import data.soul.SoulModel;
   import event.LocalEvent;
   import flash.display.DisplayObject;
   import flash.display.SimpleButton;
   import func.BeastRace.BeastRaceControl;
   import func.OldPlayerBack.OldPlayerBackControl;
   import func.OldPlayerBack.protocal.OldPlayerBackSend;
   import func.PKRace.PKRaceControl;
   import func.areavote.AreaVoteControll;
   import func.emojiSystem.EmojiSystemSend;
   import func.gpActivity._20140919.GPActivity20140919Control;
   import func.handBook.HandBookModule;
   import func.hell.hellMap.HellMapControl;
   import func.secretShop.SecretShopControl;
   import func.sportGameThird.SportGameThirdControl;
   import funcFreshMan72.FreshMan72Control;
   import module.ModuleWithProgressBar;
   import module.StaticModule;
   import net.protocol.PKKing.Send;
   import net.protocol.achieve.Send;
   import net.protocol.destinyTrial.Send;
   import net.protocol.handBook.Send;
   import net.protocol.inviteFriends.Send;
   import net.protocol.map.Send;
   import net.protocol.orbment.Send;
   import net.protocol.soul.Send;
   import net.protocol.soulWalked.Send;
   import net.protocol.specialReward.Send;
   import newFunc.bonFire.BonFireSend;
   import newFunc.fairRace.FairRaceControl;
   import newFunc.redPacket.RedPacketSend;
   import newFunc.thousandTower.ThousandTowerSend;
   import ui.PopUpControl;
   import ui.inviteFriends.InviteFriendsControl;
   import ui.mainUI.activityView.MainViewActivityWeixinNew;
   import ui.newGuide.NewGuideControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   import wx.core.UIComponent;
   
   public class MainUIContorl extends ModuleWithProgressBar implements IMainUIControl
   {
      
      private static var m_instance:MainUIContorl;
      
      private var m_view:MainUIView;
      
      private var m_state:int;
      
      private var m_mainViewChildArr:Array;
      
      private var m_chatPanel:UIComponent;
      
      private var m_renamePanel:RenamePanel;
      
      private var m_hasGMInfoSign:Boolean;
      
      private var m_hasInviteFrindsSign:Boolean;
      
      private var m_hasInit:Boolean = false;
      
      private var m_soTipPanel:SOTipsWnd;
      
      private var m_panelWeixin:MainViewActivityWeixinNew;
      
      public function MainUIContorl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : MainUIContorl
      {
         if(!m_instance)
         {
            m_instance = new MainUIContorl();
            StaticModule.mainUIControl = m_instance;
         }
         return m_instance;
      }
      
      override public function init() : void
      {
         if(m_hasInit)
         {
            return;
         }
         loadSwf("MainUI_PersonPanel",false);
         loadSwf("MainUI_RES");
         m_hasInit = true;
      }
      
      override public function onloadingCompleted() : void
      {
         var _loc2_:DisplayObject = null;
         super.onloadingCompleted();
         m_view = new MainUIView();
         openPanel();
         initOnceWhenLoadingCompleted();
         if(this.m_mainViewChildArr)
         {
            for each(_loc2_ in this.m_mainViewChildArr)
            {
               this.m_view.addChild(_loc2_);
            }
            m_mainViewChildArr = null;
         }
         if(m_chatPanel)
         {
            this.m_view.addChatPanel(m_chatPanel);
            m_chatPanel = null;
         }
         UIEnableControl.resetShowScene();
         MapControl.getInstance().handlerRedPacketEffect();
         var _loc1_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "copperCount":MoneyControl.getInstance().sycee
         });
         ReportLogUtils.send(_loc1_,"copperCoin");
      }
      
      private function initOnceWhenLoadingCompleted() : void
      {
         m_view.showGPTalk(this.m_state);
         net.protocol.achieve.Send.sendReqMedalList();
         net.protocol.specialReward.Send.requestBagGift();
         var _loc1_:int = InviteFriendsControl.getInstance().getInviteFriendsID();
         if(_loc1_ != -1)
         {
            net.protocol.inviteFriends.Send.sendPlayerData(_loc1_);
         }
         _loc1_ = InviteFriendsControl.getInstance().getInviteFriendsUIDID();
         if(_loc1_ != -1)
         {
            net.protocol.inviteFriends.Send.sendPlayerData(_loc1_);
         }
         if(!NewGuideControl.getInstance().isInGuide())
         {
            SecretShopControl.getInstance();
            GPActivity20140919Control.getInstance();
            FreshMan72Control.getInstance().requestMainData();
            OldPlayerBackControl.getInstance().requestMainData();
            HellMapControl.getInstance().requestMainData();
            PKRaceControl.getInstance().getBaseRequest();
            BeastRaceControl.getInstance();
            FairRaceControl.getInstance();
            AreaVoteControll.instance;
            OldPlayerBackSend.request_recurrence_data();
            SportGameThirdControl.getInstance().shineTheSportGameBtn();
         }
         else
         {
            Global.g_LocalEvents.addEventListener("NEW_GUIDE_OVER",onNewGuideOver);
         }
         HandBookModule.getInstance().initAllSectData();
         net.protocol.PKKing.Send.getData();
         net.protocol.soul.Send.requestClearAbilityOffLine();
         net.protocol.orbment.Send.requestUpdateOrbmentBag();
         net.protocol.soul.Send.sendSoulSkinUpdate();
         net.protocol.soul.Send.sendGetExpBuff(0);
         net.protocol.soulWalked.Send.sendSoulWalkedInfo();
         net.protocol.destinyTrial.Send.sendGetDestinyTrialInfo();
         net.protocol.soul.Send.sendSoulSealData();
         net.protocol.map.Send.sendGetCreditData();
         EmojiSystemSend.requestAllData();
         net.protocol.handBook.Send.requestAllSoulSectData();
         BonFireSend.sendBonFireAnswerData();
         ThousandTowerSend.requestThousandTowerData();
         RedPacketSend.requestRedPacketData();
         Global.g_ResourcesManager.loadingSwf("Friend_Res",null);
      }
      
      private function onNewGuideOver(param1:LocalEvent) : void
      {
         SecretShopControl.getInstance();
         SportGameThirdControl.getInstance().shineTheSportGameBtn();
      }
      
      override public function openPanel() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(!m_view.isPopUp)
         {
            PopUpControl.addPopUp(m_view);
            if(GameData.g_isClassicMode)
            {
               PopUpControl.addPopUp(m_view.m_characterPanel);
            }
            else
            {
               PopUpControl.addPopUp(m_view.m_newPersonPanel);
            }
         }
      }
      
      public function openRenamePanel() : void
      {
         if(!m_renamePanel)
         {
            m_renamePanel = new RenamePanel();
         }
         m_renamePanel.show();
      }
      
      public function closeRenamePanel() : void
      {
         if(m_renamePanel && m_renamePanel.isPopUp)
         {
            m_renamePanel.hide();
         }
      }
      
      override public function closePanel() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(m_view.isPopUp)
         {
            PopUpControl.removePopUp(m_view);
            if(GameData.g_isClassicMode)
            {
               PopUpControl.removePopUp(m_view.m_characterPanel);
            }
            else
            {
               PopUpControl.removePopUp(m_view.m_newPersonPanel);
            }
         }
      }
      
      public function set selectIndex(param1:int) : void
      {
         if(m_view.m_characterPanel)
         {
            m_view.m_characterPanel.selectIndex = param1;
         }
      }
      
      public function setTabIndex(param1:int) : void
      {
         if(m_view.m_characterPanel)
         {
            m_view.m_characterPanel.setTabIndex(param1);
         }
      }
      
      public function updateSoulSlot() : void
      {
         if(GameData.g_isClassicMode)
         {
            m_view.m_characterPanel.updateSoulSlotView();
         }
         else
         {
            m_view.m_newPersonPanel.updateSoulSlotView();
         }
      }
      
      public function showGPTalk(param1:int) : void
      {
         if(this.m_view)
         {
            this.m_view.showGPTalk(param1);
         }
         else
         {
            m_state = param1;
         }
      }
      
      public function getEmptySlot() : int
      {
         return SoulModel.getInstance().getEmptySlot();
      }
      
      public function openAdventureMap() : void
      {
         m_view.onFerry();
      }
      
      public function get btnHunterSoul() : SimpleButton
      {
         return this.m_view.btnHunterSoul;
      }
      
      public function get btnSoul() : SimpleButton
      {
         return this.m_view.btnSoul;
      }
      
      public function get btnAdventure() : SimpleButton
      {
         return this.m_view.btnAdventure;
      }
      
      public function get btnBackpack() : SimpleButton
      {
         if(m_view)
         {
            return m_view.getBackpackBtn();
         }
         return null;
      }
      
      public function get mainUIView() : MainUIView
      {
         return m_view;
      }
      
      public function addChildToMainUIView(param1:DisplayObject) : void
      {
         if(this.m_view)
         {
            this.m_view.addChild(param1);
         }
         else
         {
            if(!m_mainViewChildArr)
            {
               m_mainViewChildArr = [];
            }
            m_mainViewChildArr.push(param1);
         }
      }
      
      public function hasGMInfo() : void
      {
         if(!m_isComplete)
         {
            m_hasGMInfoSign = true;
            return;
         }
         m_view.hasGMInfo();
      }
      
      public function get hasGMSign() : Boolean
      {
         return m_hasGMInfoSign;
      }
      
      public function get hasInviteFrindsSign() : Boolean
      {
         return m_hasInviteFrindsSign;
      }
      
      public function addChatPanel(param1:UIComponent) : void
      {
         if(this.m_view)
         {
            this.m_view.addChatPanel(param1);
         }
         else
         {
            m_chatPanel = param1;
         }
      }
      
      public function hasInviteFriendsInfo() : void
      {
         if(!m_isComplete)
         {
            m_hasInviteFrindsSign = true;
            return;
         }
         m_view.hasInviteFriendsInfo();
      }
      
      public function openSOTipPanel() : void
      {
         if(m_soTipPanel == null)
         {
            m_soTipPanel = new SOTipsWnd();
         }
         if(!m_soTipPanel.isPopUp)
         {
            m_soTipPanel.show();
            PopUpControl.centerPopUp(m_soTipPanel);
         }
         PopUpControl.switchWindowToTop(m_soTipPanel);
      }
      
      public function closeSOTipPanel() : void
      {
         if(m_soTipPanel.isPopUp)
         {
            m_soTipPanel.hide();
         }
      }
      
      public function openWeixinActivityPanel() : void
      {
         if(!m_panelWeixin)
         {
            m_panelWeixin = new MainViewActivityWeixinNew();
         }
         m_panelWeixin.show();
      }
   }
}

