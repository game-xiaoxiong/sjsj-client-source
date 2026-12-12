package func.explore.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class ExploreAdviseConfigData
   {
      
      private static var instance:ExploreAdviseConfigData;
      
      private var m_adviseDic:Dictionary;
      
      private const XML_NAME:String = "propExploreAdvise";
      
      public function ExploreAdviseConfigData()
      {
         var _loc2_:Object = null;
         var _loc3_:ExploreAdviseConfigDataItem = null;
         super();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propExploreAdvise");
         if(!_loc1_)
         {
            throw Error("武魂探索建议配置不存在");
         }
         m_adviseDic = new Dictionary();
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = new ExploreAdviseConfigDataItem();
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_.adviseId = int(_loc2_["AdviseId"]);
               _loc3_.adviseInfo = _loc2_["AdviseInfo"].toString();
               m_adviseDic[_loc3_.adviseId] = _loc3_;
            }
         }
      }
      
      public static function getInstance() : ExploreAdviseConfigData
      {
         if(!instance)
         {
            instance = new ExploreAdviseConfigData();
         }
         return instance;
      }
      
      public function get adviseDic() : Dictionary
      {
         return m_adviseDic;
      }
      
      public function getAdviseDataItem(param1:int) : ExploreAdviseConfigDataItem
      {
         return m_adviseDic[param1] as ExploreAdviseConfigDataItem;
      }
   }
}

