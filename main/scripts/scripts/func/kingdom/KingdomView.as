package func.kingdom
{
   import cfg.Global;
   import control.TimeManage;
   import control.catchAnything.CatchItemResControl;
   import control.catchCat.CatchContainerControl;
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.LogOnData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import func.EffectCompo;
   import func.LuckyGP.LuckyGPControl;
   import func.explore.ExploreModule;
   import func.kingdom.animation.AnimationItem;
   import func.kingdom.backGround.KingdomBackGroundData;
   import func.kingdom.childFunc.DrigBottleItem;
   import func.kingdom.childFunc.KingdomExchangeMobile;
   import func.kingdom.childFunc.KingdomStuffAnimalCamp;
   import func.kingdom.childFunc.KingdomStuffMieMieYear;
   import func.kingdom.childFunc.KingdomWorldAttack;
   import func.kingdom.childFunc.PlantTreeItem;
   import func.kingdom.data.AbsBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.kingdomTopButton.KingdomTopButtonControl;
   import func.kingdom.kingdomTopButton.KingdomTopButtonHolder;
   import func.kingdom.other.OtherKingdomData;
   import func.kingdom.protocal.KingdomCampSend;
   import func.kingdom.ui.KingdomBuildingItem;
   import func.kingdom.ui.KingdomButtonPanel;
   import func.kingdom.ui.KingdomFriendPanel;
   import func.kingdom.ui.KingdomTitle;
   import func.kingdomNew.ui.KingdomBossItem;
   import func.mission.MissionModule;
   import func.repeatEffect.BaseRepeatEffect;
   import func.tenguCity.TenguCityModule;
   import func.tiangou.TiangouModule;
   import func.unifyTask.UnifyTaskModule;
   import net.protocol.kingdom.KingdomSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonSubUI;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.steel.SteelController;
   import uiComponent.myInterface.AbsChildFunction;
   import uiComponent.myInterface.IChildFunction;
   import utils.DisplayTool;
   import utils.easing.TweenUtil;
   
   public class KingdomView extends CommonWindow
   {
      
      public static const REFRSH_ALL:int = 0;
      
      public static const REFRESH_TITLE:int = 1;
      
      public static const REFRESH_BUILDING:int = 2;
      
      public static const REFRESH_BUTTON:int = 3;
      
      public static const CHILD_SECRET_SHOP:int = 1;
      
      public static const CHILD_HELL_DOOR:int = 2;
      
      public static const CHILD_WORLD_ATTACK:int = 3;
      
      protected var m_mcButtonPanel:KingdomButtonPanel;
      
      protected var m_mcTitle:KingdomTitle;
      
      protected var m_buildingArr:Array;
      
      private var m_mySoul:MovieClip;
      
      private var m_animationItem:AnimationItem;
      
      private var m_mcFrontTree:MovieClip;
      
      protected var m_subUIVec:Vector.<CommonSubUI>;
      
      private var m_triggerTree:MovieClip;
      
      protected var m_bossArr:Array;
      
      private var m_backGroundEffectHolder:MovieClip;
      
      private var m_backGroundEffect:BaseRepeatEffect;
      
      private var m_friendPanel:KingdomFriendPanel;
      
      private var m_hasPlayed:Boolean;
      
      private var m_kingdomItemContainer:MovieClip;
      
      private var m_hasSendOnce:Boolean;
      
      private var m_childDic:Dictionary = new Dictionary();
      
      private var m_mcBackGround:MovieClip;
      
      private var m_compi:EffectCompo;
      
      private var m_sortDepthArr:Array = [];
      
      private var m_shouldRefresh:Boolean;
      
      private var m_resetMark:Boolean;
      
      private var m_showMovie:Boolean;
      
      private var m_callback:Function;
      
      private var m_isPlaying:Boolean;
      
      private var m_mask:Sprite;
      
      private var m_showList:Array;
      
      private var m_currentShow:MovieClip;
      
      private var m_currentStep:int;
      
      private var m_titleIndex:int;
      
      private var m_effecteName:String;
      
      private var m_floorBitMap:ResetBitmap;
      
      private var m_floorName:String = "";
      
      public function KingdomView(param1:MovieClip = null)
      {
         var _loc2_:KingdomWorldAttack = new KingdomWorldAttack();
         m_childDic[3] = _loc2_;
         m_childFuncVec = new Vector.<IChildFunction>();
         m_childFuncVec.push(new PlantTreeItem(1));
         m_childFuncVec.push(new PlantTreeItem(2));
         m_childFuncVec.push(new PlantTreeItem(3));
         m_childFuncVec.push(new KingdomStuffMieMieYear());
         m_childFuncVec.push(new KingdomStuffAnimalCamp());
         m_childFuncVec.push(new KingdomExchangeMobile());
         m_childFuncVec.push(new DrigBottleItem(1));
         m_childFuncVec.push(new DrigBottleItem(2));
         m_childFuncVec.push(new DrigBottleItem(3));
         m_childFuncVec.push(new DrigBottleItem(4));
         m_childFuncVec.push(new DrigBottleItem(5));
         m_childFuncVec.push(_loc2_);
         super(param1);
      }
      
      override protected function createChildFuncChildren() : void
      {
         if(m_childFuncVec)
         {
            for each(var _loc1_:IChildFunction in m_childFuncVec)
            {
               _loc1_.createChildren(m_kingdomItemContainer);
               _loc1_.pushMovingObject(this);
            }
         }
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc4_:KingdomBuildingItem = null;
         var _loc3_:int = 0;
         super.abs_initChildrenName();
         if(this.initialized)
         {
            this.update();
            return;
         }
         this.initialized = true;
         m_subUIVec = new Vector.<CommonSubUI>();
         m_kingdomItemContainer = m_mainView["fla_mcEmptyBuildingLayer"] as MovieClip;
         m_backGroundEffectHolder = m_mainView["fla_mcBackgroundEffect"];
         m_backGroundEffectHolder.mouseChildren = false;
         m_backGroundEffectHolder.mouseEnabled = false;
         m_mcBackGround = m_mainView["fla_mcBackGround"] as MovieClip;
         m_mcBackGround.gotoAndStop(1);
         TiangouModule.skyChange.pushKingdomBackGround(m_mcBackGround);
         m_mcFrontTree = m_mainView["fla_mcTree"];
         m_mcFrontTree.mouseChildren = false;
         m_mcFrontTree.mouseEnabled = false;
         Global.g_CatchItemModule.pushObjectOnContainer(1,1,m_mainView["fla_mcCatchCatLayer"],0,0,-1,this);
         m_triggerTree = m_mainView["fla_mcTriggerTree"] as MovieClip;
         m_triggerTree.addEventListener("click",onTriggerTreeClick);
         m_mcButtonPanel = new KingdomButtonPanel(m_mainView["fla_mcButtonPanel"] as MovieClip);
         var _loc1_:MovieClip = m_mainView["fla_mcTitle"] as MovieClip;
         m_mcTitle = new KingdomTitle(_loc1_);
         m_titleIndex = m_mainView.getChildIndex(_loc1_);
         KingdomTopButtonControl.getInstance().topButtonHolder = new KingdomTopButtonHolder(m_mainView["fla_mcTopButton"],this,0);
         m_buildingArr = [];
         for each(var _loc2_:int in KingdomDataControl.BUILDING_ARR)
         {
            if(_loc2_ == 5)
            {
               _loc3_ = 1;
               while(_loc3_ <= 3)
               {
                  _loc4_ = new KingdomBuildingItem(this,_loc2_,"KingdomBuilding_" + _loc2_);
                  m_buildingArr.push(_loc4_);
                  _loc4_.subIndex = _loc3_;
                  pushSubUI(_loc4_);
                  _loc3_++;
               }
            }
            else
            {
               _loc4_ = new KingdomBuildingItem(this,_loc2_,"KingdomBuilding_" + _loc2_);
               m_buildingArr.push(_loc4_);
               pushSubUI(_loc4_);
            }
         }
         this.m_mySoul = m_mainView["fla_mcMySoul"] as MovieClip;
         m_friendPanel = new KingdomFriendPanel(m_mainView["fla_mcFriendPanel"] as MovieClip);
         if(UnifyTaskModule.getInstance().showRecoverDialog())
         {
            this.m_hasPlayed = true;
         }
         KingdomStoryControl.getInstance().showDinosaurStory();
         addZhouTai();
         LuckyGPControl.getInstance().requestMainData();
         KingdomModule.getInstance().repairLockSoulBug();
         addAnniversary();
      }
      
      private function onTriggerTreeClick(param1:MouseEvent) : void
      {
         if(LogOnData.isJin())
         {
            KingdomModule.getInstance().startAutoGetRes();
         }
         else
         {
            PromptControl.getInstance().debugText("不是jin");
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         hasMask = true;
         moveable = false;
         m_barType = 1;
         closeByEsc = false;
         addResourceArr(["Kingdom","KingdomChooseBackground"]);
         mainViewClass = "Fla_Kingdom_Mc";
         exclusiveType = 1;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         this.update();
         KingdomTopButtonControl.getInstance().updateTopButton();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         checkCollect();
         TimeManage.getInstance().add(3000,checkCollect);
         KingdomStoryControl.getInstance().showDinosaurStory();
         this.update();
         KingdomCampSend.request_barrack_train_data();
      }
      
      private function checkCollect() : void
      {
         var _loc2_:AbsBuildingData = null;
         var _loc1_:Boolean = false;
         for each(var _loc3_:int in KingdomDataControl.BUILDING_ARR)
         {
            _loc2_ = KingdomDataControl.getInstance().getBuildingData(_loc3_);
            if(_loc2_.checkHasCollect())
            {
               _loc1_ = true;
            }
         }
         if(_loc1_)
         {
            this.update();
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         TimeManage.getInstance().remove(checkCollect);
         if(this.m_loadCompleted && m_backGroundEffect)
         {
            m_backGroundEffect.stop();
         }
         if(m_resetMark)
         {
            m_resetMark = false;
            KingdomModule.getInstance().resetReceiveData();
         }
         m_hasPlayed = false;
         m_hasSendOnce = false;
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
      }
      
      public function setAllBuildingEnable(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_buildingArr.length)
         {
            (m_buildingArr[_loc2_] as KingdomBuildingItem).setFireVisible(!param1);
            (m_buildingArr[_loc2_] as KingdomBuildingItem).enabled = param1;
            _loc2_++;
         }
      }
      
      private function openFunctionPanel() : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc1_:int = KingdomModule.getInstance().functionType;
         if(KingdomDataControl.m_ifAllRecover)
         {
            switch(_loc1_ - 1)
            {
               case 0:
                  ExploreModule.getInstance().openExplorePanel();
                  break;
               case 1:
                  KingdomModule.getInstance().openFunctionPanel(101);
                  break;
               case 2:
                  TenguCityModule.getInstance().openTenguCityPanel();
                  break;
               case 3:
                  AdventureMapContorl.getInstance().openToPass(205324);
            }
         }
         else if(_loc1_ != 0)
         {
            _loc3_ = "请先收复自己的城池";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"提示",3);
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         KingdomModule.getInstance().functionType = 0;
      }
      
      private function initBoss() : void
      {
         var _loc1_:int = 0;
         var _loc2_:KingdomBossItem = null;
         m_bossArr = [];
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            _loc2_ = new KingdomBossItem(this,_loc1_,"KingdomBoss" + _loc1_);
            _loc2_.setter("visible",true);
            m_bossArr.push(_loc2_);
            pushSubUI(_loc2_);
            _loc1_++;
         }
      }
      
      protected function pushSubUI(param1:CommonSubUI) : void
      {
         m_subUIVec.push(param1);
         param1.addEventListener("complete",onSubUIComplete);
         param1.startLoad();
         m_sortDepthArr.push(param1);
      }
      
      private function onSubUIComplete(param1:Event) : void
      {
         var _loc2_:CommonSubUI = null;
         var _loc3_:int = 0;
         if(this.m_kingdomItemContainer)
         {
            _loc2_ = param1.currentTarget as CommonSubUI;
            _loc3_ = m_subUIVec.indexOf(_loc2_);
            m_subUIVec.splice(_loc3_,1);
            m_kingdomItemContainer.addChild(_loc2_.content);
            if(m_subUIVec.length <= 0)
            {
               updateDisplayObjectByDepth();
            }
         }
      }
      
      public function updateDisplayObjectByDepth() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Array = m_sortDepthArr;
         if(_loc2_.length <= 1)
         {
            return;
         }
         _loc2_.sortOn("near",16);
         _loc1_ = 0;
         while(_loc1_ < _loc2_.length)
         {
            m_kingdomItemContainer.setChildIndex(_loc2_[_loc1_].content,_loc1_);
            _loc1_++;
         }
      }
      
      public function setAllBossVisible(param1:Boolean) : void
      {
         if(param1)
         {
            if(m_bossArr)
            {
               for each(var _loc3_:KingdomBossItem in m_bossArr)
               {
                  _loc3_.setter("visible",true);
               }
               return;
            }
            initBoss();
         }
         else if(m_bossArr)
         {
            for each(var _loc2_:KingdomBossItem in m_bossArr)
            {
               _loc2_.setter("visible",false);
               DisplayTool.stopMovieClip(_loc2_.content);
               if(_loc2_.content.parent)
               {
                  _loc2_.content.parent.removeChild(_loc2_.content);
               }
            }
         }
      }
      
      private function updateWhenRecover() : void
      {
         KingdomDataControl.m_ifAllRecover = true;
         setAllBossVisible(false);
         if(UnifyTaskModule.getInstance().recoverReward == 0)
         {
            UnifyTaskModule.getInstance().openRecoverPanel();
         }
         else if(KingdomDataControl.kingdom_status == 1)
         {
            KingdomSend.createUnifyData();
         }
         else if(KingdomDataControl.kingdom_status != 1)
         {
            if(!m_hasSendOnce)
            {
               m_hasSendOnce = true;
            }
         }
      }
      
      public function update(param1:int = 0) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         if(!this.m_loadCompleted)
         {
            return;
         }
         if(this.visible == false)
         {
            m_shouldRefresh = true;
            return;
         }
         var _loc6_:Array = UnifyTaskModule.getInstance().getRecoverList();
         _loc4_ = 0;
         while(_loc4_ < _loc6_.length)
         {
            if(_loc6_[_loc4_] != 1)
            {
               _loc2_++;
            }
            _loc4_++;
         }
         if(_loc2_ <= 0)
         {
            updateWhenRecover();
         }
         else
         {
            setAllBossVisible(true);
            KingdomDataControl.m_ifAllRecover = false;
         }
         for each(var _loc7_:KingdomBuildingItem in this.m_buildingArr)
         {
            _loc7_.readyToUpdate(param1);
         }
         var _loc5_:OtherKingdomData = PlayerKingdomControl.getInstance().getMyData();
         m_mcButtonPanel.update(_loc5_);
         m_mcTitle.update(GameData.me);
         m_friendPanel.update();
         openFunctionPanel();
         updateChildFunc(_loc5_);
         this.showBackGroundEffect(KingdomBackGroundData.currentBg);
         updateBackGround();
         var _loc3_:OtherKingdomData = PlayerKingdomControl.getInstance().getMyData();
         showFloor(_loc3_.currentFloorBg);
      }
      
      public function openStory() : void
      {
         tryShowMovie();
      }
      
      public function updateFriendPanel() : void
      {
         if(m_friendPanel)
         {
            m_friendPanel.update();
         }
      }
      
      private function onUpdateButton(param1:LocalEvent) : void
      {
         var _loc2_:Array = param1.Parameter;
         if(_loc2_[0] != 2)
         {
            return;
         }
         switch(_loc2_[1])
         {
            case 1:
               PlayerKingdomControl.getInstance().state1 = _loc2_[2];
               break;
            case 2:
               PlayerKingdomControl.getInstance().state2 = _loc2_[2];
               break;
            case 3:
               PlayerKingdomControl.getInstance().state3 = _loc2_[2];
               break;
            case 4:
               PlayerKingdomControl.getInstance().state4 = _loc2_[2];
               break;
            case 5:
               PlayerKingdomControl.getInstance().state5 = _loc2_[2];
         }
      }
      
      public function updateChildFunc(param1:OtherKingdomData) : void
      {
         for each(var _loc2_:IChildFunction in m_childFuncVec)
         {
            _loc2_.update(param1);
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(param1)
         {
            if(this.m_loadCompleted && m_backGroundEffect)
            {
               m_backGroundEffect.start();
            }
         }
         else if(!param1)
         {
            if(this.m_loadCompleted && m_backGroundEffect)
            {
               m_backGroundEffect.stop();
            }
         }
      }
      
      public function stopLoading() : void
      {
         if(!this.m_loadCompleted)
         {
            this.m_loadingBar.onComplete(this);
            this.m_startLoad = false;
         }
      }
      
      public function resetLoadInfo() : void
      {
      }
      
      private function tryShowMovie() : Boolean
      {
         if(GameData.me.maxSoulLevel >= 30)
         {
            KingdomStoryControl.getInstance().startStory(0);
            m_showMovie = true;
            m_hasPlayed = true;
            return true;
         }
         return m_showMovie;
      }
      
      public function showMovieClip(param1:Array, param2:Function = null) : void
      {
         m_showList = param1;
         m_callback = param2;
         m_isPlaying = true;
         MissionModule.getInstance().taskListVisible = false;
         m_mask = DisplayTool.getMaskWithRect();
         this.addChild(m_mask);
         m_currentStep = 0;
         showOneStep();
      }
      
      private function showOneStep() : void
      {
         m_currentShow = Global.g_ResourcesManager.getResForDisObj(m_showList[m_currentStep]) as MovieClip;
         if(!m_currentShow)
         {
            showMovieClipEnd();
            return;
         }
         switch(m_currentStep)
         {
            case 0:
               m_currentShow.x = -106;
               m_currentShow.y = 260;
         }
         this.addChild(m_currentShow);
         m_currentShow.addEventListener("complete",onOneStepEnd);
         m_currentShow.gotoAndPlay(1);
      }
      
      private function onOneStepEnd(param1:Event) : void
      {
         this.removeChild(m_currentShow);
         m_currentShow.stop();
         m_currentShow.removeEventListener("complete",onOneStepEnd);
         m_currentShow = null;
         m_currentStep = m_currentStep + 1;
         showOneStep();
      }
      
      private function showMovieClipEnd() : void
      {
         MissionModule.getInstance().taskListVisible = true;
         if(this.contains(m_mask))
         {
            this.removeChild(m_mask);
         }
         m_mask = null;
         m_isPlaying = false;
         if(m_callback != null)
         {
            m_callback();
         }
      }
      
      public function showBackGroundEffect(param1:String) : void
      {
         if(m_effecteName == param1)
         {
            return;
         }
         m_effecteName = param1;
         if(m_backGroundEffect)
         {
            m_backGroundEffect.stop();
            if(m_backGroundEffectHolder.contains(m_backGroundEffect))
            {
               m_backGroundEffectHolder.removeChild(m_backGroundEffect);
            }
            m_backGroundEffect = null;
         }
         if(m_effecteName == "")
         {
            return;
         }
         var _loc2_:Class = KingdomModule.classArr[m_effecteName] as Class;
         m_backGroundEffect = new _loc2_() as BaseRepeatEffect;
         if(m_backGroundEffect)
         {
            m_backGroundEffectHolder.addChild(m_backGroundEffect);
            m_backGroundEffect.start();
            m_backGroundEffectHolder.alpha = 0;
            TweenUtil.tweenTo(m_backGroundEffectHolder,1.5,{"alpha":1});
         }
      }
      
      private function initRunItem() : void
      {
         if(m_mainView["fla_mcRunCaopi"])
         {
            m_mainView.removeChild(m_mainView["fla_mcRunCaopi"]);
         }
         if(m_mainView["fla_mcRunPangde"])
         {
            m_mainView.removeChild(m_mainView["fla_mcRunPangde"]);
         }
      }
      
      protected function onCaopiClick(param1:Event) : void
      {
      }
      
      public function updateTopButton(param1:int) : void
      {
      }
      
      private function updateBackGround() : void
      {
         m_mcBackGround.gotoAndStop(1);
      }
      
      private function showFloor(param1:String) : void
      {
         if(m_floorName == param1)
         {
            return;
         }
         m_floorName = param1;
         if(m_floorBitMap && m_floorBitMap.parent)
         {
            m_floorBitMap.parent.removeChild(m_floorBitMap);
         }
         m_floorBitMap = new ResetBitmap(param1);
         m_mainView["fla_mcBGHoder"].addChild(m_floorBitMap);
         m_mainView["fla_mcBGHoder"].alpha = 0;
         TweenUtil.tweenTo(m_mainView["fla_mcBGHoder"],1.5,{"alpha":1});
         switch(param1)
         {
            case "scene_chengchi_yunhai_floor":
            case "scene_chengchi_huoshan_floor":
            case "scene_chengchi_bingxue_floor":
               m_mcFrontTree.visible = false;
               break;
            default:
               m_mcFrontTree.visible = true;
         }
      }
      
      private function addZhouTai() : void
      {
         CatchItemResControl.getInstance().pushObjectOnContainer(5,3,m_mainView,725,1);
         CatchItemResControl.getInstance().pushObjectOnContainer(4,3,m_mainView,66,17);
         CatchContainerControl.pushContainer(76,m_mainView);
      }
      
      private function addHammerShow() : void
      {
         SteelController.instance.initPanel(m_mainView["fla_mcSteel"]);
      }
      
      public function updateByChildId(param1:int) : void
      {
         var _loc2_:OtherKingdomData = null;
         if(m_childDic[param1] != null)
         {
            _loc2_ = PlayerKingdomControl.getInstance().getMyData();
            (m_childDic[param1] as IChildFunction).update(_loc2_);
         }
      }
      
      private function addAnniversary() : void
      {
      }
      
      public function getChildById(param1:int) : AbsChildFunction
      {
         if(m_childDic[param1] != null)
         {
            return m_childDic[param1] as AbsChildFunction;
         }
         return null;
      }
   }
}

