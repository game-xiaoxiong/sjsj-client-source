package func.kingdom.other
{
   import cfg.Global;
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.events.Event;
   import func.EffectCompo;
   import func.kingdom.KingdomModule;
   import func.kingdom.PlayerKingdomControl;
   import func.kingdom.childFunc.KingdomStuffAnimalCamp;
   import func.kingdom.childFunc.KingdomStuffMieMieYear;
   import func.kingdom.childFunc.PlantTreeItem;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.ui.KingdomButtonPanel;
   import func.kingdom.ui.KingdomFriendPanel;
   import func.kingdom.ui.KingdomTitle;
   import func.repeatEffect.BaseRepeatEffect;
   import func.tiangou.TiangouModule;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.myInterface.IChildFunction;
   import uiComponent.window.F_window;
   import utils.DisplayTool;
   
   public class OtherKingdomView extends F_window
   {
      
      protected var m_mcButtonPanel:KingdomButtonPanel;
      
      private var m_kingdomItemContainer:MovieClip;
      
      protected var m_mcTitle:KingdomTitle;
      
      protected var m_subUIVec:Vector.<CommonSubUI>;
      
      protected var m_buildingArr:Array;
      
      private var m_bossArr:Array;
      
      private var m_data:OtherKingdomData;
      
      private var m_pid:int;
      
      private var m_mcBackGround:MovieClip;
      
      private var m_sortDepthArr:Array = [];
      
      private var m_loadingMc:MovieClip;
      
      private var m_shouldClose:Boolean;
      
      private var m_hasRunOne:Boolean;
      
      private var m_failMc:MovieClip;
      
      private var m_backGroundEffect:BaseRepeatEffect;
      
      private var m_titleIndex:int;
      
      private var m_effecteName:String;
      
      private var m_compi:EffectCompo;
      
      private var m_friendPanel:KingdomFriendPanel;
      
      private var m_floorBitMap:ResetBitmap;
      
      public function OtherKingdomView(param1:MovieClip = null)
      {
         m_childFuncVec = new Vector.<IChildFunction>();
         m_childFuncVec.push(new PlantTreeItem(1));
         m_childFuncVec.push(new PlantTreeItem(2));
         m_childFuncVec.push(new PlantTreeItem(3));
         m_childFuncVec.push(new KingdomStuffMieMieYear());
         m_childFuncVec.push(new KingdomStuffAnimalCamp());
         super(param1);
         isExclusive = true;
         exclusiveType = 1;
      }
      
      public function setPlayerId(param1:int, param2:Boolean = true) : void
      {
         if(this.m_pid != param1)
         {
            this.m_pid = param1;
            if(param2)
            {
               this.showLoadingMc();
            }
            this.update();
         }
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_barType = 1;
         this.addResourceArr(["Kingdom","KingdomAnimation"]);
      }
      
      override public function show() : void
      {
         super.show();
         OtherKingdomModule.getInstance().requestMoonCakeData();
         this.update();
         updateBackGround();
         if(this.m_loadCompleted && m_backGroundEffect)
         {
            m_backGroundEffect.start();
         }
      }
      
      override public function hide() : void
      {
         this.hideFailMc();
         this.hideLoadingMc(true);
         OtherKingdomModule.getInstance().onCloseView();
         m_pid = 0;
         if(this.m_loadCompleted && m_backGroundEffect)
         {
            m_backGroundEffect.stop();
         }
         super.hide();
      }
      
      override protected function createChildren() : void
      {
         var _loc3_:OtherBuildingItem = null;
         var _loc2_:int = 0;
         if(this.initialized)
         {
            this.update();
            return;
         }
         this.initialized = true;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_Kingdom_Mc") as MovieClip;
         m_kingdomItemContainer = m_mainView["fla_mcEmptyBuildingLayer"] as MovieClip;
         m_mcBackGround = m_mainView["fla_mcBackGround"] as MovieClip;
         updateBackGround();
         TiangouModule.skyChange.pushKingdomBackGround(m_mcBackGround);
         m_buildingArr = [];
         m_subUIVec = new Vector.<CommonSubUI>();
         for each(var _loc1_:int in KingdomDataControl.BUILDING_ARR)
         {
            if(_loc1_ == 5)
            {
               _loc2_ = 1;
               while(_loc2_ <= 3)
               {
                  _loc3_ = new OtherBuildingItem(this,_loc1_,"KingdomBuilding_" + _loc1_);
                  m_buildingArr.push(_loc3_);
                  _loc3_.subIndex = _loc2_;
                  pushSubUI(_loc3_);
                  _loc2_++;
               }
            }
            else
            {
               _loc3_ = new OtherBuildingItem(this,_loc1_,"KingdomBuilding_" + _loc1_);
               m_buildingArr.push(_loc3_);
               pushSubUI(_loc3_);
            }
         }
         m_mcButtonPanel = new KingdomButtonPanel(m_mainView["fla_mcButtonPanel"] as MovieClip);
         m_mcTitle = new KingdomTitle(m_mainView["fla_mcTitle"] as MovieClip);
         m_titleIndex = m_mainView.getChildIndex(m_mainView["fla_mcTitle"] as MovieClip);
         m_friendPanel = new KingdomFriendPanel(m_mainView["fla_mcFriendPanel"] as MovieClip);
         if(m_backGroundEffect)
         {
            m_backGroundEffect.start();
         }
         super.createChildren();
         this.update();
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
               update();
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
      
      public function setAllBossVisible(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_bossArr.length)
         {
            if(m_bossArr[_loc2_].visible != param1)
            {
               if(!param1)
               {
                  DisplayTool.stopMovieClip(m_bossArr[_loc2_]);
                  m_bossArr[_loc2_].visible = false;
               }
               else
               {
                  DisplayTool.playMovieClip(m_bossArr[_loc2_]);
                  m_bossArr[_loc2_].visible = true;
               }
            }
            _loc2_++;
         }
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         if(!this.m_loadCompleted)
         {
            return;
         }
         if(OtherKingdomModule.getInstance().isPlayerKingdomNotCreate(this.m_pid))
         {
            this.showFailMc();
            return;
         }
         var _loc1_:OtherKingdomData = PlayerKingdomControl.getInstance().getDataById(this.m_pid);
         if(!_loc1_)
         {
            this.showLoadingMc();
            return;
         }
         this.m_data = _loc1_;
         this.hideLoadingAndFailMc();
         this.m_mcTitle.update(m_data.playerData);
         if(m_buildingArr)
         {
            _loc2_ = 0;
            while(_loc2_ < m_buildingArr.length)
            {
               (m_buildingArr[_loc2_] as OtherBuildingItem).readyToUpdate();
               _loc2_++;
            }
         }
         m_friendPanel.update();
         this.m_mcButtonPanel.update(m_data);
         this.showBackGroundEffect(this.m_data.currentBgType);
         this.updateChildFunc(_loc1_);
         showFloor(m_data.currentFloorBg);
      }
      
      public function updateFriendPanel() : void
      {
         if(m_friendPanel)
         {
            m_friendPanel.update();
         }
      }
      
      public function updateChildFunc(param1:OtherKingdomData) : void
      {
         for each(var _loc2_:IChildFunction in m_childFuncVec)
         {
            _loc2_.update(param1);
         }
      }
      
      private function showLoadingMc() : void
      {
         if(!this.m_loadCompleted)
         {
            return;
         }
         this.hideFailMc();
         if(!m_loadingMc)
         {
            m_loadingMc = Global.g_ResourcesManager.getResForDisObj("Kingdom_OtherLoading_Mc") as MovieClip;
         }
         this.addChild(m_loadingMc);
         m_loadingMc.gotoAndPlay(1);
         m_loadingMc.addFrameScript(m_loadingMc.totalFrames - 1,onPlayEnd);
         m_shouldClose = false;
         m_hasRunOne = false;
      }
      
      private function onPlayEnd() : void
      {
         m_hasRunOne = true;
         if(m_shouldClose && m_hasRunOne)
         {
            this.hideLoadingMc();
         }
      }
      
      private function hideLoadingMc(param1:Boolean = false) : void
      {
         if(param1)
         {
            m_shouldClose = true;
            m_hasRunOne = true;
         }
         else
         {
            m_shouldClose = true;
         }
         if(m_shouldClose && m_hasRunOne && m_loadingMc && m_loadingMc.parent)
         {
            m_loadingMc.parent.removeChild(m_loadingMc);
            m_loadingMc.addFrameScript(m_loadingMc.totalFrames - 1,null);
            m_loadingMc.gotoAndStop(m_loadingMc.totalFrames - 1);
         }
      }
      
      private function showFailMc() : void
      {
         if(!this.m_loadCompleted)
         {
            return;
         }
         this.hideLoadingMc(true);
         if(!m_failMc)
         {
            m_failMc = Global.g_ResourcesManager.getResForDisObj("Kingdom_OtherFail_Mc") as MovieClip;
         }
         this.m_mainView.addChildAt(m_failMc,this.m_mainView.getChildIndex(this.m_closeBtn.getSelf()));
      }
      
      private function hideFailMc() : void
      {
         if(m_failMc && m_failMc.parent)
         {
            m_failMc.parent.removeChild(m_failMc);
         }
      }
      
      public function setAllBuildingFireVisible(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_buildingArr.length)
         {
            (m_buildingArr[_loc2_] as OtherBuildingItem).setFireVisible(param1);
            _loc2_++;
         }
      }
      
      private function hideLoadingAndFailMc() : void
      {
         this.hideFailMc();
         this.hideLoadingMc();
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
            if(m_mainView.contains(m_backGroundEffect))
            {
               m_mainView.removeChild(m_backGroundEffect);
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
            m_mainView.addChildAt(m_backGroundEffect,m_titleIndex);
            m_backGroundEffect.start();
         }
      }
      
      private function updateBackGround() : void
      {
         if(m_mcBackGround != null)
         {
            m_mcBackGround.gotoAndStop(1);
         }
      }
      
      private function showFloor(param1:String) : void
      {
         if(m_floorBitMap && m_floorBitMap.parent)
         {
            m_floorBitMap.parent.removeChild(m_floorBitMap);
         }
         m_floorBitMap = new ResetBitmap(param1);
         m_mainView["fla_mcBGHoder"].addChild(m_floorBitMap);
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(param1 && Boolean(this.isPopUp))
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
   }
}

