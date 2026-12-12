package func.sportGameThird.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class SportGameSoulStarConfigData
   {
      
      private static var m_kInstance:SportGameSoulStarConfigData;
      
      private var m_dic:Dictionary;
      
      public function SportGameSoulStarConfigData()
      {
         var _loc2_:SportGameSoulStarConfigDataItem = null;
         var _loc3_:Object = null;
         super();
         m_dic = new Dictionary();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propSportGameSoulStar");
         if(!_loc1_)
         {
            throw Error("明星武魂配置不存在");
         }
         for each(_loc3_ in _loc1_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc2_ = new SportGameSoulStarConfigDataItem(_loc3_);
               m_dic[_loc2_.Date] = _loc2_;
            }
         }
      }
      
      public static function getInstance() : SportGameSoulStarConfigData
      {
         if(!m_kInstance)
         {
            m_kInstance = new SportGameSoulStarConfigData();
         }
         return m_kInstance;
      }
      
      public function getSoulStar(param1:int) : SportGameSoulStarConfigDataItem
      {
         if(!m_dic)
         {
            return null;
         }
         return m_dic[param1];
      }
   }
}

