package func.kingdom
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.DelayManage;
   import control.TimeManage;
   import control.data.DataBackpackControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import func.kingdom.backGround.KingdomChooseBackGroundPanel;
   import func.kingdom.data.AbsBuildingData;
   import func.kingdom.data.CampBuildingData;
   import func.kingdom.data.FoodBuildingData;
   import func.kingdom.data.HomeBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.KingdomWallConfigData;
   import func.kingdom.data.StoneBuildingData;
   import func.kingdom.data.StorageBuildingData;
   import func.kingdom.data.TowerBuildingData;
   import func.kingdom.data.WallBuildingData;
   import func.kingdom.expedition.KingdomExpeditionControl;
   import func.kingdom.other.OtherKingdomData;
   import func.kingdom.other.OtherKingdomModule;
   import func.kingdom.protocal.KingdomTowerSend;
   import func.kingdom.ui.KingdomResDialog;
   import func.kingdom.ui.building.BaseBuildingPanel;
   import func.kingdom.ui.building.BuildingPanelFoodOrStone;
   import func.kingdom.ui.building.BuildingPanelMoonCake;
   import func.kingdom.ui.building.BuildingPanelRest;
   import func.kingdom.ui.building.BuildingPanelStorage;
   import func.kingdom.ui.building.BuildingPanelTower;
   import func.kingdom.ui.building.wall.BuildingPanelWall;
   import func.kingdom.ui.seedChoose.SeedChoosePanel;
   import func.repeatEffect.RepeatEffectHalloween;
   import func.repeatEffect.RepeatEffectRain;
   import func.repeatEffect.RepeatEffectSakura;
   import func.repeatEffect.RepeatEffectSnow;
   import func.repeatEffect.RepeatEffectSpring;
   import func.rewardBubble.RewardBubbleControl;
   import func.specialReward.SpecialRewardControl;
   import func.unifyTask.UnifyTaskModule;
   import net.protocol.goods.Send;
   import net.protocol.kingdom.KingdomSend;
   import newFunc.animalCamp.AnimalCampBelongSoulPanel;
   import newFunc.animalCamp.AnimalCampChiUpPanel;
   import newFunc.animalCamp.AnimalCampEggUpgradePanel;
   import newFunc.animalCamp.AnimalCampPanel;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.soul.soulInfo.weaponSoul.SoulTreasureControl;
   import uiComponent.myInterface.AbsChildFunction;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.DisplayTool;
   import utils.StringUtil;
   
   public class KingdomModule
   {
      
      private static var g_instance:KingdomModule;
      
      public static const FUNCTION_NOTHING:int = 0;
      
      public static const FUNCTION_EXPLORE:int = 1;
      
      public static const FUNCTION_BAKE:int = 2;
      
      public static const FUNCTION_TENGUCITY:int = 3;
      
      public static const FUNCTION_DINASOR:int = 4;
      
      public static var classArr:Object = {
         "RepeatEffectSakura":RepeatEffectSakura,
         "RepeatEffectRain":RepeatEffectRain,
         "RepeatEffectHalloween":RepeatEffectHalloween,
         "RepeatEffectSnow":RepeatEffectSnow,
         "RepeatEffectSpring":RepeatEffectSpring
      };
      
      private var m_functionType:int = -1;
      
      private var m_needResDialog:KingdomResDialog;
      
      private var m_panel:KingdomView;
      
      private var m_levelUpMovieClip:MovieClip;
      
      private var m_hasReceiveAllData:Boolean;
      
      private var m_backGroundPanel:KingdomChooseBackGroundPanel;
      
      private var m_requestMax:int = 5;
      
      private var m_preRequestTime:int;
      
      private var m_requestCD:int = 60;
      
      private var m_isAuto:Boolean = false;
      
      private var m_timer:Timer;
      
      private var m_isDelaying:Boolean;
      
      private var m_buildingPanelArr:Array;
      
      private var m_seedChoosePanel:SeedChoosePanel;
      
      private var m_mask:Sprite;
      
      private var m_iBgItemIndex:int;
      
      private var m_haveRepaired:Boolean = false;
      
      private var m_animalCampPanel:AnimalCampPanel;
      
      public var m_buildingId:int;
      
      public var m_prop:PropBaseData;
      
      private var m_eggPanel:AnimalCampEggUpgradePanel;
      
      private var m_chiPanel:AnimalCampChiUpPanel;
      
      private var m_belongSoulPanel:AnimalCampBelongSoulPanel;
      
      public function KingdomModule()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : KingdomModule
      {
         if(!g_instance)
         {
            g_instance = new KingdomModule();
         }
         return g_instance;
      }
      
      public function get hasReceiveAllData() : Boolean
      {
         return m_hasReceiveAllData;
      }
      
      public function set functionType(param1:int) : void
      {
         m_functionType = param1;
      }
      
      public function get functionType() : int
      {
         return m_functionType;
      }
      
      public function openStory() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.openStory();
         }
      }
      
      public function openResDialog(param1:int) : void
      {
         if(m_needResDialog)
         {
            m_needResDialog.buildingId = param1;
         }
         else
         {
            m_needResDialog = new KingdomResDialog();
            m_needResDialog.buildingId = param1;
         }
         m_needResDialog.show();
      }
      
      public function resetReceiveData() : void
      {
         m_hasReceiveAllData = false;
         if(m_panel)
         {
            m_panel.resetLoadInfo();
         }
      }
      
      public function updateFriendPanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateFriendPanel();
         }
         OtherKingdomModule.getInstance().updateFriendPanel();
      }
      
      public function isOpen() : Boolean
      {
         if(staticCFG.currentFightArea != 0)
         {
            return false;
         }
         if(m_panel && m_panel.isPopUp)
         {
            return true;
         }
         return false;
      }
      
      public function openPanel(param1:int = 0) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         AutumnHarvestFruitSend.requestDrigtBottleData();
         m_functionType = param1;
         if(DateManage.getInstance().checkIsInCD(m_preRequestTime,m_requestCD))
         {
            _loc2_ = new PromptMsgCanCallBack("暂时无法获取我的城市数据，请稍候后再重试!","系统提示",3);
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         m_preRequestTime = 0;
         if(!m_panel)
         {
            m_panel = new KingdomView();
            requestAllData();
         }
         else if(!this.m_hasReceiveAllData)
         {
            requestAllData();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
      }
      
      public function updateBottle() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function updateChildFunc(param1:OtherKingdomData) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateChildFunc(param1);
         }
      }
      
      public function getChildFuncById(param1:int) : AbsChildFunction
      {
         if(m_panel && m_panel.isPopUp)
         {
            return m_panel.getChildById(param1);
         }
         return null;
      }
      
      public function updateChildFuncById(param1:int) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateByChildId(param1);
         }
      }
      
      public function getLevelUpMovie() : MovieClip
      {
         return Global.g_ResourcesManager.getResForDisObj("Kingdom_LevelUp_Mc") as MovieClip;
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function setAllBuildingEnable(param1:Boolean) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.setAllBuildingEnable(param1);
         }
      }
      
      public function update(param1:int = 0) : void
      {
         for each(var _loc2_:BaseBuildingPanel in this.m_buildingPanelArr)
         {
            if(_loc2_)
            {
               _loc2_.update(param1);
            }
         }
         if(this.m_panel)
         {
            this.m_panel.readyToUpdateWhenMainData();
         }
         KingdomExpeditionControl.getInstance().refreshExpeditionPanel();
         if(m_backGroundPanel && m_backGroundPanel.isPopUp)
         {
            m_backGroundPanel.update();
         }
         if(m_animalCampPanel && m_animalCampPanel.isPopUp)
         {
            m_animalCampPanel.update();
         }
         if(m_eggPanel && m_eggPanel.isPopUp)
         {
            m_eggPanel.update();
         }
         if(m_chiPanel && m_chiPanel.isPopUp)
         {
            m_chiPanel.update();
         }
         var _loc3_:WallBuildingData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
         SpecialRewardControl.getInstance().updateCount(32,_loc3_.rewardCount);
      }
      
      public function startAutoGetRes() : void
      {
         if(m_isAuto == false)
         {
            autoGetRes();
            TimeManage.getInstance().add(2000,autoGetRes);
            PromptControl.getInstance().autoDestroyTextAtMousePosition("迈向新时代");
            m_isAuto = true;
         }
         else
         {
            TimeManage.getInstance().remove(autoGetRes);
            PromptControl.getInstance().autoDestroyTextAtMousePosition("回望旧时代");
            m_isAuto = false;
         }
      }
      
      private function autoGetRes() : void
      {
         if(getNextLevelUpBuilding() == -1)
         {
            TimeManage.getInstance().remove(autoGetRes);
            m_isAuto = false;
            return;
         }
         autoAddSeedByBuildingId(3);
         autoAddSeedByBuildingId(2);
      }
      
      private function autoAddSeedByBuildingId(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:AbsBuildingData = KingdomDataControl.getInstance().getBuildingData(param1) as AbsBuildingData;
         var _loc3_:Boolean = false;
         _loc6_ = 1;
         while(_loc6_ <= 25)
         {
            if(_loc2_.gridInfo[_loc6_] && _loc2_.gridInfo[_loc6_][0] == 0)
            {
               _loc3_ = true;
            }
            else if(_loc2_.gridInfo[_loc6_])
            {
               _loc4_ = DateManage.getInstance().getTime().time / 1000;
               if(_loc2_.gridInfo[_loc6_][1] <= _loc4_)
               {
                  switch(param1 - 2)
                  {
                     case 0:
                        _loc5_ = 33;
                        break;
                     case 1:
                        _loc5_ = 34;
                  }
                  if(checkCanRechive(_loc5_))
                  {
                     KingdomSend.requestRetriveProduct(param1,_loc6_);
                  }
               }
            }
            _loc6_++;
         }
         if(_loc3_ == true)
         {
            switch(param1 - 2)
            {
               case 0:
                  KingdomModule.getInstance().requestAddSeed(104,true,param1);
                  break;
               case 1:
                  KingdomModule.getInstance().requestAddSeed(4,true,param1);
            }
            _loc3_ = false;
         }
         if(checkResEnough(34) && checkResEnough(33) && getNextLevelUpBuilding() != -1)
         {
            KingdomModule.getInstance().requestLevelUp(getNextLevelUpBuilding());
         }
      }
      
      private function checkCanRechive(param1:int) : Boolean
      {
         var _loc6_:AbsBuildingData = null;
         var _loc9_:int = 67 - param1;
         var _loc8_:int = getNextLevelUpBuilding();
         var _loc5_:StorageBuildingData = KingdomDataControl.getInstance().getBuildingData(4) as StorageBuildingData;
         var _loc4_:AbsBuildingData = KingdomDataControl.getInstance().getBuildingData(_loc8_);
         var _loc2_:Array = KingdomDataControl.getInstance().getLevelUpCostByBuildingAndLevel(_loc8_,_loc4_.level);
         var _loc3_:int = _loc5_.currentStorage - (_loc2_[_loc9_] == null ? 0 : _loc2_[_loc9_]);
         var _loc7_:int = KingdomDataControl.getInstance().getRealResNumByType(param1);
         if(param1 == 34)
         {
            _loc6_ = KingdomDataControl.getInstance().getBuildingData(3);
         }
         else
         {
            _loc6_ = KingdomDataControl.getInstance().getBuildingData(2);
         }
         if(_loc7_ < _loc3_ - (_loc6_.level + 1) * 8)
         {
            return true;
         }
         return false;
      }
      
      private function checkResEnough(param1:int) : Boolean
      {
         var _loc6_:int = getNextLevelUpBuilding();
         var _loc3_:AbsBuildingData = KingdomDataControl.getInstance().getBuildingData(_loc6_);
         var _loc2_:Array = KingdomDataControl.getInstance().getLevelUpCostByBuildingAndLevel(_loc6_,_loc3_.level);
         var _loc4_:int = int(_loc2_[param1]);
         var _loc5_:int = KingdomDataControl.getInstance().getRealResNumByType(param1);
         if(_loc5_ >= _loc4_)
         {
            return true;
         }
         return false;
      }
      
      private function getNextLevelUpBuilding() : int
      {
         var _loc3_:* = null;
         var _loc6_:int = 0;
         var _loc9_:Array = null;
         var _loc7_:HomeBuildingData = KingdomDataControl.getInstance().getBuildingData(1) as HomeBuildingData;
         var _loc4_:StorageBuildingData = KingdomDataControl.getInstance().getBuildingData(4) as StorageBuildingData;
         var _loc8_:FoodBuildingData = KingdomDataControl.getInstance().getBuildingData(3) as FoodBuildingData;
         var _loc10_:StoneBuildingData = KingdomDataControl.getInstance().getBuildingData(2) as StoneBuildingData;
         var _loc5_:WallBuildingData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
         var _loc11_:TowerBuildingData = KingdomDataControl.getInstance().getBuildingData(7) as TowerBuildingData;
         var _loc1_:Array = KingdomDataControl.getInstance().getCampBuildingDataArr();
         var _loc2_:Array = [[_loc7_,_loc10_,_loc8_,_loc4_],[_loc1_[0],_loc5_,_loc11_],[_loc1_[1],_loc1_[2]]];
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc9_ = (_loc2_[_loc6_] as Array).concat();
            CommonUtils.bubbleSort(_loc9_,"level");
            if((_loc9_[0] as AbsBuildingData).level < 25)
            {
               return (_loc9_[0] as AbsBuildingData).buildingId;
            }
            if(_loc6_ >= _loc2_.length - 1)
            {
               return -1;
            }
            _loc6_++;
         }
         return -1;
      }
      
      public function receiveAllData() : void
      {
      }
      
      public function reRequestAllData() : void
      {
         addRerequestTimer();
      }
      
      private function addRerequestTimer() : void
      {
         if(!m_timer)
         {
            m_timer = new Timer(3000,5);
            m_timer.start();
            m_timer.addEventListener("timer",onRequest);
            m_timer.addEventListener("timerComplete",onComplete);
         }
      }
      
      private function removeRerequestTimer() : void
      {
         if(m_timer)
         {
            m_timer.removeEventListener("timerComplete",onComplete);
            m_timer.removeEventListener("timer",onRequest);
            m_timer.stop();
            m_timer = null;
         }
      }
      
      private function onRequest(param1:TimerEvent) : void
      {
         if(!this.m_hasReceiveAllData)
         {
            this.requestAllData();
         }
         else
         {
            this.removeRerequestTimer();
         }
      }
      
      public function checkIsRecover() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Array = UnifyTaskModule.getInstance().getRecoverList();
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            if(_loc3_[_loc2_] != 1)
            {
               _loc1_++;
            }
            _loc2_++;
         }
         if(_loc1_ <= 0)
         {
            return true;
         }
         return false;
      }
      
      private function onComplete(param1:TimerEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         this.removeRerequestTimer();
         if(!this.m_hasReceiveAllData)
         {
            if(KingdomDataControl.kingdom_status != 1)
            {
               if(KingdomDataControl.kingdom_status == 4)
               {
                  if(this.m_panel)
                  {
                     this.m_panel.stopLoading();
                     this.m_panel.hide();
                  }
               }
               else
               {
                  m_preRequestTime = DateManage.getInstance().getTime().time / 1000;
                  if(this.m_panel)
                  {
                     this.m_panel.stopLoading();
                     this.m_panel.hide();
                     this.m_panel = null;
                  }
                  _loc2_ = new PromptMsgCanCallBack("暂时无法获取我的城市数据，请一分钟后再重试","系统提示",3);
                  PromptWindowControl.getInstance().prompt(_loc2_);
               }
            }
         }
      }
      
      private function delayEnd() : void
      {
         m_isDelaying = false;
         resetReceiveData();
      }
      
      public function requestUpdatePlayerInfo() : void
      {
         KingdomSend.requestUpdatePlayerInfo();
      }
      
      public function requestAllData(param1:Object = null) : Boolean
      {
         if(!this.m_hasReceiveAllData && KingdomDataControl.kingdom_status != 1 && KingdomDataControl.kingdom_status != -1)
         {
            KingdomSend.requestAllData(GameData.g_id);
            if(KingdomDataControl.kingdom_status == 3)
            {
               this.addRerequestTimer();
            }
            if(!m_isDelaying)
            {
               m_isDelaying = true;
               DelayManage.getInstance().doDelay(10000,delayEnd);
            }
            return true;
         }
         return false;
      }
      
      public function openFunctionPanel(param1:int) : void
      {
         if(!m_buildingPanelArr)
         {
            m_buildingPanelArr = [];
         }
         if(!m_buildingPanelArr[param1])
         {
            m_buildingPanelArr[param1] = getPanelByType(param1);
         }
         if(!m_buildingPanelArr[param1])
         {
            return;
         }
         (m_buildingPanelArr[param1] as BaseBuildingPanel).buildingId = param1;
         (m_buildingPanelArr[param1] as BaseBuildingPanel).show();
      }
      
      public function closeBuildingPanel(param1:int) : void
      {
         if(m_buildingPanelArr && m_buildingPanelArr[param1])
         {
            (m_buildingPanelArr[param1] as BaseBuildingPanel).hide();
         }
      }
      
      public function getClassType(param1:int) : int
      {
         if(param1 > 1000)
         {
            return param1 / 1000;
         }
         return param1;
      }
      
      public function getSubType(param1:int) : int
      {
         if(param1 > 1000)
         {
            return param1 % 1000;
         }
         return 0;
      }
      
      public function getBuildingId(param1:int, param2:int) : int
      {
         if(param2 == -1)
         {
            return param1;
         }
         return param1 * 1000 + param2;
      }
      
      private function getPanelByType(param1:int) : BaseBuildingPanel
      {
         var _loc2_:int = getClassType(param1);
         switch(_loc2_)
         {
            case 3:
            case 2:
               break;
            case 101:
               return new BuildingPanelMoonCake(param1);
            case 5:
               SoulTreasureControl.getInstance.showMainPanel();
               return null;
            case 4:
               return new BuildingPanelStorage();
            case 10:
               return new BuildingPanelRest();
            case 6:
               return new BuildingPanelWall(param1);
            case 7:
               return new BuildingPanelTower(param1);
            default:
               return new BaseBuildingPanel(param1);
         }
         return new BuildingPanelFoodOrStone(param1);
      }
      
      public function requestLevelUp(param1:int) : Boolean
      {
         var _loc4_:PromptMsgCanCallBack = null;
         var _loc2_:String = null;
         var _loc3_:AbsBuildingData = null;
         var _loc6_:String = null;
         var _loc5_:int;
         switch(_loc5_ = KingdomDataControl.getInstance().checkCanLevelUp(param1))
         {
            case 0:
               _loc3_ = KingdomDataControl.getInstance().getBuildingData(param1);
               if(_loc3_)
               {
                  KingdomSend.requestUpgradeBuilding(param1,_loc3_.level + 1);
                  return true;
               }
               break;
            case 1:
               _loc6_ = "城内其他建筑等级不能超过主城等级，先升级主城吧！";
               _loc4_ = new PromptMsgCanCallBack(_loc6_,"升级条件不满足",3);
               PromptWindowControl.getInstance().prompt(_loc4_);
               break;
            case 2:
            case 3:
               openResDialog(param1);
               break;
            case 4:
               _loc6_ = "该建筑物已升至最高等级。";
               _loc4_ = new PromptMsgCanCallBack(_loc6_,"提示",3);
               PromptWindowControl.getInstance().prompt(_loc4_);
               break;
            case 5:
               _loc6_ = "该建筑物尚未开放，现在无法升级。";
               _loc4_ = new PromptMsgCanCallBack(_loc6_,"提示",3);
               PromptWindowControl.getInstance().prompt(_loc4_);
               break;
            case 6:
               _loc6_ = "<p>升级该建筑需要资源:</p>";
               _loc2_ = KingdomDataControl.getInstance().getCostDescribe(param1);
               _loc6_ += _loc2_;
               _loc6_ = _loc6_ + "<br>（快去邀请好友来捐赠）";
               _loc4_ = new PromptMsgCanCallBack(_loc6_,"资源不足",3);
               PromptWindowControl.getInstance().prompt(_loc4_);
               break;
            case 16:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("训练中无法升级");
         }
         return false;
      }
      
      public function openSeedChoosePanel(param1:int, param2:int) : void
      {
         if(!m_seedChoosePanel)
         {
            m_seedChoosePanel = new SeedChoosePanel();
         }
         m_seedChoosePanel.setTypeAndGrid(param1,param2);
         m_seedChoosePanel.show();
      }
      
      public function requestAddSeed(param1:int, param2:Boolean = false, param3:int = -1) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = int(param2 ? 0 : this.m_seedChoosePanel.grid);
         if(param3 != -1)
         {
            _loc5_ = param3;
         }
         else
         {
            _loc5_ = this.m_seedChoosePanel.type;
         }
         KingdomSend.requestSetProduct(_loc5_,_loc4_,param1);
         if(m_seedChoosePanel)
         {
            m_seedChoosePanel.hide();
         }
      }
      
      public function createArrow() : void
      {
         var _loc6_:String = null;
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc7_:TowerBuildingData = KingdomDataControl.getInstance().getBuildingData(7) as TowerBuildingData;
         var _loc3_:int = KingdomDataControl.getInstance().getRealResNumByType(34);
         if(_loc3_ < 50)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("你的肉块不足，工人都没力气造箭");
            return;
         }
         if(_loc7_.arrowNum >= _loc7_.level * 100)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("你的弓箭数量已达当前等级的上限");
         }
         else
         {
            _loc4_ = _loc7_.level * 100 - _loc7_.arrowNum;
            _loc2_ = _loc4_ / 100 * 50;
            _loc1_ = _loc7_.level * 100;
            if(_loc2_ > KingdomDataControl.getInstance().getRealResNumByType(34))
            {
               _loc2_ = Math.floor(KingdomDataControl.getInstance().getRealResNumByType(34) / 50) * 50;
               _loc1_ = _loc2_ * 100 / 50 + _loc7_.arrowNum;
            }
            _loc6_ = StringUtil.format("是否使用{0}份肉块制造弓箭？\n你将拥有\n{1}——>{2}支弓箭",_loc2_,_loc7_.arrowNum,_loc1_);
            _loc5_ = new PromptMsgCanCallBack(_loc6_,"城主你好",2,sendCreateArrow);
            _loc5_.yesLabel = "确定";
            _loc5_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc5_);
         }
      }
      
      private function sendCreateArrow() : void
      {
         KingdomTowerSend.request_unify_tower_make_arrow();
      }
      
      public function consumeStone() : void
      {
         var _loc7_:String = null;
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:WallBuildingData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
         var _loc2_:int = KingdomDataControl.getInstance().getRealResNumByType(33);
         if(_loc2_ < 10)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("你的石料不足，无法加固城墙");
            return;
         }
         if(_loc3_.duration >= 100)
         {
            _loc7_ = "你的城墙耐久度已满，是否捐献10份石料，减轻仓库压力（请优先将您的石料用于建筑升级）";
         }
         else
         {
            _loc6_ = KingdomWallConfigData.getInstance().getItem(_loc3_.level).durationPer10;
            _loc1_ = Math.ceil((100 - _loc3_.duration) / _loc6_) * 10;
            _loc4_ = 100;
            if(_loc1_ > KingdomDataControl.getInstance().getRealResNumByType(33))
            {
               _loc1_ = Math.floor(KingdomDataControl.getInstance().getRealResNumByType(33) / 10) * 10;
               _loc4_ = _loc1_ / 10 * _loc6_ + _loc3_.duration;
            }
            _loc7_ = StringUtil.format("是否使用{0}份石料加固您的城墙？\n加固后城墙耐久度变为{1}%",_loc1_,_loc4_);
         }
         _loc5_ = new PromptMsgCanCallBack(_loc7_,"城主你好",2,sendConsumeStone);
         _loc5_.yesLabel = "确定";
         _loc5_.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_loc5_);
      }
      
      private function sendConsumeStone() : void
      {
         KingdomSend.requestUnifyDonate(10);
      }
      
      public function openLiberateCityAfterReward() : void
      {
         var _loc4_:String = "太棒了！" + GameData.me.name + " 君主\n战鬼已经从你的城池里消失，你的【主城】【仓库】【产粮坊】【采石场】【征战】已开放。请领取奖励。";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc4_,"城池开发",3,onPromptOk);
         _loc2_.noCallBack = onPromptOk;
         var _loc3_:PropBaseData = GameData.g_propList.getProp(33);
         _loc3_.curHeapNum = 20;
         _loc2_.pustProp(_loc3_);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(34);
         _loc1_.curHeapNum = 20;
         _loc2_.pustProp(_loc1_);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function onPromptOk(param1:MouseEvent = null) : void
      {
         UnifyTaskModule.getInstance().showStoryDialog_Secret_Girl();
         PromptControl.getInstance().autoDestroyText("成功领取【石料】×20 【肉块】×20");
      }
      
      public function resetMainButtonReward() : void
      {
         if(UnifyTaskModule.getInstance().recoverReward == 1 && KingdomDataControl.kingdom_status == 1)
         {
            SpecialRewardControl.getInstance().updateCount(14,1);
            return;
         }
         if(UnifyTaskModule.getInstance().recoverReward == 0)
         {
            SpecialRewardControl.getInstance().updateCount(14,1);
            return;
         }
         SpecialRewardControl.getInstance().updateCount(14,0);
      }
      
      public function showBackGroundEffect(param1:String) : void
      {
         if(m_panel)
         {
            m_panel.showBackGroundEffect(param1);
         }
      }
      
      public function enterExpedition(param1:int) : void
      {
         if(RoomControl.getInstance().isInRoom == true)
         {
            PromptControl.getInstance().autoDestroyText("在房间内无法进行征战。");
            return;
         }
         KingdomSend.requestExpeditionId(param1);
      }
      
      public function openBackGroundPanel() : void
      {
         if(!m_backGroundPanel)
         {
            m_backGroundPanel = new KingdomChooseBackGroundPanel();
         }
         m_backGroundPanel.show();
      }
      
      private function showMask() : void
      {
         if(!m_mask)
         {
            m_mask = DisplayTool.getMaskWithRect();
            Global.g_SceneManager.addChildToScene(m_mask,9);
         }
      }
      
      private function hideMask() : void
      {
         if(m_mask)
         {
            Global.g_SceneManager.removeChildFromScene(m_mask,9);
            m_mask = null;
         }
      }
      
      public function playSuperMoonCake(param1:Function = null, param2:String = "", param3:String = "") : void
      {
         var _callBack:Function = param1;
         var _mcName:String = param2;
         var _bitmapName:String = param3;
         var subCallBack:* = function():void
         {
            hideMask();
            _callBack();
         };
         showMask();
         RewardBubbleControl.getInstance().addBitmapBubble("Kingdom_SuperSugar",1,new Point(400,275),new Point(805,515),subCallBack);
      }
      
      public function playSuperCandyAnimation(param1:int) : void
      {
         var _itemId:int = param1;
         var _getSuperMoonCake:* = function():void
         {
            var _loc2_:Point = null;
            var _loc1_:int = 2;
            while(_loc1_-- > 0)
            {
               _loc2_ = new Point(579 + Math.random() * 60,165 + Math.random() * 40);
               RewardBubbleControl.getInstance().addBubble(_itemId,1,_loc2_);
            }
         };
         var _bitmapName:String = "KingdomLevel_" + _itemId + "_Png";
         this.playSuperMoonCake(_getSuperMoonCake,"fla_mcItem",_bitmapName);
      }
      
      public function updateTopButton(param1:int) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateTopButton(param1);
         }
      }
      
      public function useBgItem(param1:int, param2:int) : void
      {
         var _loc5_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         _loc5_ = "你现在使用背景卡吗";
         _loc3_ = new PromptMsgCanCallBack(_loc5_,"提示",2);
         var _loc4_:PropBaseData = GameData.g_propList.getProp(param2);
         if(_loc4_ == null)
         {
            return;
         }
         _loc4_.curHeapNum = 1;
         _loc3_.pustProp(_loc4_);
         _loc3_.yesLabel = "确定";
         _loc3_.yesCallBack = onCallBackUseItem;
         m_iBgItemIndex = param1;
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      private function onCallBackUseItem() : void
      {
         Send.useRenew(m_iBgItemIndex);
      }
      
      public function updateItemBtnsPanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.update();
         }
      }
      
      public function addSeedAuto() : void
      {
      }
      
      public function repairLockSoulBug() : void
      {
         var _loc3_:PropBaseData = null;
         var _loc1_:int = 0;
         if(m_haveRepaired)
         {
            return;
         }
         var _loc4_:Dictionary = DataBackpackControl.getInstance().dic;
         for each(var _loc2_:String in _loc4_)
         {
            _loc3_ = GameData.g_goodsList.getItem(_loc2_);
            m_haveRepaired = true;
            if(_loc3_)
            {
               if(_loc3_.ItemKind1 == 1 && _loc3_.ItemKind2 == 16)
               {
                  if(_loc3_.lockState2 != 0 && checkInBuilding(_loc2_) == false)
                  {
                     switch(int(_loc3_.lockState2) - 1)
                     {
                        case 0:
                           _loc1_ = 1;
                           break;
                        case 10:
                           _loc1_ = 2;
                     }
                     KingdomSend.request_soulball_train_lock_check(_loc1_,_loc3_.specId);
                  }
               }
            }
         }
      }
      
      private function checkInBuilding(param1:String) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:CampBuildingData = null;
         _loc4_ = 1;
         while(_loc4_ <= 3)
         {
            _loc2_ = getBuildingId(5,_loc4_);
            _loc5_ = KingdomDataControl.getInstance().getBuildingData(_loc2_) as CampBuildingData;
            if(_loc5_.soulUId == param1)
            {
               return true;
            }
            _loc4_++;
         }
         var _loc3_:WallBuildingData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
         if(_loc3_.curSoul && _loc3_.curSoul.specId == param1)
         {
            return true;
         }
         return false;
      }
      
      public function openAnimalCampPanel() : void
      {
         if(!m_animalCampPanel)
         {
            m_animalCampPanel = new AnimalCampPanel();
         }
         if(!m_animalCampPanel.isPopUp)
         {
            m_animalCampPanel.show();
         }
      }
      
      public function updateShowTime(param1:int) : void
      {
         if(m_animalCampPanel && m_animalCampPanel.isPopUp)
         {
            m_animalCampPanel.showTime(param1);
         }
      }
      
      public function updateText() : void
      {
         if(m_animalCampPanel && m_animalCampPanel.isPopUp)
         {
            m_animalCampPanel.updateText();
         }
      }
      
      public function openEggPanel(param1:int, param2:PropBaseData) : void
      {
         m_buildingId = param1;
         m_prop = param2;
         if(!m_eggPanel)
         {
            m_eggPanel = new AnimalCampEggUpgradePanel();
         }
         if(!m_eggPanel.isPopUp)
         {
            m_eggPanel.show();
         }
         m_eggPanel.update();
      }
      
      public function openChiPanel(param1:int) : void
      {
         m_buildingId = param1;
         if(!m_chiPanel)
         {
            m_chiPanel = new AnimalCampChiUpPanel();
         }
         if(!m_chiPanel.isPopUp)
         {
            m_chiPanel.show();
         }
         m_chiPanel.update();
      }
      
      public function openBelongSoulPanel(param1:int, param2:int) : void
      {
         if(!m_belongSoulPanel)
         {
            m_belongSoulPanel = new AnimalCampBelongSoulPanel();
         }
         if(!m_belongSoulPanel.isPopUp)
         {
            m_belongSoulPanel.show();
         }
         m_belongSoulPanel.update(param1,param2);
      }
      
      public function closeBelongSoulPanel() : void
      {
         if(m_belongSoulPanel && m_belongSoulPanel.isPopUp)
         {
            m_belongSoulPanel.hide();
         }
      }
   }
}

