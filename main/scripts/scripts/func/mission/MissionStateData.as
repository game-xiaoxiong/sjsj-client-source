package func.mission
{
   import data.newTask.NewSubTaskData;
   import ui.prompt.PromptControl;
   
   public class MissionStateData
   {
      
      private var m_missionVec:Vector.<MissionData>;
      
      private var m_showMissionVec:Vector.<MissionData>;
      
      private var m_isInfoPanelOpen:Boolean;
      
      private var m_missionInfoId:int;
      
      private var m_missionListVisible:Boolean = true;
      
      private var m_isShowNationTask:Boolean = false;
      
      private var m_nationTaskInfo:String;
      
      private var m_nationTaskReward:String;
      
      private var m_preTaskArr:Array;
      
      private var m_unshowMissionArr:Array = [];
      
      public function MissionStateData()
      {
         super();
         this.m_missionVec = new Vector.<MissionData>(0,false);
         m_showMissionVec = new Vector.<MissionData>(0,false);
      }
      
      public function openInfoPanel(param1:int) : void
      {
         this.m_isInfoPanelOpen = true;
         this.m_missionInfoId = param1;
      }
      
      public function openNationInfoPanel(param1:String, param2:String) : void
      {
         this.m_isInfoPanelOpen = true;
         this.m_isShowNationTask = true;
         this.m_nationTaskInfo = param1;
         this.m_nationTaskReward = param2;
      }
      
      public function get nationTaskInfo() : String
      {
         return this.m_nationTaskInfo;
      }
      
      public function get nationTaskReward() : String
      {
         return this.m_nationTaskReward;
      }
      
      public function closeInfoPanel() : void
      {
         this.m_isInfoPanelOpen = false;
         this.m_isShowNationTask = false;
      }
      
      public function get isShowNationTask() : Boolean
      {
         return this.m_isShowNationTask;
      }
      
      public function get isInfoPanelOpen() : Boolean
      {
         return this.m_isInfoPanelOpen;
      }
      
      public function get taskInfoId() : int
      {
         return this.m_missionInfoId;
      }
      
      public function get isCurrentShowTaskComplete() : Boolean
      {
         var _loc1_:MissionData = DataMissionControl.getInstance().getMissionData(this.m_missionInfoId);
         if(!_loc1_)
         {
            return false;
         }
         return _loc1_.state == 2;
      }
      
      public function removeTask(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_missionVec.length)
         {
            if(this.m_missionVec[_loc2_].taskId == param1)
            {
               this.m_missionVec[_loc2_].preY = 0;
               this.m_missionVec[_loc2_].state = 0;
               this.m_missionVec.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         this.recheckShowMission();
         PromptControl.getInstance().debugText("删除不存在的任务" + param1,1);
      }
      
      public function addTask(param1:int) : void
      {
         var _loc2_:MissionData = null;
         if(this.m_showMissionVec.length < 4)
         {
            _loc2_ = DataMissionControl.getInstance().getMissionData(param1);
            _loc2_.state = 1;
            if(_loc2_)
            {
               this.m_missionVec.push(_loc2_);
            }
            else
            {
               PromptControl.getInstance().debugText("要插入不存在的任务" + param1,1);
            }
         }
         else
         {
            PromptControl.getInstance().debugText("任务已满4个仍要插入任务" + param1,1);
         }
         this.recheckShowMission();
      }
      
      private function resetOther(param1:Array, param2:Array) : void
      {
         var _loc3_:Array = [];
         _loc3_ = _loc3_.concat(param1,param2,MissionData.SPECIAL_DATA_ARR);
         var _loc6_:Array = [];
         for each(var _loc5_:int in _loc3_)
         {
            _loc6_[_loc5_] = true;
         }
         for each(var _loc4_:MissionData in m_missionVec)
         {
            if(!_loc6_[_loc4_.taskId])
            {
               _loc4_.state = 0;
            }
         }
      }
      
      public function getFirstMissionId() : int
      {
         if(m_missionVec && m_missionVec.length > 0)
         {
            return m_missionVec[0].taskId;
         }
         return 0;
      }
      
      public function getMissionArr(param1:Array, param2:Array) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:MissionData = null;
         var _loc5_:MissionData = null;
         this.recordPreTaskArr();
         this.resetOther(param1,param2);
         m_missionVec.length = 0;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc7_ = DataMissionControl.getInstance().getMissionData(param1[_loc4_]);
            if(_loc7_)
            {
               m_missionVec.push(_loc7_);
            }
            else
            {
               PromptControl.getInstance().debugText("要添加不存在的任务" + param1[_loc4_],1);
            }
            _loc4_++;
         }
         if(param2.length > 0)
         {
            _loc7_ = DataMissionControl.getInstance().getMissionData(param2[param2.length - 1]);
            if(_loc7_)
            {
               m_missionVec.unshift(_loc7_);
            }
            else
            {
               PromptControl.getInstance().debugText("要添加不存在的任务" + param2[_loc4_],1);
            }
         }
         for each(var _loc6_:int in MissionData.SPECIAL_DATA_ARR)
         {
            _loc5_ = DataMissionControl.getInstance().getMissionData(_loc6_);
            if(_loc5_.state != 0)
            {
               m_missionVec.push(_loc5_);
            }
         }
         this.recheckShowMission();
      }
      
      public function setNationTaskState(param1:int, param2:int, param3:int, param4:int = 0) : void
      {
         var _loc5_:MissionData = DataMissionControl.getInstance().getMissionData(-1);
         _loc5_.state = param1;
         _loc5_.setHonorNation(param4);
         _loc5_.setHonorCount(param2,param3);
         this.refreshMission(-1);
      }
      
      public function setHellTaskState(param1:int, param2:int) : void
      {
         var _loc3_:MissionData = DataMissionControl.getInstance().getMissionData(-4);
         _loc3_.state = param1;
         _loc3_.setHell(param2);
         _loc3_.setHellCount();
         this.refreshMission(-4);
      }
      
      public function updateGuanfengTask() : void
      {
         this.setGuanfengTaskState();
         this.refreshMission(-2);
         this.refreshMission(-3);
      }
      
      private function setGuanfengTaskState() : void
      {
      }
      
      private function refreshMission(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MissionData = DataMissionControl.getInstance().getMissionData(param1);
         if(_loc2_.state != 0)
         {
            if(m_missionVec.length < 4)
            {
               _loc3_ = 0;
               while(_loc3_ < this.m_missionVec.length)
               {
                  if(this.m_missionVec[_loc3_].taskId == param1)
                  {
                     return;
                  }
                  _loc3_++;
               }
               this.m_missionVec.push(_loc2_);
            }
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < this.m_missionVec.length)
            {
               if(this.m_missionVec[_loc3_].taskId == param1)
               {
                  this.m_missionVec[_loc3_].preY = 0;
                  this.m_missionVec.splice(_loc3_,1);
                  break;
               }
               _loc3_++;
            }
         }
         this.recheckShowMission();
      }
      
      public function setNationTaskNation(param1:int) : void
      {
         var _loc2_:MissionData = DataMissionControl.getInstance().getMissionData(-1);
         _loc2_.setHonorNation(param1);
      }
      
      public function taskPreIndex(param1:int) : int
      {
         if(!this.m_preTaskArr)
         {
            return 4;
         }
         if(this.m_preTaskArr[param1])
         {
            return this.m_preTaskArr[param1];
         }
         return 4;
      }
      
      public function setSubTaskProcess(param1:int, param2:int) : void
      {
         var _loc3_:MissionData = null;
         var _loc4_:NewSubTaskData = null;
         for each(_loc3_ in this.m_missionVec)
         {
            if(_loc3_.subTaskVec)
            {
               for each(_loc4_ in _loc3_.subTaskVec)
               {
                  if(_loc4_ && _loc4_.id == param1)
                  {
                     _loc4_.progress = param2;
                  }
               }
            }
         }
      }
      
      private function recordPreTaskArr() : void
      {
         var _loc1_:int = 0;
         this.m_preTaskArr = [];
         _loc1_ = 0;
         while(_loc1_ < this.m_showMissionVec.length)
         {
            if(this.m_showMissionVec[_loc1_])
            {
               this.m_preTaskArr[this.m_showMissionVec[_loc1_].taskId] = _loc1_;
            }
            _loc1_++;
         }
      }
      
      public function getMissionDataByIndex(param1:int) : MissionData
      {
         if(param1 >= this.m_showMissionVec.length)
         {
            return null;
         }
         return this.m_showMissionVec[param1];
      }
      
      public function getTaskCount() : int
      {
         return this.m_showMissionVec.length;
      }
      
      public function getUnfinishTaskCount() : int
      {
         var _loc2_:MissionData = null;
         var _loc1_:int = 0;
         for each(_loc2_ in this.m_showMissionVec)
         {
            if(_loc2_.taskId > 0 && _loc2_.state != 2)
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      public function get taskListVisible() : Boolean
      {
         return this.m_missionListVisible;
      }
      
      public function set taskListVisible(param1:Boolean) : void
      {
         this.m_missionListVisible = param1;
      }
      
      public function checkOpenPanelMission(param1:int) : Boolean
      {
         var _loc2_:MissionData = null;
         for each(_loc2_ in m_missionVec)
         {
            if(_loc2_.state != 2 && _loc2_.subTaskVec && _loc2_.subTaskVec[0].type == 13 && _loc2_.subTaskVec[0].content == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      private function recheckShowMission() : void
      {
         var _loc2_:int = 0;
         if(m_showMissionVec.length > 0)
         {
            _loc2_ = m_showMissionVec[0].taskId;
         }
         this.m_showMissionVec.length = 0;
         for each(var _loc1_:MissionData in this.m_missionVec)
         {
            if(this.checkIsShow(_loc1_) && m_showMissionVec.length < 3)
            {
               m_showMissionVec.push(_loc1_);
            }
         }
      }
      
      private function checkIsShow(param1:MissionData) : Boolean
      {
         if(param1.taskId >= 516 && param1.taskId <= 519)
         {
            return false;
         }
         if(m_unshowMissionArr[param1.taskId])
         {
            return false;
         }
         return true;
      }
      
      public function addUnshowMission(param1:Array) : void
      {
         for each(var _loc2_:int in param1)
         {
            m_unshowMissionArr[_loc2_] = true;
         }
         this.recheckShowMission();
      }
   }
}

