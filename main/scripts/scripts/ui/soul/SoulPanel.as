package ui.soul
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.WuShuangTrainPanel.WuShuangTrainControl;
   import func.awakeWeaponSystem.WeaponSystemControl;
   import func.godWeapon.GodWeaponControl;
   import func.newOrbment.NewOrbmentControl;
   import func.soulSkin.SoulSkinControl;
   import func.traveler.TravelerControll;
   import newFunc.deityWeapon.DeityWeaponControl;
   import newFunc.deityWeapon.DeityWeaponSend;
   import newFunc.soulStory.SoulStoryControl;
   import newFunc.soulStory.SoulStoryData;
   import ui.activity.PromptMsgCanCallBack;
   import ui.godcatch.CatchGodData;
   import ui.godcatch.GodCatchControl;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.prompt.PromptControl;
   import ui.soul.beast.BeastBrokenPanel;
   import ui.soul.beast.BeastInfoPanel;
   import ui.soul.beast.BeastLevelUpPanel;
   import ui.soul.deityWeapon.DeityWeaponPanel;
   import ui.soul.foundSoul.FoundSoulPanel;
   import ui.soul.godSelected.GodSelectedPanel;
   import ui.soul.passiveSkill.PassiveSkillControl;
   import ui.soul.rebirth.SoulRebirthPanel;
   import ui.soul.soulInfo.SoulAttrPanel;
   import ui.soul.soulInfo.SoulAvatarPanel;
   import ui.soul.soulInfo.SoulBackPackPanel;
   import ui.soul.soulInfo.SoulForcePanel;
   import ui.soul.soulInfo.SoulPowerImproveQuality;
   import ui.soul.soulInfo.SoulSkillPanel;
   import ui.soul.soulInfo.weaponAwake.SoulWeaponPanel;
   import ui.soul.soulInfo.weaponSoul.InscriptionPanel;
   import ui.soul.soulInfo.weaponSoul.SoulTreasureControl;
   import ui.soul.soulInfo.weaponSoul.WeaponSoulPanel;
   import ui.soul.soulInfo.weaponSoul.soulTreasure.SoulTreasureBackpackSmallPanel;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.group.F_numGroup;
   import uiComponent.tip.F_itemTip;
   import uiComponent.tip.F_weaponSoulTips;
   import wx.core.UIComponent;
   import wx.events.ItemClickEvent;
   
   public class SoulPanel extends UIComponent
   {
      
      private const TabArr:Array = ["SoulAttr","BackPack","SoulSkill","SoulForce","SoulWeapon","SoulGodWeapon","SoulRebirth","BeastInfo","DeityWeapon","FoundSoul"];
      
      private const MOVIE_OK_X:int = 400;
      
      private const MOVIE_OK_Y:int = 200;
      
      private var m_mainView:MovieClip;
      
      private var m_closeBtn:F_button;
      
      private var m_soulAttr:SoulAttrPanel;
      
      private var m_soulAvatar:SoulAvatarPanel;
      
      private var m_soulSkill:SoulSkillPanel;
      
      private var m_soulBackPack:SoulBackPackPanel;
      
      private var m_soulForce:SoulForcePanel;
      
      private var m_soulAttrLockHint:SoulAttrLockHint;
      
      private var m_soulWeaponBtnUnLock:SimpleButton;
      
      private var m_soulSpiritBtn:SimpleButton;
      
      private var m_weaponSoulShow:MovieClip;
      
      private var m_weaponSoulTips:F_weaponSoulTips;
      
      private var m_soulAttrBtn:SimpleButton;
      
      private var m_soulForceBtn:SimpleButton;
      
      private var m_soulOrbmentBtn:SimpleButton;
      
      private var m_soulSkinBtn:SimpleButton;
      
      private var m_soulStoryBtn:SimpleButton;
      
      private var m_soulRebirthBtn:SimpleButton;
      
      private var m_btnGodWeapon:SimpleButton;
      
      private var m_soulWeapon:SoulWeaponPanel;
      
      private var m_soulGodSelected:GodSelectedPanel;
      
      private var m_soulGodWeapon:SoulGodWeaponPanel;
      
      private var m_soulRebirth:SoulRebirthPanel;
      
      private var m_beastPanel:BeastInfoPanel;
      
      private var m_soulTreasure:SoulTreasureBackpackSmallPanel;
      
      private var m_soulCombatEff:F_numGroup;
      
      private var m_isLoadComplete:Boolean = false;
      
      private var m_tabBar:F_tabBar;
      
      private var m_btnInscription:MovieClip;
      
      private var m_weaponSoul:WeaponSoulPanel;
      
      private var m_inscriptionPanel:InscriptionPanel;
      
      private var m_mcWeaponSoulOK:MovieClip;
      
      private var m_mcInscriptionOK:MovieClip;
      
      private var m_fzWashBtn:SimpleButton;
      
      private var m_shWashBtn:SimpleButton;
      
      private var m_shTip:F_itemTip;
      
      private var m_fzTip:F_itemTip;
      
      private var m_showFzWashBtn:Boolean;
      
      private var m_showShWashBtn:Boolean;
      
      private var m_beastBtn:SimpleButton;
      
      private var m_mcSkinTage:MovieClip;
      
      private var m_beastLevelPanel:BeastLevelUpPanel;
      
      private var m_beastBrokenPanel:BeastBrokenPanel;
      
      private var m_deityWeaponPanel:DeityWeaponPanel;
      
      private var m_deityWeaponBtn:SimpleButton;
      
      private var m_foundSoulPanel:FoundSoulPanel;
      
      private var m_foundSoulBtn:SimpleButton;
      
      private var m_wuShuangTrainBtn:SimpleButton;
      
      private var m_soulPowerImproveQuality:SoulPowerImproveQuality;
      
      private var m_improveData:Object;
      
      private var m_god_selected_soul:Array;
      
      public function SoulPanel()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Soul_Panel_Res") as MovieClip;
         m_mainView.y = 20;
         addElement(m_mainView);
         m_soulWeapon = new SoulWeaponPanel(null,this);
         m_soulWeapon.startLoad();
         m_soulWeapon.visible = false;
         m_soulWeapon.x = 150;
         m_soulWeapon.y = 35;
         m_soulGodSelected = new GodSelectedPanel(null,this);
         m_soulGodSelected.startLoad();
         m_soulGodSelected.visible = false;
         m_soulAttr = new SoulAttrPanel(m_mainView["fla_mcSoulAttrPanel"]);
         m_soulAvatar = new SoulAvatarPanel(m_mainView["fla_mcSoulAvatar"]);
         m_soulForce = new SoulForcePanel(m_mainView["fla_mcSoulForce"]);
         m_soulGodWeapon = new SoulGodWeaponPanel(m_mainView["fla_mcGodWeaponPanel"],this);
         m_soulRebirth = new SoulRebirthPanel(m_mainView["fla_mcRebirthPanel"]);
         m_closeBtn = new F_button(m_mainView["fla_btnClose"]);
         m_soulAttrBtn = m_mainView["fla_mcSoulAvatar"]["fla_btnSoulAttr"];
         m_soulForceBtn = m_mainView["fla_mcSoulAvatar"]["fla_btnSoulForce"];
         m_btnGodWeapon = m_mainView["fla_mcSoulAvatar"]["fla_btnGodWeapon"];
         m_soulOrbmentBtn = m_mainView["fla_mcSoulAvatar"]["fla_btnOrbment"];
         m_soulOrbmentBtn.addEventListener("click",onOrbmentBtnClick);
         m_soulSkinBtn = m_mainView["fla_mcSoulAvatar"]["fla_btnSkin"];
         m_soulSkinBtn.addEventListener("click",onSkinBtnClick);
         m_beastPanel = new BeastInfoPanel(m_mainView["fla_mcBeastPanel"]);
         m_beastPanel.visible = false;
         m_beastBtn = m_mainView["fla_mcSoulAvatar"]["fla_btnBeast"];
         m_deityWeaponPanel = new DeityWeaponPanel(m_mainView["fla_mcDeityWeaponPanel"]);
         m_deityWeaponPanel.visible = false;
         m_deityWeaponBtn = m_mainView["fla_mcSoulAvatar"]["fla_btnDeityWeapon"];
         m_foundSoulPanel = new FoundSoulPanel(m_mainView["fla_mcFoundSoulPanel"]);
         m_foundSoulPanel.visible = false;
         m_foundSoulBtn = m_mainView["fla_mcSoulAvatar"]["fla_btnFoundSoul"];
         m_wuShuangTrainBtn = m_mainView["fla_mcSoulAvatar"]["fla_btnWuShuangTrain"];
         m_wuShuangTrainBtn.addEventListener("click",onTrainBtnClick);
         m_soulStoryBtn = m_mainView["fla_mcSoulAvatar"]["fla_btnSoulStory"];
         m_soulStoryBtn.addEventListener("click",onStoryBtnClick);
         m_soulRebirthBtn = m_mainView["fla_mcSoulAvatar"]["fla_btnRebirth"];
         m_shWashBtn = m_mainView["fla_mcSoulAvatar"]["fla_shWashBtn"];
         m_shWashBtn.visible = m_showShWashBtn;
         m_shWashBtn.addEventListener("click",onWashBtnClick);
         m_fzWashBtn = m_mainView["fla_mcSoulAvatar"]["fla_fzWashBtn"];
         m_fzWashBtn.visible = m_showFzWashBtn;
         m_fzWashBtn.addEventListener("click",onWashBtnClick);
         m_shTip = new F_itemTip(m_shWashBtn);
         m_fzTip = new F_itemTip(m_fzWashBtn);
         m_shTip.tipContent = "行者技能：守护\n\n释放条件：受到过高伤害\n\n消耗内力：0\n\n消耗护盾减免所受的伤害，减免比例与受到的伤害成正比，护盾破碎时会受到保护";
         m_fzTip.tipContent = "行者技能：放逐\n\n释放条件：怒气达到满值\n\n消耗内力：10\n\n将受到的伤害转化为怒火，怒发冲冠时击飞敌人，之后短期内提升攻击";
         m_mcSkinTage = m_mainView["fla_mcSkinTage"];
         m_soulWeaponBtnUnLock = m_mainView["fla_mcSoulAvatar"]["fla_btnWeaponUnLock"];
         m_soulWeaponBtnUnLock.visible = false;
         m_soulSpiritBtn = m_mainView["fla_mcSoulAvatar"]["fla_btnSpirt"];
         m_soulSpiritBtn.visible = false;
         m_weaponSoulShow = m_mainView["fla_mcSoulAvatar"]["fla_mcWeaponSoul"];
         m_weaponSoulShow.buttonMode = true;
         m_weaponSoulShow.addEventListener("click",onWeaponSoulClicked);
         m_weaponSoulTips = new F_weaponSoulTips(m_weaponSoulShow);
         pushMovingObject(m_weaponSoulShow);
         m_soulCombatEff = new F_numGroup(m_mainView["fla_mcCombatEff"]);
         m_soulAttrLockHint = new SoulAttrLockHint(m_mainView["fla_mcLockHint"]);
         m_weaponSoul = new WeaponSoulPanel(m_mainView["fla_mcGodWeaponPanel"]["fla_mcWeaponSoulPanel"],this,m_soulGodWeapon);
         m_weaponSoul.visible = false;
         m_inscriptionPanel = new InscriptionPanel(m_mainView["fla_mcGodWeaponPanel"]["fla_mcInscriptionPanel"],this,m_soulGodWeapon);
         m_inscriptionPanel.visible = false;
         m_soulTreasure = new SoulTreasureBackpackSmallPanel(m_mainView["fla_mcGodWeaponPanel"]["fla_mcSoulTreasure"],this);
         m_soulTreasure.visible = false;
         m_mcWeaponSoulOK = Global.g_ResourcesManager.getResForDisObj("SoulInfoPanel_WeaponSoul_OK") as MovieClip;
         m_mcWeaponSoulOK.stop();
         m_mcWeaponSoulOK.visible = false;
         m_mcWeaponSoulOK.x = 400;
         m_mcWeaponSoulOK.y = 200;
         Global.g_SceneManager.addChildToScene(m_mcWeaponSoulOK,10);
         m_mcInscriptionOK = Global.g_ResourcesManager.getResForDisObj("SoulInfoPanel_Inscription_OK") as MovieClip;
         m_mcInscriptionOK.stop();
         m_mcInscriptionOK.visible = false;
         Global.g_SceneManager.addChildToScene(m_mcInscriptionOK,10);
         m_mcInscriptionOK.x = 400;
         m_mcInscriptionOK.y = 200;
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_soulAttrBtn,TabArr[0]);
         m_tabBar.pushSimpleBtn(m_soulForceBtn,TabArr[3]);
         m_tabBar.pushSimpleBtn(m_btnGodWeapon,TabArr[5]);
         m_tabBar.pushSimpleBtn(m_soulRebirthBtn,TabArr[6]);
         m_tabBar.pushSimpleBtn(m_beastBtn,TabArr[7]);
         m_tabBar.pushSimpleBtn(m_deityWeaponBtn,TabArr[8]);
         m_tabBar.pushSimpleBtn(m_foundSoulBtn,TabArr[9]);
         m_tabBar.addEventListener("itemClick",onTabClickHandler);
         m_soulWeaponBtnUnLock.addEventListener("click",onOldWeaponSoulClicked);
         m_soulSpiritBtn.addEventListener("click",onSoulSpiritClicked);
         m_closeBtn.addEventListener("click",onCloseBtnClick);
         m_soulAvatar.addEventListener("change",onSoulSlotChange);
         m_tabBar.selectIndex = 1;
         initBackGround();
         m_isLoadComplete = true;
         m_beastLevelPanel = new BeastLevelUpPanel(null,this);
         m_beastLevelPanel.visible = false;
         m_beastLevelPanel.x = 158;
         m_beastLevelPanel.y = 36;
         m_beastBrokenPanel = new BeastBrokenPanel(null,this);
         m_beastBrokenPanel.visible = false;
         m_beastBrokenPanel.x = 158;
         m_beastBrokenPanel.y = 36;
         m_soulPowerImproveQuality = new SoulPowerImproveQuality(null,this);
         m_soulPowerImproveQuality.visible = false;
         m_soulPowerImproveQuality.x = 158;
         m_soulPowerImproveQuality.y = 36;
         addElement(m_mainView);
         m_mainView.addChild(m_beastLevelPanel.content);
         m_mainView.addChild(m_beastBrokenPanel.content);
         m_mainView.addChild(m_soulPowerImproveQuality.content);
      }
      
      public function openBeastLevelPanel(param1:Array) : void
      {
         if(this.m_beastLevelPanel)
         {
            this.m_beastLevelPanel.refresh(param1);
            this.m_beastLevelPanel.visible = true;
         }
      }
      
      public function closeBeastLevelPanel() : void
      {
         if(this.m_beastLevelPanel)
         {
            this.m_beastLevelPanel.visible = false;
         }
      }
      
      public function openBeastBrokenPanel(param1:Array) : void
      {
         if(this.m_beastBrokenPanel)
         {
            this.m_beastBrokenPanel.refresh(param1);
            this.m_beastBrokenPanel.visible = true;
         }
      }
      
      public function closeBeastBrokenPanel() : void
      {
         if(this.m_beastBrokenPanel)
         {
            this.m_beastBrokenPanel.visible = false;
         }
      }
      
      public function openImproveQualityPanel(param1:Object) : void
      {
         if(this.m_soulPowerImproveQuality)
         {
            m_improveData = param1;
            this.m_soulPowerImproveQuality.refresh(param1);
            this.m_soulPowerImproveQuality.visible = true;
         }
      }
      
      public function updateImproveQualityPanel() : void
      {
         if(this.m_soulPowerImproveQuality)
         {
            this.m_soulPowerImproveQuality.refresh(m_improveData);
         }
      }
      
      public function closeImproveQualityPanel() : void
      {
         if(this.m_soulPowerImproveQuality)
         {
            this.m_soulPowerImproveQuality.visible = false;
         }
      }
      
      private function onOrbmentBtnClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(GameData.me.maxSoulLevel < 40)
         {
            _loc3_ = "最高武魂等级没有达到<font color=\'#ff0000\'>40</font>级,无法进行星魂能力提升";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",3);
            _loc2_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         NewOrbmentControl.getInstance().openOrbmentPanel();
         NewOrbmentControl.getInstance().setCurrentPanel(1);
         NewOrbmentControl.getInstance().changeSlot(SoulModel.getInstance().getCurSoulId());
      }
      
      private function onSkinBtnClick(param1:MouseEvent) : void
      {
         SoulSkinControl.getInstance().changeSlot(SoulModel.getInstance().getCurSoulId());
         SoulSkinControl.getInstance().openSkinPanel();
      }
      
      private function onTrainBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:SoulSlotData = null;
         _loc2_ = SoulModel.getInstance().curShowSoul;
         WuShuangTrainControl.getInstance().openPanel(_loc2_.ball.itemId);
      }
      
      private function onStoryBtnClick(param1:MouseEvent) : void
      {
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(SoulModel.getInstance().getCurSoulId());
         var _loc2_:SoulStoryData = SoulStoryControl.getInstance().getStoryDataById(_loc3_.ball.id);
         if(_loc2_)
         {
            SoulStoryControl.getInstance().m_soulStory = _loc2_;
            SoulStoryControl.getInstance().openPanel();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("敬请期待");
         }
      }
      
      private function onWashBtnClick(param1:MouseEvent) : void
      {
         if(SoulModel.getInstance().curShowSoul.ball.iTraveler > 1)
         {
            TravelerControll.instance.onOpenWashPanel();
         }
      }
      
      private function initBackGround() : void
      {
         graphics.beginFill(0,0);
         graphics.drawRect(0,0,700,570);
         graphics.endFill();
      }
      
      public function updateSoulAvatar(param1:LocalEvent) : void
      {
         m_soulAvatar.upateSoulAvatar();
      }
      
      public function update(param1:Boolean = true) : void
      {
         m_soulAttr.update();
         m_soulAvatar.upateSoulAvatar();
         updateWeaponBtn();
         if(param1)
         {
            m_tabBar.selectIndex = 1;
         }
         m_soulCombatEff.NumValue = SoulAttrCalculater.getInstance().combat;
      }
      
      public function updateCombatEff() : void
      {
         m_soulCombatEff.NumValue = SoulAttrCalculater.getInstance().combat;
      }
      
      public function updateWeaponBtn() : void
      {
         var _loc7_:int = 0;
         if(isPopUp == false)
         {
            return;
         }
         this.m_soulSpiritBtn.visible = false;
         var _loc6_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(SoulModel.getInstance().curShowSoul.ball.itemId);
         if(WeaponSystemControl.getInstance().checkIsOpen())
         {
            if(SoulModel.getInstance().curShowSoul == null)
            {
               PromptControl.getInstance().debugText("有错，截屏",1);
               return;
            }
            if(SoulModel.getInstance().curShowSoul.ball.awakeLevel >= 0)
            {
               m_soulWeaponBtnUnLock.visible = true;
            }
            else
            {
               m_soulWeaponBtnUnLock.visible = false;
               if(_loc6_.awakeType == 2)
               {
                  m_soulWeaponBtnUnLock.visible = SoulModel.getInstance().curShowSoul.ball.awakeLevel > 0;
               }
            }
            this.m_soulSpiritBtn.visible = canShowGodSelectedEntry();
         }
         else
         {
            m_soulWeaponBtnUnLock.visible = false;
            this.m_soulSpiritBtn.visible = false;
         }
         var _loc1_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         var _loc8_:int = int(_loc1_.ball.weaponSoulLevel);
         if(_loc1_.ball.weaponSoulLevel > 0)
         {
            m_weaponSoulShow.gotoAndStop(_loc1_.ball.weaponSoulType);
            m_weaponSoulShow.visible = true;
            m_weaponSoulTips.tipContent = GodWeaponControl.getInstance().getWeaponSoulTips(_loc1_.ball,0);
            m_weaponSoulTips.compareContent = GodWeaponControl.getInstance().getWeaponSoulTips(_loc1_.ball,1,10);
         }
         else
         {
            m_weaponSoulShow.visible = false;
         }
         m_showFzWashBtn = _loc1_.ball.iTraveler == 3;
         m_showShWashBtn = _loc1_.ball.iTraveler == 2;
         m_fzWashBtn.visible = m_showFzWashBtn;
         m_shWashBtn.visible = m_showShWashBtn;
         var _loc3_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(_loc1_.ball.itemId);
         m_soulRebirthBtn.visible = _loc3_.rebirth == 1 && _loc1_.ball.quality >= 3;
         this.m_deityWeaponBtn.visible = _loc3_.deityWeaponId > 0;
         m_foundSoulBtn.visible = _loc3_.soulCastingItem > 0 && _loc1_.ball.quality >= 3;
         m_wuShuangTrainBtn.visible = SoulSkillControl.getInstance().checkPeerlessBall(SoulModel.getInstance().curShowSoul.ball);
         var _loc5_:Boolean = _loc3_.rebirth == 1 && _loc1_.ball.quality >= 3;
         var _loc4_:Boolean = _loc3_.deityWeaponId > 0;
         if(_loc5_)
         {
            if(_loc4_)
            {
               m_deityWeaponBtn.y = 220;
               m_foundSoulBtn.y = 180;
            }
            else
            {
               m_foundSoulBtn.y = 230;
            }
         }
         else if(_loc4_)
         {
            m_deityWeaponBtn.y = 265;
            m_foundSoulBtn.y = 230;
         }
         else
         {
            m_foundSoulBtn.y = 270;
         }
         var _loc2_:SoulStoryData = SoulStoryControl.getInstance().getStoryDataById(_loc1_.ball.id);
         m_soulStoryBtn.visible = _loc2_ != null;
         if(_loc1_.ball.soulSkinItem > 0 && _loc3_.skinList)
         {
            m_mcSkinTage.visible = true;
            _loc7_ = 0;
            while(_loc7_ < _loc3_.skinList.length)
            {
               if(_loc1_.ball.soulSkinItem == _loc3_.skinList[_loc7_][0])
               {
                  m_mcSkinTage.gotoAndStop(_loc3_.skinList[_loc7_][3]);
                  break;
               }
               _loc7_++;
            }
         }
         else
         {
            m_mcSkinTage.visible = false;
         }
      }
      
      public function switchTab(param1:uint) : void
      {
         m_tabBar.selectIndex = param1;
      }
      
      public function updateCurView(param1:Boolean = false) : void
      {
         var _loc2_:int = 0;
         if(m_soulGodSelected && m_soulGodSelected.visible == true || m_soulAttrLockHint.showType >= 3)
         {
            m_soulGodSelected.visible = false;
            m_tabBar.setSelectIndexWithoutDispatchEvent(1);
            m_tabBar.selectIndex = 3;
         }
         else
         {
            m_soulAttrLockHint.showHint(0);
            _loc2_ = int(m_tabBar.selectIndex);
            m_tabBar.selectIndex = 1;
            if(_loc2_ < 4)
            {
               m_tabBar.selectIndex = _loc2_;
            }
            if(param1 && _loc2_ >= 4)
            {
               m_tabBar.selectIndex = 1;
            }
         }
         m_soulAttr.update();
         m_soulAvatar.upateSoulAvatar();
         updateWeaponBtn();
         m_soulCombatEff.NumValue = SoulAttrCalculater.getInstance().combat;
         if(m_weaponSoul.visible == true)
         {
            m_weaponSoul.Update();
         }
         if(m_inscriptionPanel.visible == true)
         {
            m_inscriptionPanel.Update();
            m_soulGodWeapon.setGodWeaponTips("洗出更多本国铭文可增加战斗力");
         }
         if(m_soulTreasure.visible == true)
         {
            m_soulTreasure.Update(1);
         }
      }
      
      private function onTabClickHandler(param1:ItemClickEvent) : void
      {
         var _loc3_:SoulSlotData = null;
         var _loc2_:String = param1.label;
         if(_loc2_ != TabArr[4])
         {
            initAllPanel();
         }
         else
         {
            m_soulAttrLockHint.showHint(0);
         }
         _loc3_ = SoulModel.getInstance().curShowSoul;
         if(_loc3_.ball == null)
         {
            m_weaponSoul.visible = false;
            m_inscriptionPanel.visible = false;
            m_soulTreasure.visible = false;
            m_soulGodWeapon.visible = false;
            SoulControl.getInstance().closePanel();
            return;
         }
         switch(_loc2_)
         {
            case TabArr[0]:
               m_soulAttr.visible = true;
               m_soulAttr.update();
               m_soulForceBtn.visible = true;
               break;
            case TabArr[1]:
               m_soulBackPack.visible = true;
               m_soulBackPack.openInit();
               break;
            case TabArr[2]:
               m_soulSkill.visible = true;
               m_soulSkill.openInit();
               break;
            case TabArr[3]:
               if(_loc3_.ball.getExtendAbilityIndex() <= 0)
               {
                  m_soulAttrLockHint.showHint(1);
                  m_soulAttrBtn.visible = true;
               }
               else
               {
                  m_soulAttrBtn.visible = true;
                  m_soulForce.visible = true;
                  m_soulForce.update();
               }
               break;
            case TabArr[4]:
               m_tabBar.clearSelectItem();
               if(m_soulWeapon.visible == true || m_soulGodSelected.visible == true)
               {
                  m_soulAttr.visible = true;
                  m_soulAttr.update();
                  m_soulForceBtn.visible = true;
                  m_soulAttrBtn.visible = false;
                  m_soulWeapon.visible = false;
                  m_soulGodSelected.visible = false;
               }
               else
               {
                  onAwakeUpBtnClick();
               }
               break;
            case TabArr[5]:
               m_soulGodWeapon.visible = true;
               if(!m_weaponSoul.visible && !m_inscriptionPanel.visible)
               {
                  godWeaponShow = true;
               }
               m_soulGodWeapon.Update();
               m_soulAttrBtn.visible = true;
               break;
            case TabArr[6]:
               m_soulRebirth.visible = true;
               m_soulAttrBtn.visible = true;
               m_soulRebirth.update();
               break;
            case TabArr[7]:
               m_beastPanel.visible = true;
               m_soulAttrBtn.visible = true;
               m_beastPanel.update(true);
               break;
            case TabArr[8]:
               DeityWeaponControl.getInstance().deityWeaponList = [];
               DeityWeaponSend.requestBagData();
               this.m_deityWeaponPanel.visible = true;
               m_soulAttrBtn.visible = true;
               break;
            case TabArr[9]:
               this.m_foundSoulPanel.visible = true;
               m_soulAttrBtn.visible = true;
               m_foundSoulPanel.refresh();
         }
      }
      
      public function refreshBeastPanel(param1:Boolean = false) : void
      {
         if(this.m_beastPanel)
         {
            this.m_beastPanel.refresh(param1);
         }
      }
      
      public function refreshBeastBattle() : void
      {
         if(this.m_beastPanel)
         {
            this.m_beastPanel.refreshBattleMC();
            this.m_beastPanel.refreshBattleStatus();
         }
         SoulControl.getInstance().updateSoulAttr(false);
      }
      
      public function refreshDeityWeapon() : void
      {
         if(this.m_deityWeaponPanel)
         {
            this.m_deityWeaponPanel.refresh();
         }
      }
      
      public function refreshFoundSoulPanel() : void
      {
         if(this.m_foundSoulPanel)
         {
            this.m_foundSoulPanel.refresh();
         }
      }
      
      public function deityWeaponDecompose() : void
      {
         if(this.m_deityWeaponPanel)
         {
            this.m_deityWeaponPanel.refreshWeaponList(false);
         }
      }
      
      private function initAllPanel() : void
      {
         m_soulWeapon.visible = false;
         m_soulGodSelected.visible = false;
         m_soulAttr.visible = false;
         m_soulForce.visible = false;
         m_soulGodWeapon.visible = false;
         m_soulAttrBtn.visible = false;
         m_soulForceBtn.visible = false;
         m_soulRebirth.visible = false;
         m_beastPanel.visible = false;
         m_deityWeaponPanel.visible = false;
         m_foundSoulPanel.visible = false;
         m_soulAttrLockHint.showHint(0);
         m_soulGodWeapon.setGodWeaponTips("提升器灵等阶可发挥神器全部实力");
      }
      
      private function getOneGodSelectedSoul() : String
      {
         var _loc1_:SoulSlotXmlData = null;
         if(!m_god_selected_soul)
         {
            m_god_selected_soul = SoulModel.getInstance().getGodSelectedSouls();
         }
         if(m_god_selected_soul)
         {
            _loc1_ = m_god_selected_soul[int(Math.random() * m_god_selected_soul.length)];
            if(_loc1_)
            {
               return _loc1_.name;
            }
         }
         return "貂蝉";
      }
      
      private function onAwakeUpBtnClick(param1:Event = null) : void
      {
         var _loc2_:SoulSlotXmlData = null;
         var _loc3_:PropBaseData = SoulModel.getInstance().curShowSoul.ball;
         switch(int(_loc3_.awakeLevel) - -2)
         {
            case 0:
               if(GameData.me.maxSoulLevel < 50)
               {
                  m_soulAttr.visible = false;
                  m_soulForce.visible = false;
                  m_soulAttrLockHint.showHint(3);
                  return;
               }
               _loc2_ = GameData.g_soulKeyBox.getValue(_loc3_.itemId);
               if(_loc2_ && _loc2_.weaponGhostOpen)
               {
                  this.openGodSelectedWeapon();
               }
               else
               {
                  m_soulAttr.visible = false;
                  m_soulForce.visible = false;
                  m_soulAttrLockHint.showHint(4);
               }
               break;
            case 1:
               if(!SoulControl.getInstance().checkAwakeUseItem())
               {
                  m_tabBar.selectIndex = 1;
               }
               break;
            default:
               this.openSoulWeapon();
         }
      }
      
      public function openSoulWeapon() : void
      {
         m_soulWeapon.visible = true;
         m_soulGodSelected.visible = false;
         m_soulForce.visible = false;
         m_soulAttrBtn.visible = true;
         m_soulForceBtn.visible = false;
         m_soulWeapon.update(SoulModel.getInstance().curShowSoul);
      }
      
      public function openGodSelectedWeapon() : void
      {
         if(!checkCanOpenGodSelected())
         {
            return;
         }
         m_soulWeapon.visible = false;
         m_soulGodSelected.visible = true;
         m_soulAttr.visible = false;
         m_soulForce.visible = false;
         m_soulAttrBtn.visible = true;
         m_soulForceBtn.visible = false;
      }
      
      private function onSoulSpiritClicked(param1:MouseEvent) : void
      {
         if(checkCanOpenGodSelected())
         {
            m_soulGodSelected.visible = true;
            m_soulGodSelected.update();
         }
      }
      
      private function checkCanOpenGodSelected() : Boolean
      {
         var _loc3_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         if(!_loc3_ || !_loc3_.ball)
         {
            return false;
         }
         var _loc2_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc3_.ball.itemId);
         if(!_loc2_ || !_loc2_.weaponGhostOpen)
         {
            m_soulAttr.visible = false;
            m_soulForce.visible = false;
            m_soulAttrLockHint.showHint(4);
            return false;
         }
         if(canShowGodSelectedEntry())
         {
            return true;
         }
         var _loc1_:CatchGodData = GodCatchControl.instance.getCatchGodDataBySoulId(_loc3_.ball.itemId);
         if(!_loc1_ || _loc1_.IsOpen != 1)
         {
            PromptControl.getInstance().autoDestroyText("当前武魂未开放器魂功能");
            return false;
         }
         return true;
      }
      
      private function canShowGodSelectedEntry() : Boolean
      {
         var _loc1_:CatchGodData = null;
         var _loc2_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         if(!_loc2_ || !_loc2_.ball)
         {
            return false;
         }
         _loc1_ = GodCatchControl.instance.getCatchGodDataBySoulId(_loc2_.ball.itemId);
         if(!_loc1_)
         {
            return false;
         }
         if(_loc1_.IsOpen == 1)
         {
            return true;
         }
         return hasAnyGodSelectedData(_loc2_.ball);
      }
      
      private function hasAnyGodSelectedData(param1:PropBaseData) : Boolean
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         if(!param1 || !param1.weaponGhost)
         {
            return false;
         }
         _loc3_ = 1;
         while(_loc3_ < param1.weaponGhost.length)
         {
            _loc2_ = param1.weaponGhost[_loc3_];
            if(_loc2_ && _loc2_.length > 0)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      private function onOldWeaponSoulClicked(param1:MouseEvent) : void
      {
         var _loc4_:SoulSlotData = null;
         var _loc3_:PropBaseData = null;
         _loc4_ = SoulModel.getInstance().curShowSoul;
         var _loc2_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc4_.ball.itemId);
         if(_loc4_.itemId == 10045)
         {
            this.openSoulWeapon();
         }
         else if(_loc2_.awakeType == 2)
         {
            PassiveSkillControl.getInstance().openPassiveSKillPanel();
         }
         else
         {
            _loc3_ = SoulModel.getInstance().curShowSoul.ball;
            switch(_loc3_.awakeLevel.toString())
            {
               case "-2":
                  if(GameData.me.maxSoulLevel < 50)
                  {
                     return;
                  }
                  break;
               case "-1":
                  break;
               default:
                  m_soulWeapon.visible = true;
                  m_soulWeapon.update(SoulModel.getInstance().curShowSoul);
            }
         }
      }
      
      private function onSoulSlotChange(param1:Event) : void
      {
         updateCurView();
      }
      
      private function onCloseBtnClick(param1:MouseEvent) : void
      {
         m_weaponSoul.visible = false;
         m_inscriptionPanel.visible = false;
         m_soulTreasure.visible = false;
         m_soulGodWeapon.visible = false;
         SoulControl.getInstance().closePanel();
      }
      
      private function onWeaponSoulClicked(param1:MouseEvent) : void
      {
         switchTab(3);
         OpenWeaponSoul();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         SoulModel.getInstance().curShowSoul = null;
         m_soulAttr.destroy();
         m_soulForce.destroy();
         if(m_soulGodSelected)
         {
            m_soulGodSelected.visible = false;
            m_soulGodSelected.removeInit();
         }
      }
      
      public function enableWeaponSystem(param1:Boolean) : void
      {
         if(m_isLoadComplete)
         {
            m_mainView.addChild(m_soulWeapon.content);
            updateWeaponBtn();
         }
      }
      
      public function enableGodSelectedWeapon(param1:Boolean) : void
      {
         if(m_isLoadComplete)
         {
            m_mainView.addChild(m_soulGodSelected.content);
            updateWeaponBtn();
         }
      }
      
      public function updateWeaponPanel() : void
      {
         updateWeaponBtn();
         if(m_soulWeapon && m_soulWeapon.visible)
         {
            m_soulWeapon.update(SoulModel.getInstance().curShowSoul);
         }
      }
      
      public function updateGodSelectedPanel() : void
      {
         this.updateWeaponBtn();
         if(m_soulGodSelected && m_soulGodSelected.visible)
         {
            m_soulGodSelected.update();
         }
      }
      
      public function startStarMovie(param1:int = 0) : void
      {
         if(m_soulWeapon && m_soulWeapon.visible)
         {
            switch(param1)
            {
               case 0:
                  m_soulWeapon.startStarUpMovie();
                  break;
               case 1:
                  m_soulWeapon.startStarFullMovie();
            }
         }
      }
      
      public function OpenWeaponSoul() : void
      {
         m_weaponSoul.visible = true;
         godWeaponShow = false;
         m_weaponSoul.Update();
      }
      
      public function OpenInscription() : void
      {
         m_inscriptionPanel.visible = true;
         godWeaponShow = false;
         m_inscriptionPanel.Update();
         m_soulGodWeapon.setGodWeaponTips("洗出更多本国铭文可增加战斗力");
      }
      
      public function OpenSoulTreasureSmallBackpack(param1:int) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(SoulTreasureControl.getInstance.ReadDataOK == false)
         {
            _loc3_ = "正在获取异宝数据,请稍等";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",3);
            _loc2_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         m_soulTreasure.visible = true;
         m_soulTreasure.position = param1;
         m_soulTreasure.Update(0);
      }
      
      public function set godWeaponShow(param1:Boolean) : void
      {
         m_soulGodWeapon.godWeaponShow = param1;
      }
      
      public function weaponSoulOK() : void
      {
         m_mcWeaponSoulOK.visible = true;
         m_mcWeaponSoulOK.addFrameScript(m_mcWeaponSoulOK.totalFrames - 1,OnWeaponSoulOKEnd);
         m_mcWeaponSoulOK.gotoAndPlay(1);
      }
      
      public function inscriptionOK() : void
      {
         m_mcInscriptionOK.visible = true;
         m_mcInscriptionOK.addFrameScript(m_mcInscriptionOK.totalFrames - 1,OnInscriptionOKEnd);
         m_mcInscriptionOK.gotoAndPlay(1);
      }
      
      private function OnWeaponSoulOKEnd() : void
      {
         m_mcWeaponSoulOK.visible = false;
         m_mcWeaponSoulOK.stop();
      }
      
      private function OnInscriptionOKEnd() : void
      {
         m_mcInscriptionOK.visible = false;
         m_mcInscriptionOK.stop();
      }
      
      public function updateRebirthPanel() : void
      {
         m_soulRebirth.update();
      }
      
      public function updateSealAddPointData(param1:Boolean = true) : void
      {
         m_soulRebirth.updateAddPointData(param1);
      }
   }
}

