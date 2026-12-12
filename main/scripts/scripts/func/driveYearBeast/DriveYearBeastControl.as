package func.driveYearBeast
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.skill.HitTestCampManage;
   import data.GameData;
   import data.PlayerData;
   import event.GameEvent;
   import flash.geom.Point;
   import func.lingJu.LingJuControl;
   import func.summerSea.SummerSeaControl;
   import newFunc.dailyQuestioning.DailyQuestioningSend;
   import newFunc.scorpion.scorpionControl;
   import utils.DateManage;
   
   public class DriveYearBeastControl implements ITween
   {
      
      private static var m_instance:DriveYearBeastControl;
      
      public static var isBuy:Boolean = false;
      
      public static var BON_FIRE_AREA_WIDTH:int = 400;
      
      public static var BON_FIRE_AREA_HEIGHT:int = 250;
      
      public static var m_refreshNum:int;
      
      public static var m_arr1:Array;
      
      public static var m_arr2:Array;
      
      public static var BON_FIRE_POINT:Point = new Point(3120,430);
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      private var m_panel:DriveYearBeastPanel;
      
      private var m_task:DriveYearBeastTaskPanel;
      
      private var m_commit:CommitPanel;
      
      private var m_driveCommitPanel:DriveYearBeastCommitPanel;
      
      private var m_FixGunCount:int;
      
      public var m_taskArr:Array = [];
      
      private var m_exchangeArr:Array;
      
      private var m_resArr:Array;
      
      public var m_materialList:Array = [];
      
      public var m_isPlay:int;
      
      public var m_progress1:int;
      
      public var m_progress2:int;
      
      public var m_isGetZhongYi:int;
      
      public var m_time:int;
      
      public var m_isGetSoul1:int;
      
      public var m_isGetSoul2:int;
      
      public var m_pro:int;
      
      public var m_proArr1:Array;
      
      public var m_proArr2:Array;
      
      public var m_day:int;
      
      public var m_finishTime:int;
      
      public var m_isFinishExplore:int;
      
      public var m_isGetReward:int;
      
      public var m_isFire:int;
      
      private var m_deltaTime:int = 0;
      
      private var taskCfgList:Object;
      
      private var g_exchangeArr:Array;
      
      private var exporeSoulList:Object;
      
      public function DriveYearBeastControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
         initTaskCFG();
         initConfig();
         initSoulCFG();
         Global.g_LocalEvents.addEventListener("ADD_TASK",onAddTask);
         Global.g_LocalEvents.addEventListener("ADD_EXCHANGE",onAddExchange);
         Global.g_LocalEvents.addEventListener("ADD_EXCHANGENUM",onAddExchangeNum);
         Global.g_LocalEvents.addEventListener("CLOSE_PANEL",onClose);
      }
      
      public static function getInstance() : DriveYearBeastControl
      {
         if(!m_instance)
         {
            m_instance = new DriveYearBeastControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new DriveYearBeastPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         DriveYearBeastSend.requestAllData();
         DailyQuestioningSend.requestBeastBagData();
      }
      
      public function upCurrent(param1:int) : void
      {
         if(m_panel)
         {
            m_panel.upCurrent(param1);
         }
      }
      
      public function openPanelFromChuo(param1:int) : void
      {
         if(!m_panel)
         {
            m_panel = new DriveYearBeastPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         m_panel.upCurrent(param1);
         DriveYearBeastSend.requestAllData();
      }
      
      public function update() : void
      {
         SummerSeaControl.getInstance().update();
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function showTask() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.showTask();
         }
      }
      
      public function onAddTask(param1:GameEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         DriveYearBeastSend.requestTaskReward(_loc2_);
      }
      
      public function openTask() : void
      {
         if(!m_task)
         {
            m_task = new DriveYearBeastTaskPanel();
         }
         if(!m_task.isPopUp)
         {
            m_task.show();
         }
         DriveYearBeastSend.requestAllData();
         m_task.update();
      }
      
      public function updateTask() : void
      {
         if(m_task)
         {
            m_task.update();
         }
      }
      
      public function closeTask() : void
      {
         if(m_task && m_task.isPopUp)
         {
            m_task.hide();
         }
      }
      
      public function openCommit() : void
      {
         if(!m_commit)
         {
            m_commit = new CommitPanel();
         }
         if(!m_commit.isPopUp)
         {
            m_commit.show();
         }
         m_commit.refresh();
      }
      
      public function updateScrapMaterial() : void
      {
         if(m_commit)
         {
            m_commit.refresh();
         }
      }
      
      public function openDriveMaterialPanel() : void
      {
         if(!m_driveCommitPanel)
         {
            m_driveCommitPanel = new DriveYearBeastCommitPanel();
         }
         if(!m_driveCommitPanel.isPopUp)
         {
            m_driveCommitPanel.show();
         }
         m_driveCommitPanel.refresh();
      }
      
      public function updateDriveMaterial() : void
      {
         if(m_driveCommitPanel)
         {
            m_driveCommitPanel.refresh();
         }
      }
      
      private function onAddExchangeNum(param1:GameEvent) : void
      {
         m_FixGunCount = param1.Parameter;
      }
      
      public function onAddExchange(param1:GameEvent) : void
      {
         var _loc3_:int = int(param1.Parameter);
         var _loc2_:int = m_FixGunCount;
         DriveYearBeastSend.requestExchangeReward(_loc3_,_loc2_);
      }
      
      public function onClose(param1:GameEvent) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
            this.closeTask();
         }
         LingJuControl.getInstance().close();
         scorpionControl.getInstance().closePanel();
      }
      
      public function receiveAllData(param1:int, param2:Array, param3:Array, param4:Array, param5:Array, param6:Array, param7:int, param8:int, param9:int) : void
      {
         m_refreshNum = param1;
         m_arr1 = param2;
         m_arr2 = param3;
         m_taskArr = param4;
         m_exchangeArr = param5;
         m_resArr = param6;
         m_progress1 = param7;
         m_progress2 = param8;
         m_isGetZhongYi = param9;
         update();
      }
      
      public function receiveAllMoonData(param1:int, param2:*, param3:*, param4:*) : void
      {
         m_day = param1;
         m_finishTime = param2;
         m_isFinishExplore = param3;
         m_isGetReward = param4;
      }
      
      public function getReadyToFire(param1:int) : void
      {
         m_panel.readyFireState(param1);
      }
      
      public function openStory() : void
      {
         m_panel.openProgressStory();
      }
      
      private function checkPlayerInBonFireArea(param1:PlayerData) : Boolean
      {
         var _loc2_:int = Math.abs(param1.x - BON_FIRE_POINT.x);
         var _loc3_:int = Math.abs(param1.y - BON_FIRE_POINT.y);
         return _loc2_ <= BON_FIRE_AREA_WIDTH && _loc3_ <= BON_FIRE_AREA_HEIGHT;
      }
      
      public function updateButton() : void
      {
         m_panel.updateRewardButton();
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         m_deltaTime += param1;
         frameCount = frameCount + 1;
         if(!HitTestCampManage.getCompanionMap(1))
         {
            return;
         }
         frameTime += 33;
         if(frameTime >= 1000 || !needWait)
         {
            frameTime = 0;
            if(m_deltaTime >= 1000)
            {
               m_deltaTime = 0;
               _loc2_ = DateManage.getInstance().getTime().time / 1000;
               if(this.m_panel && this.m_panel.isPopUp && m_time >= _loc2_)
               {
                  DriveYearBeastSend.requestAllData();
               }
            }
         }
      }
      
      public function getExchangeTimes(param1:int) : int
      {
         if(m_exchangeArr)
         {
            return m_exchangeArr[param1];
         }
         return 0;
      }
      
      public function getResNum(param1:int) : int
      {
         if(!m_resArr)
         {
            return 0;
         }
         if(m_resArr[param1])
         {
            return m_resArr[param1];
         }
         return GameData.g_goodsList.getCountByItemId(param1);
      }
      
      public function sortTask() : void
      {
         this.m_taskArr.sort(compareTask);
      }
      
      public function checkAllTaskComplete() : Boolean
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         if(this.m_taskArr && this.m_taskArr.length > 0)
         {
            _loc1_ = [];
            _loc2_ = 0;
            while(_loc2_ < this.m_taskArr.length)
            {
               _loc1_ = this.m_taskArr[_loc2_];
               if(_loc1_ && _loc1_.length > 2)
               {
                  if(_loc1_[2] != 1)
                  {
                     return false;
                  }
               }
               _loc2_++;
            }
         }
         return true;
      }
      
      private function compareTask(param1:Array, param2:Array) : int
      {
         var _loc6_:Object = null;
         var _loc3_:Object = null;
         var _loc5_:int = checkStarTaskStatus(param1);
         var _loc4_:int = checkStarTaskStatus(param2);
         if(_loc5_ == _loc4_)
         {
            _loc6_ = getTaskCFG(param1[0]);
            _loc3_ = getTaskCFG(param2[0]);
            return int(_loc3_["Quality"]) - int(_loc6_["Quality"]);
         }
         return _loc4_ - _loc5_;
      }
      
      public function checkStarTaskStatus(param1:Array) : int
      {
         var _loc2_:Object = null;
         var _loc5_:int = 1;
         _loc2_ = getTaskCFG(param1[0]);
         var _loc3_:int = int(_loc2_["Progress"]);
         var _loc4_:int = int(_loc2_["IsMust"]);
         if(param1[2] == 1)
         {
            _loc5_ = 0;
         }
         else if(param1[1] >= _loc3_)
         {
            _loc5_ = 2;
         }
         if(_loc4_ == 1)
         {
            _loc5_ = 3;
         }
         return _loc5_;
      }
      
      private function initTaskCFG() : void
      {
         taskCfgList = Global.g_ResourcesManager.getResXMLObject("propDriveYearBeastTask");
      }
      
      public function getTaskCFG(param1:int) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         for each(_loc2_ in taskCfgList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["SN"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propDriveYearBeastExchange");
         g_exchangeArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_exchangeArr.push(_loc2_);
            }
         }
      }
      
      public function getExchangeDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_exchangeArr)
         {
            initConfig();
         }
         for each(var _loc2_:Object in g_exchangeArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["ExchangeId"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getExchangeData(param1:int) : Object
      {
         if(!g_exchangeArr)
         {
            initConfig();
         }
         return g_exchangeArr[param1];
      }
      
      public function getExchangeDataLength() : int
      {
         if(!g_exchangeArr)
         {
            initConfig();
         }
         return g_exchangeArr.length;
      }
      
      private function initSoulCFG() : void
      {
         exporeSoulList = Global.g_ResourcesManager.getResXMLObject("propExploreSoul");
      }
      
      public function getSoulCFG(param1:int) : Object
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         if(!exporeSoulList)
         {
            initSoulCFG();
         }
         for each(_loc3_ in exporeSoulList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc2_ = int(_loc3_["Day"]);
               if(param1 == _loc2_)
               {
                  return _loc3_["SoulList"];
               }
            }
         }
         return null;
      }
   }
}

