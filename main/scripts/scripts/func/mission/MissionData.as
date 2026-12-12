package func.mission
{
   import data.newTask.NewSubTaskData;
   import data.newTask.NewTaskOneReward;
   import func.nation.UnitedNationsCFG;
   import ui.prompt.PromptControl;
   
   public class MissionData
   {
      
      public static const SPECIAL_MISSION_NATION:int = -1;
      
      public static const SPECIAL_MISSION_GUANFENG_1:int = -2;
      
      public static const SPECIAL_MISSION_GUANFENG_2:int = -3;
      
      public static const SPECIAL_MISSION_HELL:int = -4;
      
      public static const STATE_NULL:int = 0;
      
      public static const STATE_SHOW:int = 1;
      
      public static const STATE_COMPLETE:int = 2;
      
      public static const STATE_HAS_GET_REWARD:int = 3;
      
      public static const SPECIAL_DATA_ARR:Array = [-1,-2,-3];
      
      private var m_taskId:int;
      
      private var m_rewardArray:Array;
      
      private var m_subTaskVec:Vector.<NewSubTaskData>;
      
      private var m_newSystem:int;
      
      private var m_newSystemDiscribe:String;
      
      private var m_taskName:String;
      
      private var m_describe:String;
      
      private var m_taskTime:int;
      
      private var m_headPic:String;
      
      private var m_tips:String;
      
      private var m_state:int;
      
      private var m_preState:int;
      
      private var m_showNewCount:int;
      
      private var m_showCompleteCount:int;
      
      private var m_preY:Number = 0;
      
      private var m_valid:int;
      
      private var m_lineId:int;
      
      private var m_notGetReward:Boolean;
      
      public function MissionData(param1:Object = null, param2:int = 0)
      {
         var _loc9_:String = null;
         var _loc7_:String = null;
         var _loc8_:Array = null;
         super();
         if(!param1)
         {
            switch(param2 + "")
            {
               case "-1":
                  this.m_taskId = param2;
                  m_headPic = "icon_10050";
                  m_taskName = "国家任务";
                  break;
               case "-2":
                  this.m_taskId = param2;
                  m_headPic = "icon_10019";
                  m_taskName = "关凤魔化";
                  break;
               case "-3":
                  this.m_taskId = param2;
                  m_headPic = "icon_10029";
                  m_taskName = "关凤魔化";
                  break;
               case "-4":
                  this.m_taskId = param2;
                  m_headPic = "icon_10029";
                  m_taskName = "阵营任务";
            }
            return;
         }
         this.m_taskId = param1.MissionId;
         var _loc5_:String = param1.Condition;
         var _loc6_:Array = _loc5_.split(",");
         this.m_subTaskVec = new Vector.<NewSubTaskData>(0,false);
         for each(_loc9_ in _loc6_)
         {
            this.m_subTaskVec.push(DataSubMissionControl.getInstance().getSubTask(int(_loc9_)));
         }
         this.m_taskName = param1.Name;
         this.m_describe = param1.Desc;
         this.m_newSystem = param1.OpenFunction;
         this.m_newSystemDiscribe = param1.ActivateDesc;
         m_tips = param1.Tips;
         var _loc3_:String = param1.Reward;
         var _loc4_:Array = _loc3_.split(";");
         m_rewardArray = [];
         for each(_loc7_ in _loc4_)
         {
            _loc8_ = _loc7_.split(",");
            this.m_rewardArray.push(new NewTaskOneReward(_loc8_));
         }
         if(!param1.HeadPic)
         {
            m_headPic = "";
         }
         else
         {
            m_headPic = param1.HeadPic;
         }
         m_valid = param1.Valid;
      }
      
      public function get rewardArray() : Array
      {
         return m_rewardArray;
      }
      
      public function set rewardArray(param1:Array) : void
      {
         m_rewardArray = param1;
      }
      
      public function setHonorCount(param1:int, param2:int) : void
      {
         if(this.m_taskId == -1)
         {
            m_taskName = "国家任务(" + param2 + "/" + (param1 + param2) + ")";
         }
         else
         {
            PromptControl.getInstance().debugText("修改非强国任务的状态");
         }
      }
      
      public function setHellCount() : void
      {
         if(this.m_taskId == -4)
         {
            m_taskName = "阵营任务";
         }
         else
         {
            PromptControl.getInstance().debugText("修改非强国任务的状态");
         }
      }
      
      public function setHell(param1:int) : void
      {
         switch(param1 - 1)
         {
            case 0:
               m_headPic = "icon_fangzhuzhe";
               break;
            case 1:
               m_headPic = "icon_shouhuzhe";
         }
      }
      
      public function setHonorNation(param1:int) : void
      {
         if(this.m_taskId == -1)
         {
            if(param1 >= 1 && param1 <= 4)
            {
               m_headPic = UnitedNationsCFG.SMALL_ICON[param1];
            }
         }
         else
         {
            PromptControl.getInstance().debugText("修改非强国任务的国家");
         }
      }
      
      public function setGuanfengState(param1:int, param2:int) : void
      {
         m_taskName = "关凤魔化(" + int(param1 * 100 / param2) + "%" + ")";
      }
      
      public function get taskId() : int
      {
         return this.m_taskId;
      }
      
      public function getRewardById(param1:int) : NewTaskOneReward
      {
         return this.m_rewardArray[param1];
      }
      
      public function getRewardNum() : int
      {
         return this.m_rewardArray.length;
      }
      
      public function get subTaskVec() : Vector.<NewSubTaskData>
      {
         return this.m_subTaskVec;
      }
      
      public function get newSystem() : int
      {
         return this.m_newSystem;
      }
      
      public function get newSystemDiscribe() : String
      {
         if(this.m_newSystemDiscribe)
         {
            return this.m_newSystemDiscribe;
         }
         return "";
      }
      
      public function get taskName() : String
      {
         if(this.m_taskName)
         {
            return this.m_taskName;
         }
         return "";
      }
      
      public function get describe() : String
      {
         if(this.m_describe)
         {
            return this.m_describe;
         }
         return "";
      }
      
      public function get tips() : String
      {
         if(this.m_tips)
         {
            return this.m_tips;
         }
         return "";
      }
      
      public function get taskTime() : int
      {
         return this.m_taskTime;
      }
      
      public function set state(param1:int) : void
      {
         this.m_preState = m_state;
         this.m_state = param1;
      }
      
      public function get preState() : int
      {
         return this.m_preState;
      }
      
      public function get state() : int
      {
         return this.m_state;
      }
      
      public function set showNewCount(param1:int) : void
      {
         this.m_showNewCount = param1;
      }
      
      public function get showNewCount() : int
      {
         return this.m_showNewCount;
      }
      
      public function set showCompleteCount(param1:int) : void
      {
         this.m_showCompleteCount = param1;
      }
      
      public function get showCompleteCount() : int
      {
         return this.m_showCompleteCount;
      }
      
      public function set preY(param1:Number) : void
      {
         this.m_preY = param1;
      }
      
      public function get preY() : Number
      {
         return this.m_preY;
      }
      
      public function get headPic() : String
      {
         return this.m_headPic;
      }
      
      public function get valid() : int
      {
         return m_valid;
      }
      
      public function set lineId(param1:int) : void
      {
         this.m_lineId = param1;
      }
      
      public function get lineId() : int
      {
         return this.m_lineId;
      }
      
      public function get notGetReward() : Boolean
      {
         return m_notGetReward;
      }
      
      public function set notGetReward(param1:Boolean) : void
      {
         m_notGetReward = param1;
      }
   }
}

