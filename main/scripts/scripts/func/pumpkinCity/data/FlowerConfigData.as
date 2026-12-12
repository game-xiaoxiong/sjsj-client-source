package func.pumpkinCity.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class FlowerConfigData
   {
      
      private static var instance:FlowerConfigData;
      
      private const XML_NAME:String = "propFlowerReward";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_dicCount:int;
      
      public function FlowerConfigData()
      {
         var _loc2_:Object = null;
         var _loc3_:FlowerConfigDataItem = null;
         super();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propFlowerReward");
         if(!_loc1_)
         {
            throw Error("献花数据不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new FlowerConfigDataItem(_loc2_);
               m_dic[_loc3_.id] = _loc3_;
               m_dicCount = m_dicCount + 1;
            }
         }
         m_dic["length"] = m_dicCount;
      }
      
      public static function getInstance() : FlowerConfigData
      {
         if(instance == null)
         {
            instance = new FlowerConfigData();
            return instance;
         }
         return instance;
      }
      
      private function getRewardItem(param1:int, param2:int) : FlowerConfigDataItem
      {
         return m_dic[(param1 - 1) * 2 + param2] as FlowerConfigDataItem;
      }
      
      public function getDataItem(param1:int) : FlowerConfigDataItem
      {
         return m_dic[param1] as FlowerConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_dic["length"];
      }
   }
}

