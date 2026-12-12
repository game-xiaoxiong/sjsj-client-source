package ui.newTower
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.DelayManage;
   import control.map.MapControl;
   import control.map.MapTransportControl;
   import control.player.RoleMonsterControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.ChatGoods;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import net.protocol.chat.Send;
   import net.protocol.map.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.loading.FightLoadingControl;
   import ui.map.BossPointArrow;
   import ui.newTower.data.NewTowerData;
   import ui.newTower.protocal.NewTowerSend;
   import ui.newTower.ui.NewTowerClearGp;
   import ui.newTower.ui.NewTowerClearProgress;
   import ui.newTower.ui.NewTowerInformationPanel;
   import ui.newTower.ui.NewTowerMainView;
   import ui.newTower.ui.NewTowerMovie;
   import ui.newTower.ui.NewTowerOpenDoor;
   import ui.newTower.ui.NewTowerRewardView;
   import ui.newTower.ui.NewTowerTimeView;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   
   public class NewTowerControl
   {
      
      public static const MAP_ID_BASE:int = 60100;
      
      public static const TOTAL_LAYER:int = 70;
      
      private static var g_instance:NewTowerControl;
      
      private var m_newTowerPanel:NewTowerMainView;
      
      private var m_newTowerRewardView:NewTowerRewardView;
      
      private var m_funcData:NewTowerData;
      
      private var m_selectedLayer:int;
      
      private var m_informationPanel:NewTowerInformationPanel;
      
      private var m_openDoorPanel:NewTowerOpenDoor;
      
      private var m_newTowerMovie:NewTowerMovie;
      
      private var m_lockDoor:MovieClip;
      
      private var m_uiArr:Array;
      
      private var m_timeBoard:NewTowerTimeView;
      
      private var m_needRewardView:Boolean = false;
      
      private var m_newTowerClearPanel:NewTowerClearGp;
      
      private var m_newTowerProgressPanel:NewTowerClearProgress;
      
      public function NewTowerControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_newTowerPanel = new NewTowerMainView();
         m_funcData = new NewTowerData();
         m_informationPanel = new NewTowerInformationPanel();
         m_newTowerRewardView = new NewTowerRewardView();
         m_newTowerMovie = new NewTowerMovie();
         m_openDoorPanel = new NewTowerOpenDoor();
         m_uiArr = [m_openDoorPanel];
         initGlobalEvent();
      }
      
      public static function getInstance() : NewTowerControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new NewTowerControl();
         return g_instance;
      }
      
      public function startToLoadUI() : void
      {
         m_uiArr.pop().justLoad();
         if(m_uiArr.length > 0)
         {
            DelayManage.getInstance().doDelay(1000,startToLoadUI);
         }
      }
      
      private function initGlobalEvent() : void
      {
         Global.g_NetEvents.addEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",onSwitchMap);
         Global.g_LocalEvents.addEventListener("switchInstanceAnimationEnd",this.onSwitchMapEnd);
         Global.g_LocalEvents.addEventListener("updatePackNum",onClueNumChange);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
         Global.g_LocalEvents.addEventListener("monster_die",onMonsterDie);
      }
      
      public function openInformationPanel(param1:int) : void
      {
         m_informationPanel.clueId = param1;
         m_informationPanel.show();
      }
      
      public function checkClueEnough() : Boolean
      {
         return m_funcData.checkClueEnough();
      }
      
      private function onClueNumChange(param1:LocalEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         if(_loc2_ == 30097)
         {
            m_newTowerPanel.readyToUpdateWhenMainData();
         }
      }
      
      public function openRewardView() : void
      {
         m_newTowerRewardView.show();
      }
      
      protected function onSwitchMap(param1:Event) : void
      {
         var _loc2_:int = MapControl.getInstance().mapData.id;
         if(_loc2_ > 60100 && _loc2_ <= 60100 + 70)
         {
            if(!m_lockDoor)
            {
               m_lockDoor = Global.g_ResourcesManager.getResForDisObj("NewTower_LockDoor_Mc") as MovieClip;
            }
            m_funcData.playingFloor = _loc2_ - 60100;
            if(m_funcData.playingFloor % 10 == 0)
            {
               MapTransportControl.getInstance().addTransportShow(m_lockDoor);
            }
            else
            {
               MapTransportControl.getInstance().removeTransportShow();
            }
            showTimeBoard();
         }
         else
         {
            m_funcData.playingFloor = 0;
            closeTimeBoard();
         }
      }
      
      protected function onMonsterDie(param1:Event) : void
      {
         var _loc4_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         if(RoleMonsterControl.getInstance().allMonsterBeKilled() == false)
         {
            return;
         }
         var _loc2_:int = MapControl.getInstance().mapData.id;
         if(_loc2_ > 60100 && _loc2_ <= 60100 + 70)
         {
            sendFloorInfo(_loc2_ - 60100);
            if(_loc2_ == 60100 + 70)
            {
               BossPointArrow.getBossPointArrow().destroy();
               if(m_funcData.keyNum <= 0)
               {
                  _loc4_ = "钥匙数目不足，无法进入下一重楼";
                  _loc3_ = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
                  _loc3_.yesLabel = "确认";
                  _loc3_.closeCallBack = exitPass;
                  _loc3_.yesCallBack = exitPass;
                  PromptWindowControl.getInstance().prompt(_loc3_);
               }
               else
               {
                  openDoorPanel(71);
               }
            }
         }
      }
      
      private function sendFloorInfo(param1:int) : void
      {
         var _loc2_:String = null;
         if(param1 % 10 != 0)
         {
            return;
         }
         _loc2_ = CommonUtils.getChineseNumStr(param1);
         var _loc3_:ChatGoods = new ChatGoods();
         _loc3_.putPlayer(1,GameData.me);
         _loc3_.putStr(2,_loc2_);
         net.protocol.chat.Send.sendTextMsgItems(9,624,_loc3_);
      }
      
      protected function exitToWorld(param1:Event) : void
      {
         var _loc2_:int = int(GameData.g_fromSceneToHere);
         PromptControl.getInstance().debugText("判断是弹正常副本还是弹奖励框");
         if(_loc2_ > 60100 && _loc2_ <= 60100 + 70)
         {
            PromptControl.getInstance().debugText("弹奖励框");
            MapTransportControl.getInstance().removeTransportShow();
         }
         if(_loc2_ > 60100 && _loc2_ <= 60100 + 70)
         {
            GameData.g_comPassList.onPassPass(601011);
         }
         closeTimeBoard();
      }
      
      protected function onSwitchMapEnd(param1:Event) : void
      {
         var _loc2_:int = MapControl.getInstance().mapData.id;
         if(_loc2_ > 60100 && _loc2_ <= 60100 + 70)
         {
            m_funcData.playingFloor = _loc2_ - 60100;
            showTimeBoard();
         }
         else
         {
            m_funcData.playingFloor = 0;
            closeTimeBoard();
         }
      }
      
      public function set selectedLayer(param1:int) : void
      {
         m_selectedLayer = param1;
      }
      
      public function get selectedLayer() : int
      {
         return m_selectedLayer;
      }
      
      public function get funcData() : NewTowerData
      {
         return m_funcData;
      }
      
      public function openNewTowerPanel() : void
      {
         m_newTowerPanel.show();
      }
      
      public function enterNewTower() : void
      {
         beforeEnterPass();
      }
      
      public function requestMainData() : void
      {
         NewTowerSend.requestNewTowerData();
      }
      
      public function requestEnterPass() : void
      {
         m_newTowerPanel.hide();
         m_funcData.enterPassFloor = m_funcData.lastFloor + 1;
         FightLoadingControl.getInstance().type = 1;
         FightLoadingControl.getInstance().start(onLoadingFightResCompleted);
      }
      
      private function onLoadingFightResCompleted() : void
      {
         NewTowerSend.requestEnterNewTower();
      }
      
      public function requestOpenDoor(param1:int = 2) : void
      {
         NewTowerSend.requestOpenTheDoor(param1);
      }
      
      public function requestYestReward() : void
      {
         NewTowerSend.requestYestReward();
      }
      
      public function receiveExitPass(param1:int, param2:int) : void
      {
         m_funcData.justLayer = param1;
         m_funcData.justTotalTime = param2;
         if(param1 == m_funcData.enterPassFloor - 1)
         {
            openNewTowerPanel();
         }
         else
         {
            if(m_funcData.justLayer == 70)
            {
               m_needRewardView = true;
               return;
            }
            openRewardView();
         }
      }
      
      public function receiveMainData(param1:int, param2:int, param3:int, param4:int, param5:Boolean, param6:int, param7:int, param8:int, param9:int) : void
      {
         m_funcData.keyNum = param1;
         m_funcData.lastFloor = param2;
         m_funcData.curMaxFloor = param3;
         m_funcData.yestMaxFloor = param4;
         m_funcData.yestRewardEnable = param5;
         m_funcData.bigFloor = param6;
         m_funcData.restartTime = param7;
         m_funcData.historyMax = param8;
         m_funcData.isGetSoul = param9;
         m_newTowerPanel.readyToUpdateWhenMainData();
      }
      
      public function receiveClueReward() : void
      {
      }
      
      public function receiveYestReward() : void
      {
      }
      
      public function showTimeBoard() : void
      {
         if(m_timeBoard == null)
         {
            m_timeBoard = new NewTowerTimeView();
         }
         m_timeBoard.show();
      }
      
      public function closeTimeBoard() : void
      {
         if(m_timeBoard)
         {
            m_timeBoard.hide();
         }
      }
      
      public function testAvatar() : void
      {
         m_newTowerPanel.testAvatar();
      }
      
      public function openDoorPanel(param1:int = -1) : void
      {
         var _loc3_:* = null;
         var _loc2_:* = null;
         if(param1 == -1)
         {
            param1 = m_funcData.lastFloor + 1;
         }
         m_openDoorPanel.nextFloor = param1;
         m_openDoorPanel.show();
      }
      
      public function beforeEnterPass() : void
      {
         var _loc4_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc1_:int = m_funcData.lastFloor + 1;
         var _loc3_:int = Math.ceil(_loc1_ / 10);
         if(_loc3_ > m_funcData.bigFloor)
         {
            if(m_funcData.keyNum <= 0)
            {
               _loc4_ = "钥匙数目不足，无法进入下一重楼";
               _loc2_ = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
               _loc2_.yesLabel = "确认";
               PromptWindowControl.getInstance().prompt(_loc2_);
            }
            else
            {
               openDoorPanel();
            }
            return;
         }
         requestEnterPass();
      }
      
      public function beforeEnterNextScene(param1:int) : void
      {
         var _loc4_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc2_:int = param1 - 60100;
         if(_loc2_ / 10 <= 7 && _loc2_ % 10 == 1)
         {
            if(m_funcData.keyNum <= 0)
            {
               _loc4_ = "钥匙数目不足，无法进入下一重楼";
               _loc3_ = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
               _loc3_.yesLabel = "确认";
               _loc3_.closeCallBack = exitPass;
               _loc3_.yesCallBack = exitPass;
               PromptWindowControl.getInstance().prompt(_loc3_);
            }
            else
            {
               openDoorPanel(_loc2_);
            }
            return;
         }
         requestNextScene();
      }
      
      public function checkIsInScene() : Boolean
      {
         var _loc1_:int = m_funcData.lastFloor + 1;
         if(staticCFG.currentFightArea == 0)
         {
            return false;
         }
         return true;
      }
      
      public function checkIsInWolongMap() : Boolean
      {
         var _loc1_:int = MapControl.getInstance().mapData.id;
         if(_loc1_ > 60100 && _loc1_ <= 60100 + 70)
         {
            return true;
         }
         return false;
      }
      
      public function exitPass() : void
      {
         if(checkIsInScene())
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("GUIDE_EXIT_PASS"));
            Global.g_NetEvents.dispatchEvent(new GameEvent("gameLeaveInstance"));
            net.protocol.map.Send.leaveInstance();
            if(m_needRewardView)
            {
               openRewardView();
               m_needRewardView = false;
            }
            return;
         }
      }
      
      public function requestClueReward() : void
      {
         NewTowerSend.requestClueReward();
      }
      
      private function requestNextScene() : void
      {
         net.protocol.map.Send.requestNextScene();
      }
      
      public function testClue() : void
      {
         NewTowerControl.getInstance().funcData.clueNum = 6;
         m_newTowerPanel.readyToUpdateWhenMainData();
      }
      
      public function afterOpenDoorSuccess() : void
      {
         if(MapControl.getInstance().mapData.id - 60100 == 70)
         {
            NewTowerControl.getInstance().exitPass();
            NewTowerControl.getInstance().openRewardView();
            return;
         }
         if(m_funcData.lastFloor == 0 && m_funcData.curMaxFloor == 70)
         {
            return;
         }
         if(checkIsInScene())
         {
            requestNextScene();
         }
         else
         {
            requestEnterPass();
         }
      }
      
      public function afterOpenDoorFail() : void
      {
         exitPass();
      }
      
      public function openMovieWhenFirst() : void
      {
         m_newTowerMovie.show();
      }
      
      public function openClearPanel() : void
      {
         if(m_newTowerClearPanel == null)
         {
            m_newTowerClearPanel = new NewTowerClearGp();
         }
         m_newTowerClearPanel.show();
      }
      
      public function openTowerProgressPanel(param1:Array) : void
      {
         if(m_newTowerProgressPanel == null)
         {
            m_newTowerProgressPanel = new NewTowerClearProgress();
         }
         m_newTowerProgressPanel.selectArr = param1;
         m_newTowerProgressPanel.show();
      }
      
      public function openClearRewardPanel() : void
      {
         var _loc3_:* = null;
         var _loc1_:int = 0;
         var _loc4_:String = "扫荡成功，获得以下奖励";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
         _loc2_.yesLabel = "确认";
         _loc1_ = 0;
         while(_loc1_ < _loc3_.length)
         {
            _loc2_.pustProp(_loc3_[_loc1_]);
            _loc1_++;
         }
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
   }
}

