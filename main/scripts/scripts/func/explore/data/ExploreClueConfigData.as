package func.explore.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class ExploreClueConfigData
   {
      
      private static var instance:ExploreClueConfigData;
      
      private const XML_NAME1:String = "propExploreClue1";
      
      private const XML_NAME:String = "propExploreClue";
      
      private var m_cluedic:Dictionary;
      
      private var m_specialDic:Dictionary;
      
      public function ExploreClueConfigData()
      {
         var _loc2_:Object = null;
         var _loc3_:ExploreClueConfigDataItem = null;
         super();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propExploreClue");
         if(!_loc1_)
         {
            throw Error("武魂探索线索配置不存在");
         }
         m_cluedic = new Dictionary();
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = new ExploreClueConfigDataItem();
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_.m_clueId = int(_loc2_["ClueId"]);
               _loc3_.m_clueInfo = _loc2_["ClueInfo"].toString();
               m_cluedic[_loc3_.m_clueId] = _loc3_;
            }
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propExploreClue");
         if(!_loc1_)
         {
            throw Error("武魂探索特产配置不存在");
         }
         m_specialDic = new Dictionary();
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = new ExploreClueConfigDataItem();
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_.m_clueId = int(_loc2_["ClueId"]);
               _loc3_.m_clueInfo = _loc2_["ClueInfo"].toString();
               m_specialDic[_loc3_.m_clueId] = _loc3_;
            }
         }
      }
      
      public static function getInstance() : ExploreClueConfigData
      {
         if(instance == null)
         {
            instance = new ExploreClueConfigData();
            return instance;
         }
         return instance;
      }
      
      public function get specialDic() : Dictionary
      {
         return m_specialDic;
      }
      
      public function get clueDic() : Dictionary
      {
         return m_cluedic;
      }
   }
}

