package func.barracks.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class GodCampMissionConfigData
   {
      
      private static var g_instance:GodCampMissionConfigData;
      
      private const XML_NAME:String = "propBarracksTask";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function GodCampMissionConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:GodCampMissionConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propBarracksTask");
         if(!_loc1_)
         {
            throw Error("神军营任务配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new GodCampMissionConfigDataItem(_loc2_);
               m_dic[_loc3_.missionId] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : GodCampMissionConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new GodCampMissionConfigData();
         return g_instance;
      }
      
      public function getItem(param1:int) : GodCampMissionConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as GodCampMissionConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

