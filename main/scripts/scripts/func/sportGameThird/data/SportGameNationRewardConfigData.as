package func.sportGameThird.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class SportGameNationRewardConfigData
   {
      
      private static var m_kInstance:SportGameNationRewardConfigData;
      
      private var m_dic:Dictionary;
      
      public function SportGameNationRewardConfigData()
      {
         var _loc2_:SportGameNationRewardConfigDataItem = null;
         var _loc3_:Object = null;
         super();
         m_dic = new Dictionary();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propSportsNationReward");
         if(!_loc1_)
         {
            throw Error("明星武魂配置不存在");
         }
         for each(_loc3_ in _loc1_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc2_ = new SportGameNationRewardConfigDataItem(_loc3_);
               m_dic[_loc2_.Rank] = _loc2_;
            }
         }
      }
      
      public static function getInstance() : SportGameNationRewardConfigData
      {
         if(!m_kInstance)
         {
            m_kInstance = new SportGameNationRewardConfigData();
         }
         return m_kInstance;
      }
      
      public function getRankReward(param1:int) : SportGameNationRewardConfigDataItem
      {
         return m_dic[param1];
      }
   }
}

