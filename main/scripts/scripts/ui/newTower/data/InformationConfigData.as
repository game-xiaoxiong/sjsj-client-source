package ui.newTower.data
{
   import cfg.Global;
   import utils.HashMap;
   
   public class InformationConfigData
   {
      
      private static var g_instance:InformationConfigData;
      
      private static const XML_NAME:String = "propNewTowerInformation";
      
      private var m_layerRewardHMap:HashMap = new HashMap();
      
      public function InformationConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:InformationConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("配置文件类单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propNewTowerInformation");
         if(!_loc1_)
         {
            throw Error("新卧龙塔配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String) && int(_loc2_["ClueId"] != 0))
            {
               _loc3_ = new InformationConfigDataItem(_loc2_);
               m_layerRewardHMap.put(_loc3_.clueId,_loc3_);
            }
         }
      }
      
      public static function getInstance() : InformationConfigData
      {
         if(!g_instance)
         {
            g_instance = new InformationConfigData();
         }
         return g_instance;
      }
      
      public function getDataItem(param1:int) : InformationConfigDataItem
      {
         return m_layerRewardHMap.getValue(param1) as InformationConfigDataItem;
      }
   }
}

