package ui.soul
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.HintTextControl;
   import control.data.DataBackpackControl;
   import control.data.DataSoulControl;
   import control.load.IProxyMsg;
   import control.prompt.IPromptMessage;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import data.vip.VipEvent;
   import func.awakeWeaponSystem.protocal.WeaponMaterialSend;
   import func.gradualOpen.GradualOpenModule;
   import func.mallActivity.MallMainViewControl;
   import func.mission.MissionModule;
   import func.unifyWorld.DistributeArmyModule;
   import net.protocol.soul.Send;
   import ui.PopUpControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.mainUI.MainUIContorl;
   import ui.newGuide.NewGuideControl;
   import ui.prompt.PromptControl;
   import ui.properties.TypeSetting;
   import ui.soul.rebirth.SoulSealSelectPanel;
   import ui.soul.rebirth.lottery.SoulSealLotteryPanel;
   import ui.soul.soulForce.QuickBuySoulForceCrystal;
   import ui.soul.soulForce.RollAbilityControl;
   import ui.uiLoad.base.AbsControlWithProgress;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   import utils.StringUtil;
   
   public final class SoulControl extends AbsControlWithProgress
   {
      
      private static var g_instance:SoulControl;
      
      private var m_soulPanel:SoulPanel;
      
      private var m_currentSlotId:int;
      
      private var m_buyCrystalPanel:QuickBuySoulForceCrystal;
      
      private var m_toJumpTab:int = 1;
      
      private var m_soulSelectPanel:SoulSealSelectPanel;
      
      private var m_sealLotteryPanel:SoulSealLotteryPanel;
      
      public var cacheAddPointList:Array = [];
      
      public var cacheAddPoint:int = 0;
      
      public var freeLotteryCount:int = 0;
      
      public var todayLotteryCount:int = 0;
      
      public var lotteryList:Array = [];
      
      public var lotteryItem:PropBaseData;
      
      public var freeLottery:Boolean;
      
      private var m_treasureProp:PropBaseData;
      
      public var delayUpdate:Boolean;
      
      public var beastSlot:int;
      
      public var list:Array;
      
      public var openInscriptionFlag:Boolean;
      
      public var openWeaponSoul:Boolean;
      
      private var m_noAlert:Boolean;
      
      public var _currentHunJieQuality:int;
      
      private var m_soulball:PropBaseData;
      
      public var fromMall:int = 0;
      
      public function SoulControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例获取");
         }
      }
      
      public static function getInstance() : SoulControl
      {
         if(!g_instance)
         {
            g_instance = new SoulControl();
         }
         return g_instance;
      }
      
      override public function resetResource(param1:IProxyMsg) : void
      {
         m_soulPanel = new SoulPanel();
         super.resetResource(param1);
         if(m_toJumpTab != 1)
         {
            m_soulPanel.switchTab(m_toJumpTab);
            m_toJumpTab = 1;
         }
      }
      
      public function openQuickBuyCrystal(param1:Array = null) : void
      {
         if(!m_buyCrystalPanel)
         {
            m_buyCrystalPanel = new QuickBuySoulForceCrystal(param1);
         }
         if(!m_buyCrystalPanel.isPopUp)
         {
            m_buyCrystalPanel.show();
            m_buyCrystalPanel.updateIcon(param1);
            m_buyCrystalPanel.move(360,150);
         }
      }
      
      public function openOrCloseSoulPanel() : void
      {
         if(m_isCompleted == false)
         {
            return;
         }
      }
      
      override public function openPanel() : void
      {
         if(NewGuideControl.getInstance().isInGuide())
         {
            return;
         }
         super.openPanel();
         MissionModule.getInstance().openOrCloseTaskList(false);
         GradualOpenModule.getInstance().setPreOpenVisible(false);
         if(m_isLoad)
         {
            init();
            m_isLoad = false;
         }
         if(m_isCompleted == false)
         {
            return;
         }
         m_soulPanel.move(285,0);
         if(!m_soulPanel.isPopUp)
         {
            m_soulPanel.update();
            PopUpControl.addPopUp(m_soulPanel);
            m_soulPanel.updateWeaponBtn();
         }
         else
         {
            PopUpControl.switchWindowToTop(m_soulPanel);
            m_soulPanel.updateCurView(true);
         }
      }
      
      public function updateSoulAttr(param1:Boolean = true) : void
      {
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            m_soulPanel.update(param1);
         }
      }
      
      public function updateImproveQualityPanel() : void
      {
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            m_soulPanel.updateImproveQualityPanel();
         }
      }
      
      public function switchTab(param1:uint) : void
      {
         MainUIContorl.getInstance().selectIndex = 2;
         openPanel();
         if(!m_soulPanel)
         {
            m_toJumpTab = param1;
         }
         else
         {
            m_soulPanel.switchTab(param1);
         }
      }
      
      public function updateSoulPanel() : void
      {
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            m_soulPanel.updateCurView();
         }
      }
      
      public function setTreasureProp(param1:PropBaseData) : void
      {
         m_treasureProp = param1;
      }
      
      public function createSendData() : void
      {
         var _loc3_:SoulSlotData = null;
         var _loc2_:String = null;
         var _loc1_:Array = null;
         if(m_treasureProp)
         {
            _loc3_ = SoulModel.getInstance().curShowSoul;
            if(_loc3_)
            {
               _loc2_ = "";
               if(_loc3_.ball.soulRebirth > 0)
               {
                  _loc2_ = "转·";
               }
               _loc1_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "typeAndQuality":m_treasureProp.name,
                  "equipSoul":_loc2_ + _loc3_.ball.name + "|" + _loc3_.ball.specId,
                  "treasureLvl":m_treasureProp.treasureLevel * 10,
                  "treasureName":m_treasureProp.soulTreasureShow.Name + "|" + m_treasureProp.itemId + "|" + m_treasureProp.specId
               });
               ReportLogUtils.send(_loc1_,"treasureEquip");
            }
            m_treasureProp = null;
         }
      }
      
      public function weaponSoulOK() : void
      {
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            m_soulPanel.weaponSoulOK();
         }
      }
      
      public function inscriptionOK() : void
      {
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            m_soulPanel.inscriptionOK();
         }
      }
      
      public function updateWeaponPanel() : void
      {
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            m_soulPanel.updateWeaponPanel();
         }
      }
      
      public function updateGodSelectedPanel() : void
      {
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            m_soulPanel.updateGodSelectedPanel();
         }
      }
      
      override public function closePanel() : void
      {
         super.closePanel();
         if(m_isCompleted == false)
         {
            return;
         }
         if(m_soulPanel.isPopUp)
         {
            PopUpControl.removePopUp(m_soulPanel);
         }
      }
      
      private function init() : void
      {
         loadSwf("SoulInfoPanel");
      }
      
      public function equipSoulBall(param1:PropBaseData, param2:int = 0) : void
      {
         var _loc7_:int = 0;
         var _loc8_:IPromptMessage = null;
         var _loc6_:int = 0;
         if(staticCFG.GameArea == 2)
         {
            PromptControl.getInstance().promptCenterScreenAndChat("当前正在梦境中，您不能替换武魂！");
            return;
         }
         MainUIContorl.getInstance().selectIndex = 2;
         var _loc5_:int = DistributeArmyModule.getInstance().distributeArmyData.currentSoulSlotId;
         if(_loc5_ != 0)
         {
            _loc7_ = _loc5_;
         }
         else
         {
            _loc7_ = MainUIContorl.getInstance().getEmptySlot();
         }
         if(_loc7_ == 0)
         {
            _loc8_ = new SlotFullPromptMsg();
            PromptWindowControl.getInstance().prompt(_loc8_);
            return;
         }
         var _loc3_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(param1.itemId);
         if(_loc3_ == null || _loc3_.isGPSoul && GameData.me.vipStatus != 1)
         {
            if(GameData.me.vipStatus == 3)
            {
               HintTextControl.getInstance().showMsgByIdArg(3001,["GP体验员身份",param1.name],onGainGP);
            }
            else
            {
               HintTextControl.getInstance().showMsgByIdArg(3001,["非GP身份",param1.name],onGainGP);
            }
            return;
         }
         var _loc4_:int = DistributeArmyModule.getInstance().distributeArmyData.currentSoulSlotId;
         if(_loc4_ != 0)
         {
            _loc6_ = _loc4_;
         }
         else
         {
            _loc6_ = MainUIContorl.getInstance().getEmptySlot();
         }
         if(param2 != 0)
         {
            _loc6_ = param2;
         }
         if(_loc6_ != 0)
         {
            Send.sendEquipSoulBall(_loc6_,param1.itemId,param1.index);
         }
      }
      
      private function onGainGP() : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
      }
      
      public function onRequestClearAbility(param1:int, param2:int) : void
      {
         var _msg:String;
         var _prompt:PromptMsgCanCallBack;
         var _soulXmlData:SoulSlotXmlData;
         var _propData:PropBaseData;
         var _itemId:int = param1;
         var _slot:int = param2;
         var onUseProp:* = function():void
         {
            RollAbilityControl.g_currentSlotID = _slot;
            Send.requestClearAbility(_itemId,_slot);
         };
         var _soulSlotData:SoulSlotData = SoulModel.getInstance().getSoul(_slot);
         if(!_soulSlotData)
         {
            return;
         }
         _soulXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(_soulSlotData.ball.itemId);
         _propData = GameData.g_propList.getProp(_itemId);
         if(_soulSlotData.ball.getExtendAbilityLevel() < 1)
         {
            _prompt = new PromptMsgCanCallBack("魂力解放之后才能进行洗练","提示");
            _prompt.yesLabel = "我知道了";
            PromptWindowControl.getInstance().prompt(_prompt);
            return;
         }
         _msg = "是否对" + TypeSetting.nameQuality1("[" + _soulXmlData.name + "]",_soulSlotData.ball.quality) + "使用" + TypeSetting.nameQuality1("[" + _propData.name + "]",_propData.quality);
         _currentHunJieQuality = _propData.quality;
         if(_propData.quality <= 2)
         {
            if(_soulSlotData.ball.abilityBrokenLvl > 0)
            {
               _msg += "洗魂？（替换后，魂力将变为10级）";
            }
            else
            {
               _msg += "洗魂？（替换后，魂力将变为2级）";
            }
         }
         else
         {
            _msg += "洗魂，确定操作？";
         }
         _prompt = new PromptMsgCanCallBack(_msg,"提示",2,onUseProp);
         if(_propData.quality == 4)
         {
            if(this.m_noAlert)
            {
               onUseProp();
            }
            else
            {
               _prompt.checkLabel = "本次登录不再提示";
               _prompt.checkBoxCallBack = onCheckBoxCallBack;
               PromptWindowControl.getInstance().prompt(_prompt);
            }
         }
         else
         {
            PromptWindowControl.getInstance().prompt(_prompt);
         }
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         this.m_noAlert = param1;
      }
      
      public function enableWeaponSystem(param1:Boolean) : void
      {
         if(m_soulPanel)
         {
            m_soulPanel.enableWeaponSystem(param1);
         }
      }
      
      public function enableGodSelectedWeapon(param1:Boolean) : void
      {
         if(m_soulPanel)
         {
            m_soulPanel.enableGodSelectedWeapon(param1);
         }
      }
      
      public function openWeaponSystem() : void
      {
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            m_soulPanel.openSoulWeapon();
            m_soulPanel.updateCurView();
            try
            {
               MainUIContorl.getInstance().updateSoulSlot();
            }
            catch(error:Error)
            {
               PromptControl.getInstance().debugText("更新头像报错",1);
            }
         }
      }
      
      public function showAwakeHint(param1:int, param2:Array = null) : void
      {
         var _loc5_:String = null;
         var _loc4_:PromptMsgCanCallBack = null;
         var _loc3_:SoulSlotXmlData = null;
         var _loc6_:String = "突破";
         if(!param2)
         {
            param2 = [SoulModel.getInstance().curShowSoul.ball];
         }
         if(param2 && param2[0].id == 10045)
         {
            _loc3_ = GameData.g_soulKeyBox.getValue(param2[0].id);
            if(_loc3_ && _loc3_.awakeMode == 1)
            {
               _loc6_ = "觉醒";
            }
         }
         switch(param1 - 1)
         {
            case 0:
               _loc5_ = "使用<font color=\'#9900ff\'>[" + param2[0].name + "]</font>需要先装备<font color=\'#00aaff\'>[优+ " + param2[1].name + "]</font>";
               _loc4_ = new PromptMsgCanCallBack(_loc5_,"系统提示",3);
               _loc4_.yesLabel = "我知道了";
               break;
            case 1:
               _loc5_ = "使用<font color=\'#9900ff\'>[" + param2[0].name + "]" + "</font>需要武魂等级达到<font color=\'#ff0000\'>Lv50</font>";
               _loc4_ = new PromptMsgCanCallBack(_loc5_,"系统提示",3);
               _loc4_.yesLabel = "我知道了";
               break;
            case 2:
               _loc5_ = "你没有<font color=\'#9900ff\'>[" + param2[0].name + "]</font>，武魂不能" + _loc6_ + "。";
               _loc4_ = new PromptMsgCanCallBack(_loc5_,"系统提示",4);
               _loc4_.yesLabel = "太遗憾了";
               break;
            case 3:
               _loc5_ = "你还没有<font color=\'#9900ff\'>[" + param2[0].name + "]</font>";
               _loc4_ = new PromptMsgCanCallBack(_loc5_,"系统提示",4,MallMainViewControl.getInstance().openMallMainView);
               _loc4_.yesLabel = "商城逛逛";
               break;
            case 4:
               m_soulball = param2[0];
               _loc5_ = "是否对<font color=\'#ff0000\'>Lv" + param2[1].soulBallLv + "</font>的<font color=\'#00aaff\'>[" + param2[1].name + "]</font>\n使用<font color=\'#9900ff\'>[" + param2[0].name + "]</font>？";
               _loc4_ = new PromptMsgCanCallBack(_loc5_,"系统提示",4,useAwakeItem);
               break;
            case 5:
               _loc5_ = "非优+武魂不能" + _loc6_;
               _loc4_ = new PromptMsgCanCallBack(_loc5_,"系统提示",3);
               _loc4_.yesLabel = "我知道了";
               break;
            case 6:
               _loc5_ = "当前<font color=\'#9900ff\'>[" + param2[0].name + "]</font>已经" + _loc6_;
               _loc4_ = new PromptMsgCanCallBack(_loc5_,"系统提示",3);
               _loc4_.yesLabel = "我知道了";
               break;
            case 7:
               _loc5_ = "武魂<font color=\'#9900ff\'>[" + param2[1].name + "]</font>还未转生，不能进行" + _loc6_;
               _loc4_ = new PromptMsgCanCallBack(_loc5_,"系统提示",3);
               _loc4_.yesLabel = "我知道了";
         }
         PromptWindowControl.getInstance().prompt(_loc4_);
      }
      
      private function useAwakeItem() : void
      {
         WeaponMaterialSend.request_soul_weapon_awake(SoulModel.getInstance().getCurSoulId(),m_soulball.index);
      }
      
      public function checkAwakeUseItem() : Boolean
      {
         var _loc1_:SoulSlotXmlData = null;
         var _loc4_:PropBaseData = SoulModel.getInstance().curShowSoul.ball;
         if(_loc4_.awakeLevel >= 0)
         {
            this.showAwakeHint(7,[_loc4_]);
            return false;
         }
         if(_loc4_.soulBallQuality < PropBaseData.QUALITY_FACTOR_ARRAY[3])
         {
            this.showAwakeHint(6);
            return false;
         }
         var _loc2_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc4_.itemId);
         if(!_loc2_.checkCanAwake())
         {
            return false;
         }
         if(!_loc2_.awakeItem)
         {
            PromptControl.getInstance().debugText("觉醒勾玉没有配置");
            return false;
         }
         var _loc3_:PropBaseData = GameData.g_propList.getProp(_loc2_.awakeItem[0]);
         if(GameData.g_goodsList.getCountByItemId(_loc2_.awakeItem[0]) < _loc2_.awakeItem[1])
         {
            _loc1_ = GameData.g_soulKeyBox.getValue(_loc4_.itemId);
            if(_loc1_ && _loc1_.awakeMode == 1)
            {
               this.showAwakeHint(3,[_loc3_]);
            }
            else
            {
               this.showAwakeHint(4,[_loc3_]);
            }
            return false;
         }
         if(_loc2_.awakeType == 2)
         {
            if(_loc2_.rebirth == 1 && SoulModel.getInstance().curShowSoul.ball.soulRebirth == 0)
            {
               this.showAwakeHint(8,[_loc3_,_loc2_]);
               return false;
            }
         }
         _loc3_ = DataBackpackControl.getInstance().getPropDataBySubType(_loc2_.awakeItem[0]);
         if(_loc4_.soulBallLv < 50)
         {
            this.showAwakeHint(2,[_loc3_]);
            return false;
         }
         this.showAwakeHint(5,[_loc3_,_loc4_]);
         return true;
      }
      
      public function startStarUp(param1:int = 1) : void
      {
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            m_soulPanel.startStarMovie(param1);
         }
      }
      
      public function getSoulPanel() : SoulPanel
      {
         return m_soulPanel;
      }
      
      public function soulRebirthUpdate() : void
      {
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            m_soulPanel.updateRebirthPanel();
            m_soulPanel.updateCombatEff();
         }
      }
      
      public function soulCombatUpdate() : void
      {
         var _loc1_:SoulSlotData = null;
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            _loc1_ = SoulModel.getInstance().curShowSoul;
            if(_loc1_)
            {
               SoulAttrCalculater.getInstance().calcAttr(_loc1_.ball);
               m_soulPanel.updateCombatEff();
            }
         }
      }
      
      public function openSelectSealPanel(param1:int, param2:int) : void
      {
         if(!m_soulSelectPanel)
         {
            m_soulSelectPanel = new SoulSealSelectPanel();
         }
         if(!m_soulSelectPanel.isPopUp)
         {
            m_soulSelectPanel.refresh(param1,param2);
            m_soulSelectPanel.show();
         }
      }
      
      public function closeSelectSealPanel() : void
      {
         if(m_soulSelectPanel && m_soulSelectPanel.isPopUp)
         {
            m_soulSelectPanel.hide();
         }
      }
      
      public function updateCacheAddPointList(param1:int, param2:int) : void
      {
         if(cacheAddPointList[param1])
         {
            var _loc3_:int = param1;
            var _loc4_:Number = cacheAddPointList[_loc3_] + param2;
            cacheAddPointList[_loc3_] = _loc4_;
         }
         else
         {
            cacheAddPointList[param1] = param2;
         }
         cacheAddPoint += param2;
         m_soulPanel.updateSealAddPointData(false);
      }
      
      public function openSealLotteryPanel(param1:int = 1) : void
      {
         if(!m_sealLotteryPanel)
         {
            m_sealLotteryPanel = new SoulSealLotteryPanel();
         }
         if(!m_sealLotteryPanel.isPopUp)
         {
            m_sealLotteryPanel.tab = param1;
            m_sealLotteryPanel.show();
         }
      }
      
      public function getLotteryPanelTab() : int
      {
         if(m_sealLotteryPanel && m_sealLotteryPanel.isPopUp)
         {
            return m_sealLotteryPanel.getTab();
         }
         return 0;
      }
      
      public function updateSealLottery() : void
      {
         if(m_sealLotteryPanel && m_sealLotteryPanel.isPopUp)
         {
            m_sealLotteryPanel.sealLottery.updateLotteryInfo();
         }
      }
      
      public function updateLotteryData() : void
      {
         if(m_sealLotteryPanel && m_sealLotteryPanel.isPopUp)
         {
            m_sealLotteryPanel.sealLottery.updateLotteryResult();
         }
      }
      
      public function checkLotteryIsOpen() : Boolean
      {
         return m_sealLotteryPanel && m_sealLotteryPanel.isPopUp;
      }
      
      public function updateSealExchange(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc6_:Object = null;
         var _loc8_:Array = null;
         var _loc7_:String = null;
         var _loc5_:Array = null;
         _loc5_ = null;
         _loc6_ = null;
         _loc8_ = null;
         _loc7_ = null;
         _loc5_ = null;
         if(m_sealLotteryPanel && m_sealLotteryPanel.isPopUp)
         {
            switch(param1 - 1)
            {
               case 0:
                  m_sealLotteryPanel.exchange.Update();
                  _loc6_ = DataSoulControl.getInstance().getSealExchange(param2,param1);
                  _loc8_ = StringUtil.extractStringToArray(_loc6_["CostList"],",");
                  _loc7_ = GameData.g_propList.getProp(_loc8_[0]).name;
                  _loc5_ = new Array({
                     "lineId":ServerList.lineId,
                     "pid":GameData.me.id.toString(),
                     "name":GameData.me.name,
                     "time":CommonUtils.getTimeDesc(),
                     "server":CommonUtils.getServerDesc(),
                     "cost":_loc7_ + "x" + _loc8_[1],
                     "reward":GameData.g_propList.getProp(int(_loc6_["RewardList"])).name
                  });
                  ReportLogUtils.send(_loc5_,"soulSealExchange");
                  break;
               case 1:
                  _loc5_ = new Array({
                     "lineId":ServerList.lineId,
                     "pid":GameData.me.id.toString(),
                     "name":GameData.me.name,
                     "time":CommonUtils.getTimeDesc(),
                     "server":CommonUtils.getServerDesc(),
                     "cost":GameData.g_propList.getProp(param3).name,
                     "wing":GameData.g_propList.getProp(param4).name + "x8"
                  });
                  ReportLogUtils.send(_loc5_,"soulSealExchangeWing");
                  break;
               case 2:
                  m_sealLotteryPanel.scoreExchange.Update();
                  _loc6_ = DataSoulControl.getInstance().getSealExchange(param2,param1);
                  _loc8_ = StringUtil.extractStringToArray(_loc6_["CostList"],",");
                  _loc7_ = GameData.g_propList.getProp(_loc8_[0]).name;
                  _loc5_ = new Array({
                     "lineId":ServerList.lineId,
                     "pid":GameData.me.id.toString(),
                     "name":GameData.me.name,
                     "time":CommonUtils.getTimeDesc(),
                     "server":CommonUtils.getServerDesc(),
                     "cost":_loc7_ + "x" + _loc8_[1],
                     "reward":GameData.g_propList.getProp(int(_loc6_["RewardList"])).name
                  });
                  ReportLogUtils.send(_loc5_,"soulSealExchangeScore");
            }
         }
      }
      
      public function updateSealMaterial() : void
      {
         if(m_sealLotteryPanel && m_sealLotteryPanel.isPopUp)
         {
            if(!delayUpdate)
            {
               m_sealLotteryPanel.updateSealMaterial();
            }
         }
      }
      
      public function updateExchangeMaterial(param1:PropBaseData) : void
      {
         m_sealLotteryPanel.wingExchange.updateMaterial(param1);
      }
      
      public function getBeastLvlXml(param1:int) : Object
      {
         var _loc3_:Object = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propBeastLevel");
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               if(param1 == int(_loc3_["Level"]))
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      public function deityWeaponUpdate() : void
      {
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            m_soulPanel.refreshDeityWeapon();
         }
      }
      
      public function deityWeaponDecompose() : void
      {
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            m_soulPanel.deityWeaponDecompose();
         }
      }
      
      public function foundSoulUpdate() : void
      {
         if(m_soulPanel && m_soulPanel.isPopUp)
         {
            m_soulPanel.refreshFoundSoulPanel();
         }
      }
   }
}

