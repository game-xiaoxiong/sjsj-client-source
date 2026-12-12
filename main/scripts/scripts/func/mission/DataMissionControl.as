package func.mission
{
   import cfg.Global;
   
   public class DataMissionControl
   {
      
      private static var g_instance:DataMissionControl;
      
      private var m_dataArray:Array;
      
      private var m_lineArray:Array;
      
      public function DataMissionControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("DataMissionControl是单例");
         }
         initData();
      }
      
      public static function getInstance() : DataMissionControl
      {
         if(g_instance == null)
         {
            g_instance = new DataMissionControl();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         var _loc3_:Object = null;
         var _loc4_:MissionData = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propMission");
         this.m_dataArray = [];
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = new MissionData(_loc3_);
               this.m_dataArray[_loc4_.taskId] = _loc4_;
            }
         }
         for each(var _loc1_:int in MissionData.SPECIAL_DATA_ARR)
         {
            _loc4_ = new MissionData(null,_loc1_);
            this.m_dataArray[_loc4_.taskId] = _loc4_;
         }
      }
      
      public function getMissionData(param1:int) : MissionData
      {
         return this.m_dataArray[param1];
      }
      
      public function get taskArr() : Array
      {
         return this.m_dataArray;
      }
      
      public function getMissionLine(param1:int) : MissionLine
      {
         if(!m_lineArray)
         {
            initMissionLine();
         }
         return m_lineArray[param1];
      }
      
      private function initMissionLine() : void
      {
         var _loc3_:MissionLine = null;
         m_lineArray = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propMissionLine");
         for each(var _loc2_:Object in _loc1_)
         {
            if(!(_loc2_ is String))
            {
               _loc3_ = new MissionLine(_loc2_);
               m_lineArray[_loc3_.lineId] = _loc3_;
            }
         }
      }
      
      public function getTaskIsComp(param1:int) : Boolean
      {
         var _loc2_:MissionData = this.m_dataArray[param1];
         if(_loc2_ == null)
         {
            return false;
         }
         if(_loc2_.state == 2 || _loc2_.state == 0)
         {
            return true;
         }
         return false;
      }
      
      public function receiveCompletedLine(param1:Array) : void
      {
         for each(var _loc2_:int in param1)
         {
            this.finishOneLine(_loc2_);
         }
      }
      
      public function receiveLineComplete(param1:int) : void
      {
         this.finishOneLine(param1);
      }
      
      private function finishOneLine(param1:int) : void
      {
         var _loc2_:MissionLine = this.getMissionLine(param1);
         if(_loc2_)
         {
            _loc2_.isFinished = true;
         }
      }
      
      public function getTaskLineIsComp(param1:int) : Boolean
      {
         var _loc2_:MissionLine = this.getMissionLine(param1);
         if(_loc2_.isFinished)
         {
            return true;
         }
         return false;
      }
   }
}

