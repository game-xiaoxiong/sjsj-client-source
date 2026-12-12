package func.sportGameThird.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class SportGameChibiConfigData
   {
      
      private static var g_instance:SportGameChibiConfigData;
      
      private const XML_NAME:String = "propChiBiMapPoint";
      
      private var m_dicIndex:Dictionary = new Dictionary();
      
      private var m_dicPass:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function SportGameChibiConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:SportGameChibiConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propChiBiMapPoint");
         if(!_loc1_)
         {
            throw Error("赤壁烽火配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new SportGameChibiConfigDataItem(_loc2_);
               m_dicIndex[_loc3_.pointIndex] = _loc3_;
               m_dicPass[_loc3_.passId] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : SportGameChibiConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new SportGameChibiConfigData();
         return g_instance;
      }
      
      public function getItemByIndex(param1:int) : SportGameChibiConfigDataItem
      {
         if(!m_dicIndex[param1])
         {
            return null;
         }
         return m_dicIndex[param1] as SportGameChibiConfigDataItem;
      }
      
      public function getItemByPassId(param1:int) : SportGameChibiConfigDataItem
      {
         if(!m_dicPass[param1])
         {
            return null;
         }
         return m_dicPass[param1] as SportGameChibiConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

