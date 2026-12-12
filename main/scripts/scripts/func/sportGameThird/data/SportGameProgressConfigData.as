package func.sportGameThird.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class SportGameProgressConfigData
   {
      
      private static var g_instance:SportGameProgressConfigData;
      
      private const XML_NAME:String = "propSportGameProgress";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function SportGameProgressConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:SportGameProgressConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propSportGameProgress");
         if(!_loc1_)
         {
            throw Error("捉鬼区域配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new SportGameProgressConfigDataItem(_loc2_);
               m_dic[_loc3_.id] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : SportGameProgressConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new SportGameProgressConfigData();
         return g_instance;
      }
      
      public function getTodayProgress() : int
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ < getDicLength())
         {
            if(getItem(_loc1_).checkTodayProgress())
            {
               return _loc1_;
            }
            _loc1_++;
         }
         return 0;
      }
      
      public function getItem(param1:int) : SportGameProgressConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as SportGameProgressConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

