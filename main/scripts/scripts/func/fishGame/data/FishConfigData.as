package func.fishGame.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class FishConfigData
   {
      
      private static var instance:FishConfigData;
      
      private const XML_NAME:String = "propFishGameItem";
      
      private var m_fishDic:Dictionary = new Dictionary();
      
      private var m_passDic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function FishConfigData()
      {
         var _loc2_:Object = null;
         var _loc3_:FishConfigDataItem = null;
         super();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propFishGameItem");
         if(!_loc1_)
         {
            throw Error("钓鱼配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new FishConfigDataItem(_loc2_);
               m_fishDic[_loc3_.id] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : FishConfigData
      {
         if(instance == null)
         {
            instance = new FishConfigData();
            return instance;
         }
         return instance;
      }
      
      public function getItem(param1:int) : FishConfigDataItem
      {
         if(!m_fishDic[param1])
         {
            return null;
         }
         return m_fishDic[param1] as FishConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

