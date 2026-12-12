package ui.newTower.data
{
   import cfg.Global;
   import utils.HashMap;
   
   public class NewTowerConfigData
   {
      
      private static var g_instance:NewTowerConfigData;
      
      private static const XML_NAME:String = "propNewTower";
      
      private var m_layerRewardHMap:HashMap = new HashMap();
      
      public function NewTowerConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:NewTowerConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("配置文件类单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propNewTower");
         if(!_loc1_)
         {
            throw Error("新卧龙塔配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String) && int(_loc2_["Layer"] != 0))
            {
               _loc3_ = new NewTowerConfigDataItem(_loc2_);
               m_layerRewardHMap.put(_loc3_.layer,_loc3_);
            }
         }
      }
      
      public static function getInstance() : NewTowerConfigData
      {
         if(!g_instance)
         {
            g_instance = new NewTowerConfigData();
         }
         return g_instance;
      }
      
      public function getLayerDataItem(param1:int) : NewTowerConfigDataItem
      {
         return m_layerRewardHMap.getValue(param1) as NewTowerConfigDataItem;
      }
   }
}

