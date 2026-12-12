package func.pumpkinCity.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class GhostLevelConfigData
   {
      
      private static var instance:GhostLevelConfigData;
      
      private const XML_NAME:String = "propGhostLevel";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_dicCount:int;
      
      public function GhostLevelConfigData()
      {
         var _loc2_:Object = null;
         var _loc3_:GhostLevelConfigDataItem = null;
         super();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propGhostLevel");
         if(!_loc1_)
         {
            throw Error("南瓜成头衔不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new GhostLevelConfigDataItem(_loc2_);
               m_dic[_loc3_.id] = _loc3_;
               m_dicCount = m_dicCount + 1;
            }
         }
      }
      
      public static function getInstance() : GhostLevelConfigData
      {
         if(instance == null)
         {
            instance = new GhostLevelConfigData();
            return instance;
         }
         return instance;
      }
      
      public function get dicCount() : int
      {
         return m_dicCount;
      }
      
      public function getGhostLevelInfo(param1:int) : GhostLevelConfigDataItem
      {
         return m_dic[param1];
      }
      
      public function getGhostTitle(param1:int) : String
      {
         for each(var _loc2_:GhostLevelConfigDataItem in m_dic)
         {
            if(param1 >= _loc2_.exploitStart && param1 < _loc2_.exploitEnd)
            {
               return _loc2_.titleName;
            }
         }
         return "";
      }
   }
}

