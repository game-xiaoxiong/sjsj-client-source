package func.hell.hellMission.page.market
{
   import cfg.Global;
   import data.PackRewardConfigData;
   import flash.utils.Dictionary;
   
   public class MarketXMLData
   {
      
      private static var g_instance:MarketXMLData;
      
      private var m_xmlReward:Object;
      
      private var m_dicReward:Array;
      
      private var m_dicExchange:Dictionary;
      
      public function MarketXMLData()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initData();
      }
      
      public static function getInstance() : MarketXMLData
      {
         if(!g_instance)
         {
            g_instance = new MarketXMLData();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc1_:HellItemData = null;
         var _loc4_:int = 0;
         m_xmlReward = Global.g_ResourcesManager.getResXMLObject("propHellMapExchange");
         m_dicReward = [];
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            m_dicReward.push([]);
            _loc2_++;
         }
         m_dicExchange = new Dictionary();
         for each(_loc3_ in m_xmlReward)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = int(_loc3_["Camp"]);
               if(!(_loc4_ > 2 || _loc4_ < 1))
               {
                  _loc1_ = new HellItemData();
                  _loc1_.ExchangeId = int(_loc3_["ExchangeId"]);
                  _loc1_.Camp = int(_loc3_["Camp"]);
                  _loc1_.Cost = int(_loc3_["Cost"]);
                  _loc1_.IsOnce = int(_loc3_["IsOnce"]);
                  _loc1_.ReqLevel = int(_loc3_["ReqLevel"]);
                  _loc1_.RewardId = int(_loc3_["RewardId"]);
                  _loc1_.PackReward = PackRewardConfigData.getInstance().getItem(_loc1_.RewardId);
                  m_dicReward[_loc1_.Camp - 1].push(_loc1_);
               }
            }
         }
      }
      
      public function getRewardCount(param1:int) : int
      {
         return m_dicReward[param1 - 1].length;
      }
      
      public function getRewardByNationAndIndex(param1:int, param2:int) : HellItemData
      {
         return m_dicReward[param1 - 1][param2];
      }
   }
}

