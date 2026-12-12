package data.Adventure
{
   import data.propData.PropBaseData;
   import data.taskData.TaskDataUtil;
   
   public class AdventureGroup
   {
      
      private var m_groupId:int;
      
      private var m_groupName:String;
      
      private var m_openDesc:String;
      
      private var m_tipDesc:String;
      
      public var buttonType:int;
      
      private var m_iTimeLimitType:int;
      
      private var m_list:Array;
      
      private var m_enabled:Boolean;
      
      private var m_allPass:Boolean;
      
      private var m_nonePass:Boolean;
      
      public function AdventureGroup()
      {
         super();
      }
      
      public function readData(param1:XML) : void
      {
         this.m_groupId = param1.@GroupId;
         this.m_groupName = param1.@PassName;
         this.m_openDesc = param1.@OpenConditions;
         this.m_tipDesc = TaskDataUtil.convertTextColor(param1.@TipDescription);
         this.m_iTimeLimitType = int(param1.@TimeLimitType);
      }
      
      public function get groupId() : int
      {
         return this.m_groupId;
      }
      
      public function get groupName() : String
      {
         return this.m_groupName;
      }
      
      public function get openDesc() : String
      {
         return this.m_openDesc;
      }
      
      public function get tipDesc() : String
      {
         return this.m_tipDesc;
      }
      
      public function getList() : Array
      {
         return this.m_list;
      }
      
      public function pushData(param1:AdventureData) : void
      {
         if(this.m_groupId != param1.groupId)
         {
            return;
         }
         if(!this.m_list)
         {
            this.m_list = [];
         }
         this.m_list.push(param1);
         this.m_list.sortOn(["Level","id"],Array.NUMERIC);
      }
      
      public function getDataIndex(param1:AdventureData) : int
      {
         if(Boolean(this.m_list))
         {
            return this.m_list.indexOf(param1);
         }
         return -1;
      }
      
      public function resetState() : void
      {
         var _loc1_:AdventureData = null;
         this.m_enabled = false;
         this.m_allPass = true;
         this.m_nonePass = true;
         for each(_loc1_ in this.m_list)
         {
            if(_loc1_.resetEnabled())
            {
               this.m_enabled = true;
            }
            if(!_loc1_.clearStatus)
            {
               this.m_allPass = false;
            }
            else
            {
               this.m_nonePass = false;
            }
         }
      }
      
      public function get enabled() : Boolean
      {
         return this.m_enabled;
      }
      
      public function get allPass() : Boolean
      {
         return this.m_allPass;
      }
      
      public function get nonePass() : Boolean
      {
         return this.m_nonePass;
      }
      
      public function get progress() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:AdventureData = null;
         for each(_loc3_ in this.m_list)
         {
            _loc2_ += 10;
            if(_loc3_.clearStatus)
            {
               _loc1_ += (_loc3_.evaluate > 6 ? 6 : _loc3_.evaluate) + 4;
            }
         }
         if(_loc2_ > 0)
         {
            return 100 * _loc1_ / _loc2_;
         }
         return 100;
      }
      
      public function getPassReward() : Vector.<PropBaseData>
      {
         var _loc1_:Vector.<PropBaseData> = null;
         var _loc2_:AdventureData = null;
         for each(_loc2_ in this.m_list)
         {
            if(Boolean(_loc2_.rewardVec) && _loc2_.rewardVec.length > 0)
            {
               if(_loc1_ == null)
               {
                  _loc1_ = _loc2_.rewardVec;
               }
               else
               {
                  _loc1_.concat(_loc2_.rewardVec);
               }
            }
         }
         return _loc1_;
      }
      
      public function get iTimeLimitType() : int
      {
         return this.m_iTimeLimitType;
      }
   }
}

