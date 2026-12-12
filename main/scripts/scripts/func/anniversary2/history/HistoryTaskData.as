package func.anniversary2.history
{
   import cfg.Global;
   import func.anniversary2.Anniversary2Controller;
   import func.expedTreeman.task.ExpedTreeTaskData;
   import func.mission.MissionModule;
   import net.protocol.anniversary2.Anniversary2Send;
   
   public class HistoryTaskData
   {
      
      public const ALL_TASK_REWARD:Array = [[30382,1],[301618,1]];
      
      public const TASK_NUM:int = 11;
      
      private var m_taskList:Array;
      
      private var m_showStatusArr:Array = [-1,-1,-1,-1,-1,-1,-1,-1];
      
      private var m_currentCond:int;
      
      private var m_taskCompNum:int;
      
      private var m_allTaskRewardTate:int;
      
      public function HistoryTaskData()
      {
         super();
         initTaskConfig();
      }
      
      private function initTaskConfig() : void
      {
         var _loc3_:ExpedTreeTaskData = null;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propAnniversaryMission");
         if(!_loc1_)
         {
            throw Error("AnniversaryTask 配置不存在");
         }
         m_taskList = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(!(_loc2_ is String))
            {
               _loc3_ = new ExpedTreeTaskData(_loc2_);
               m_taskList[_loc3_.index] = _loc3_;
            }
         }
      }
      
      public function getTaskDataByIndex(param1:int) : ExpedTreeTaskData
      {
         if(!m_taskList)
         {
            initTaskConfig();
         }
         return m_taskList[param1];
      }
      
      public function calculateStatus(param1:Boolean = true) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ExpedTreeTaskData = null;
         m_taskCompNum = 0;
         m_currentCond = 0;
         _loc3_ = 1;
         while(_loc3_ <= 11)
         {
            _loc2_ = this.getTaskDataByIndex(_loc3_);
            if(!_loc2_.shouldShow)
            {
               m_showStatusArr[_loc3_] = -1;
            }
            else if(_loc2_.subTask.state == 1)
            {
               m_taskCompNum = m_taskCompNum + 1;
               m_currentCond = _loc3_;
               m_showStatusArr[_loc3_] = _loc2_.rewardStatus + 1;
            }
            else
            {
               m_showStatusArr[_loc3_] = 0;
            }
            _loc3_++;
         }
         _loc3_ = m_currentCond + 2;
         while(_loc3_ <= 11)
         {
            m_showStatusArr[_loc3_] = -1;
            _loc3_++;
         }
         if(param1)
         {
            Anniversary2Controller.instance.updateTask();
         }
         isShowTaskCom();
      }
      
      private function isShowTaskCom() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ExpedTreeTaskData = null;
         _loc2_ = 1;
         while(_loc2_ <= 11)
         {
            _loc1_ = this.getTaskDataByIndex(_loc2_);
            if(_loc1_.subTask.state == 1 && _loc1_.rewardStatus == 0)
            {
               MissionModule.getInstance().showTaskInfo(_loc1_.subTask.id);
               return;
            }
            _loc2_++;
         }
      }
      
      public function get allTaskRewardTate() : int
      {
         return m_allTaskRewardTate;
      }
      
      public function set allTaskRewardTate(param1:int) : void
      {
         m_allTaskRewardTate = param1;
      }
      
      public function get showStatusArr() : Array
      {
         return m_showStatusArr;
      }
      
      public function get currentCond() : int
      {
         return m_currentCond;
      }
      
      public function isSendGetTaskReward(param1:int) : Boolean
      {
         for each(var _loc2_:ExpedTreeTaskData in m_taskList)
         {
            if(_loc2_)
            {
               if(_loc2_.subTask && _loc2_.subTask.id == param1)
               {
                  Anniversary2Send.requestTaskReward(_loc2_.index);
                  return true;
               }
            }
         }
         return false;
      }
   }
}

