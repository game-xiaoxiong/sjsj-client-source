package func.explore.data
{
   import data.GameData;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class ExploreData
   {
      
      private static const NEXT_EXPLORE_INTERVAL:Number = 180000;
      
      public static const CLUE_COUNT:int = 15;
      
      public static const SPECIAL_COUNT:int = 10;
      
      private static var g_instance:ExploreData;
      
      private var m_currentAdviseStr:String = "";
      
      private var m_consumeStr:String = "";
      
      private var m_currentAdviseId:int;
      
      private var m_nextExploreIndex:int;
      
      private var m_leaveTimeStr:String;
      
      private var m_leaveTime:Number;
      
      private var m_taskItemDataVec:Vector.<TaskItemData>;
      
      private var m_clueItemDataVec:Vector.<ClueItemData>;
      
      public var consumeResType:int = 1;
      
      private var m_consumeResNum:int;
      
      private var m_nextExploreTime:Number = -1;
      
      private var m_preClue:int;
      
      private var m_isFirstReceive:Boolean = true;
      
      public function ExploreData()
      {
         var _loc2_:int = 0;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_taskItemDataVec = new Vector.<TaskItemData>();
         var _loc1_:int = ExploreTaskConfigData.getInstance().taskCount;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            m_taskItemDataVec.push(new TaskItemData(_loc2_ + 1));
            _loc2_++;
         }
         m_clueItemDataVec = new Vector.<ClueItemData>();
         _loc2_ = 0;
         while(_loc2_ < 15)
         {
            m_clueItemDataVec.push(new ClueItemData(_loc2_ + 1));
            _loc2_++;
         }
      }
      
      public static function getInstance() : ExploreData
      {
         if(!g_instance)
         {
            g_instance = new ExploreData();
         }
         return g_instance;
      }
      
      public function set consumeResNum(param1:int) : void
      {
         m_consumeResNum = param1;
      }
      
      public function set nextExploreIndex(param1:int) : void
      {
         m_nextExploreIndex = param1;
         consumeResNum = Math.pow(2,this.m_nextExploreIndex);
      }
      
      public function set leaveTime(param1:Number) : void
      {
         m_leaveTime = param1;
      }
      
      public function getClueData(param1:int) : ClueItemData
      {
         return m_clueItemDataVec[param1];
      }
      
      public function clearNextExploreTime() : void
      {
         this.m_nextExploreTime = 0;
      }
      
      public function receiveNewRandomClue() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_clueItemDataVec.length)
         {
            if(m_clueItemDataVec[_loc1_].clueStatus == 0)
            {
               m_clueItemDataVec[_loc1_].clueStatus = 1;
               return;
            }
            _loc1_++;
         }
      }
      
      public function receiveExploreInfo(param1:int, param2:int, param3:int, param4:Array, param5:Vector.<int>) : void
      {
         this.receiveClueInfo(param5);
         this.receiveCurExploreTime(param1);
         this.receiveCurAdvise(param2);
         this.receivePreExploreTime(param3);
         this.receiveTaskInfo(param4);
      }
      
      public function get currentAdviseStr() : String
      {
         return m_currentAdviseStr;
      }
      
      public function get taskItemDataVec() : Vector.<TaskItemData>
      {
         return m_taskItemDataVec;
      }
      
      private function receiveTaskInfo(param1:Array) : void
      {
         var _loc2_:int = 0;
         if(m_taskItemDataVec)
         {
            _loc2_ = 0;
            while(_loc2_ < m_taskItemDataVec.length)
            {
               m_taskItemDataVec[_loc2_].status = param1[_loc2_];
               _loc2_++;
            }
         }
      }
      
      private function receiveClueInfo(param1:Vector.<int>) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(m_clueItemDataVec)
         {
            _loc2_ = 0;
            while(_loc2_ < m_clueItemDataVec.length)
            {
               if(m_isFirstReceive && param1[_loc2_] == 1)
               {
                  param1[_loc2_] = 2;
               }
               if(m_clueItemDataVec[_loc2_].clueStatus == 0 && param1[_loc2_] != 0)
               {
                  m_preClue = _loc2_ + 1;
               }
               else if(m_clueItemDataVec[_loc2_].clueStatus == 1)
               {
                  _loc3_++;
               }
               m_clueItemDataVec[_loc2_].clueStatus = param1[_loc2_];
               _loc2_++;
            }
            m_isFirstReceive = false;
         }
      }
      
      private function receivePreExploreTime(param1:int) : void
      {
         if(GameData.me.IAmGP)
         {
            m_nextExploreTime = 0;
         }
         else
         {
            m_nextExploreTime = param1 * 1000 + 180000;
         }
      }
      
      private function receiveCurExploreTime(param1:int) : void
      {
         nextExploreIndex = param1;
      }
      
      private function receiveCurAdvise(param1:int) : void
      {
         var _loc2_:ExploreAdviseConfigDataItem = null;
         try
         {
            this.m_currentAdviseId = param1;
            _loc2_ = ExploreAdviseConfigData.getInstance().adviseDic[m_currentAdviseId] as ExploreAdviseConfigDataItem;
            m_currentAdviseStr = _loc2_.adviseInfo;
         }
         catch(error:Error)
         {
            PromptControl.getInstance().debugText("建议不存在,换多一次");
         }
      }
      
      public function get consumeStr() : String
      {
         var _loc1_:String = "";
         switch(this.consumeResType - 1)
         {
            case 0:
               _loc1_ += "肉块×";
               break;
            case 1:
               _loc1_ += "石料×";
         }
         return _loc1_ + consumeResNum.toString();
      }
      
      public function get nextExploreIndex() : int
      {
         return m_nextExploreIndex;
      }
      
      public function get leaveTime() : Number
      {
         if(m_nextExploreTime < 0)
         {
            return -1;
         }
         var _loc1_:Number = m_nextExploreTime - DateManage.getInstance().getTime().time;
         if(_loc1_ <= 0)
         {
            m_leaveTime = 0;
         }
         else
         {
            m_leaveTime = _loc1_;
         }
         return m_leaveTime;
      }
      
      public function get consumeResNum() : int
      {
         return m_consumeResNum;
      }
      
      public function get leaveTimeStr() : String
      {
         if(leaveTime < 0)
         {
            return "";
         }
         var _loc1_:String = Math.floor(leaveTime / 1000 / 60).toString();
         var _loc2_:String = Math.floor(leaveTime / 1000 % 60).toString();
         if(_loc1_.length == 1)
         {
            _loc1_ = "0" + _loc1_;
         }
         if(_loc2_.length == 1)
         {
            _loc2_ = "0" + _loc2_;
         }
         return _loc1_ + ":" + _loc2_;
      }
      
      public function get preGetClueId() : int
      {
         return m_preClue;
      }
   }
}

