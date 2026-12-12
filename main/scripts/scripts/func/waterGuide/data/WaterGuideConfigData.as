package func.waterGuide.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class WaterGuideConfigData
   {
      
      private static var instance:WaterGuideConfigData;
      
      private const XML_NAME:String = "propWaterExch";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_tempDic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function WaterGuideConfigData()
      {
         var _loc2_:Object = null;
         var _loc3_:WaterGuideConfigDataItem = null;
         super();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propWaterExch");
         if(!_loc1_)
         {
            throw Error("GM指令配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String) && int(_loc2_["ExchId"] != 0))
            {
               _loc3_ = new WaterGuideConfigDataItem(_loc2_);
               m_dic[_loc3_.id] = _loc3_;
               m_tempDic[_loc3_.guideId] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : WaterGuideConfigData
      {
         if(instance == null)
         {
            instance = new WaterGuideConfigData();
            return instance;
         }
         return instance;
      }
      
      public function getSoulIdByPropId(param1:int) : int
      {
         var _loc2_:WaterGuideConfigDataItem = m_tempDic[param1] as WaterGuideConfigDataItem;
         if(_loc2_)
         {
            return _loc2_.soulId;
         }
         return 1003;
      }
      
      public function getItem(param1:int) : WaterGuideConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as WaterGuideConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

