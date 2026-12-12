package func.specialReward
{
   import cfg.Global;
   import control.AchieveControl;
   import control.gp.GPControl;
   import control.practiceTower.PracticeTowerControl;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.ThirteenHours.ThirteenHoursControl;
   import func.VeteranReturn.VeteranReturnControl;
   import func.ZhouYuActivity.ZhouYuActivityControl;
   import func.adventureContract.AdventureContractControl;
   import func.barracks.BarracksModule;
   import func.changcheng.ChangChengControl;
   import func.chaosDemo.ChaosDemoControl;
   import func.childrenplay.ChlidrenplayController;
   import func.desperatePass.DesperatePassControl;
   import func.destinyTrial.DestinyTrialControl;
   import func.drawlots.DrawLotsControl;
   import func.fireWork.FireWorkControl;
   import func.gpActivity._20140919.GPActivity20140919Control;
   import func.guardianHeart.GuardianHeartControl;
   import func.handBook.HandBookModule;
   import func.hotactivity.HotActivityController;
   import func.luckySoul.LuckySoulControl;
   import func.mallActivity.MallMainViewControl;
   import func.mizang.MiZangControl;
   import func.moonReunion.MoonReunionControl;
   import func.nation.UnitedNationsModule;
   import func.nation.invest.NationInvestControl;
   import func.newYear2026.NewYear2026Control;
   import func.newYearCharge.NewYearChargeControl;
   import func.sevenDay.SevenDayControl;
   import func.soulLevelReward.SoulLevelRewardModule;
   import func.soulWalked.SoulWalkedControl;
   import func.sportGameThird.SportGameThirdControl;
   import func.springSoulBack.SpringSoulBackModule;
   import func.taoYuanFuLi.TaoYuanFuLiControl;
   import func.unifyTask.UnifyTaskModule;
   import func.weekActivity.WeekActivityControl;
   import func.wuDao.WuDaoControl;
   import func.xiLeYuanXiao.XiLeYuanXiaoControl;
   import func.yunTai.YunTaiControl;
   import func.zhenZhangLiao.ZhenZhangLiaoControl;
   import newFunc.ActivityControl;
   import newFunc.auction.AuctionControl;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitControl;
   import newFunc.bookAppoint.BookAppointPanelControl;
   import newFunc.chargeReward.ChargeRewardControl;
   import newFunc.fubao.FubaoControl;
   import newFunc.goldWeaponRise.GoldWeaponRiseControl;
   import newFunc.hellSevenGod.HellSeventGodControl;
   import newFunc.newPlayerSave.NewPlayerSaveControl;
   import newFunc.qiHunPass.QiHunPassControl;
   import newFunc.redPacket.RedPacketControl;
   import newFunc.signalCharge.signalChargeControl;
   import newFunc.telPhoneReward.TelPhoneRewardControl;
   import newFunc.trainingCamp.TrainingCampControl;
   import newFunc.weekActivityLimit.WeekActivityLimitControl;
   import ui.inviteFriends.InviteFriendsControl;
   import ui.mainUI.tigerTreasureBox.TigerMachineModule;
   import ui.newGuide.NewGuideControl;
   import ui.soul.SoulControl;
   import uiComponent.text.F_label;
   
   public class SpecialRewardItem
   {
      
      private var m_content:MovieClip;
      
      private var m_textRewardCount:F_label;
      
      private var m_btnGetReward:SimpleButton;
      
      private var m_id:int;
      
      private var m_count:int;
      
      private var m_param1:int;
      
      private var m_param2:int;
      
      public function SpecialRewardItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_id = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_textRewardCount = new F_label(this.m_content["fla_textRewardCount"]);
         m_btnGetReward = this.m_content["fla_btnGetReward"] as SimpleButton;
         m_btnGetReward.addEventListener("click",onClick);
      }
      
      public function updateCount(param1:int, param2:int = 0, param3:int = 0) : void
      {
         m_count = param1;
         m_param1 = param2;
         m_param2 = param3;
         this.refresh();
      }
      
      private function refresh() : void
      {
         if(NewGuideControl.getInstance().isInGuide())
         {
            this.m_content.visible = false;
            Global.g_LocalEvents.addEventListener("NEW_GUIDE_OVER",onNewGuideOver);
            return;
         }
         if(m_count > 0)
         {
            this.m_content.visible = true;
            this.m_textRewardCount.text = m_count.toString();
         }
         else
         {
            this.m_content.visible = false;
         }
      }
      
      private function onNewGuideOver(param1:LocalEvent) : void
      {
         this.refresh();
         Global.g_LocalEvents.removeEventListener("NEW_GUIDE_OVER",onNewGuideOver);
      }
      
      public function onClick(param1:MouseEvent) : void
      {
         switch(m_id)
         {
            case 4:
               BarracksModule.getInstance().prepareToOpen();
               break;
            case 5:
               if(m_param1 > 0)
               {
                  AchieveControl.getInstance().openPanelByType(0);
               }
               else
               {
                  AchieveControl.getInstance().openPanelByType(2);
               }
               break;
            case 3:
               GPControl.getInstance().openPanel();
               break;
            case 39:
               if(MallMainViewControl.getInstance().checkMallMainView())
               {
                  if(SoulControl.getInstance().fromMall == 0)
                  {
                     MallMainViewControl.getInstance().closeMallMainView();
                  }
                  SoulControl.getInstance().fromMall == 0;
               }
               else
               {
                  MallMainViewControl.getInstance().openMallMainView();
               }
               break;
            case 6:
               if(m_param1 > 0)
               {
                  NationInvestControl.getInstance().switchTab(1);
               }
               else
               {
                  NationInvestControl.getInstance().switchTab(2);
               }
               break;
            case 1:
               UnitedNationsModule.getInstance().switchTab(1,2);
               break;
            case 2:
               PracticeTowerControl.getInstance().onOpenSpeed();
               break;
            case 9:
               HandBookModule.getInstance().openPanel();
               break;
            case 34:
               HandBookModule.getInstance().openPanel();
               break;
            case 15:
               SoulLevelRewardModule.getInstance().openToPageBySoul(m_param1);
               break;
            case 40:
               SoulWalkedControl.getInstance().openPlan();
               break;
            case 46:
               SpringSoulBackModule.getInstance().openPanel();
               break;
            case 47:
               RedPacketControl.getInstance().openRedPacketMainPanel();
               break;
            case 101:
               HellSeventGodControl.getInstance().openSoulPanel();
               break;
            case 41:
               DestinyTrialControl.getInstance().openDestinyTrial();
               break;
            case 16:
               GPActivity20140919Control.getInstance().openGPActivityPanel();
               break;
            case 18:
               UnifyTaskModule.getInstance().showStoryDialog_CatchSeal();
               break;
            case 20:
            case 21:
               break;
            case 22:
               TigerMachineModule.getInstance().openRewardPanel();
               break;
            case 25:
            case 30:
               break;
            case 27:
               HotActivityController.instance.onOpenPanel();
               break;
            case 31:
               LuckySoulControl.getInstance().openPanel();
               break;
            case 33:
               break;
            case 42:
               WeekActivityControl.getInstance().openPanel();
               break;
            case 44:
               TrainingCampControl.getInstance().openPanel();
               break;
            case 100:
               FubaoControl.getInstance().openPanel();
               break;
            case 45:
               AuctionControl.getInstance().openPanel();
               break;
            case 103:
               ZhouYuActivityControl.getInstance().openPanel();
               break;
            case 104:
               ChlidrenplayController.instance.onOpenPanle();
               break;
            case 105:
               AutumnHarvestFruitControl.getInstance().openPanel();
               break;
            case 106:
               InviteFriendsControl.getInstance().openPanel();
               break;
            case 107:
               break;
            case 108:
               GoldWeaponRiseControl.getInstance().openPanel();
               break;
            case 109:
               NewPlayerSaveControl.getInstance().openPanel();
               break;
            case 110:
               WeekActivityLimitControl.getInstance().openPanel();
               break;
            case 111:
               VeteranReturnControl.getInstance().checkOpenPanel();
               break;
            case 112:
               ChargeRewardControl.getInstance().openPanel();
               break;
            case 113:
               WuDaoControl.getInstance().openPanel();
               break;
            case 114:
               signalChargeControl.getInstance().openPanel();
               break;
            case 117:
            case 128:
               BookAppointPanelControl.getInstance().openPanel();
               break;
            case 118:
               TelPhoneRewardControl.getInstance().openPanel();
               break;
            case 119:
               ThirteenHoursControl.getInstance().openPanel();
               break;
            case 122:
               TaoYuanFuLiControl.getInstance().openPanel();
               break;
            case 123:
               SevenDayControl.getInstance().openPanel();
               break;
            case 124:
               AdventureContractControl.getInstance().openPanel();
               break;
            case 126:
               MoonReunionControl.getInstance().openPanel();
               break;
            case 125:
               ChangChengControl.getInstance().openPanel();
               break;
            case 127:
               MiZangControl.getInstance().openPanel();
               break;
            case 129:
               FireWorkControl.getInstance().opneEnterPanel();
               break;
            case 130:
               DrawLotsControl.getInstance().openPanel();
               break;
            case 131:
               DesperatePassControl.getInstance().openPanel();
               break;
            case 132:
               NewYear2026Control.getInstance().openPanel();
               break;
            case 133:
               XiLeYuanXiaoControl.getInstance().openPanel();
               break;
            case 134:
               NewYearChargeControl.getInstance().openPanel();
               break;
            case 135:
               GuardianHeartControl.getInstance().openPanel();
               break;
            case 136:
               SportGameThirdControl.getInstance().openChiBiPanel();
               break;
            case 138:
               YunTaiControl.getInstance().openPanel();
               break;
            case 139:
               ActivityControl.getInstance().openDoubleMaterialPanel();
               break;
            case 140:
               QiHunPassControl.getInstance().openPanel();
               break;
            case 116:
               ZhenZhangLiaoControl.getInstance().openPanel();
               break;
            case 141:
               ChaosDemoControl.getInstance().openPanel();
         }
      }
   }
}

