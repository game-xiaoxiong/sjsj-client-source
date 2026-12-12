package func.explore.data
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.Dictionary;
   import utils.StringUtil;
   
   public class ExploreTaskConfigData
   {
      
      private static var instance:ExploreTaskConfigData;
      
      private const XML_NAME:String = "propExploreTask";
      
      private var m_taskDic:Dictionary;
      
      private var m_taskCount:int;
      
      public function ExploreTaskConfigData()
      {
         var _loc2_:Object = null;
         var _loc8_:ExploreTaskConfigDataItem = null;
         var _loc1_:Vector.<PropBaseData> = undefined;
         var _loc3_:Array = null;
         var _loc7_:Array = null;
         var _loc5_:PropBaseData = null;
         super();
         var _loc4_:Object = Global.g_ResourcesManager.getResXMLObject("propExploreTask");
         if(!_loc4_)
         {
            throw Error("武魂探索任务配置不存在");
         }
         m_taskDic = new Dictionary();
         m_taskCount = 0;
         for each(_loc2_ in _loc4_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc1_ = new Vector.<PropBaseData>();
               _loc3_ = StringUtil.extractStringToArray(_loc2_["RewardList"],";");
               for each(var _loc6_:String in _loc3_)
               {
                  _loc7_ = StringUtil.extractStringToIntArray(_loc6_);
                  _loc5_ = GameData.g_propList.getProp(_loc7_[0]);
                  if(_loc5_)
                  {
                     _loc5_.curHeapNum = _loc7_[1];
                     _loc1_.push(_loc5_);
                  }
               }
               _loc8_ = new ExploreTaskConfigDataItem();
               _loc8_.m_rewardVec = _loc1_;
               _loc8_.m_taskId = int(_loc2_["TaskId"]);
               _loc8_.m_taskInfo = _loc2_["TaskInfo"].toString();
               if(_loc8_.m_taskInfo != "")
               {
                  m_taskDic[_loc8_.m_taskId] = _loc8_;
                  m_taskCount = m_taskCount + 1;
               }
            }
         }
      }
      
      public static function getInstance() : ExploreTaskConfigData
      {
         if(!instance)
         {
            instance = new ExploreTaskConfigData();
         }
         return instance;
      }
      
      public function get taskCount() : int
      {
         return m_taskCount;
      }
      
      public function get taskDic() : Dictionary
      {
         return m_taskDic;
      }
   }
}

