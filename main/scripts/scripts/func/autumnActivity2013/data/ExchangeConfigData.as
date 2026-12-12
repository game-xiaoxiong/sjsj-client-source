package func.autumnActivity2013.data
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.Dictionary;
   import utils.StringUtil;
   
   public class ExchangeConfigData
   {
      
      private static var instance:ExchangeConfigData;
      
      private const XML_NAME:String = "propGhostReward";
      
      private var m_dic:Dictionary;
      
      private var m_list:Array;
      
      public var m_itemCount:int = 0;
      
      public function ExchangeConfigData()
      {
         var _loc4_:Object = null;
         var _loc8_:ExchangeConfigDataItem = null;
         var _loc1_:Vector.<PropBaseData> = undefined;
         var _loc2_:Array = null;
         var _loc7_:Array = null;
         var _loc5_:PropBaseData = null;
         super();
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("propGhostReward");
         if(!_loc3_)
         {
            throw Error("武魂探索线索配置不存在");
         }
         m_dic = new Dictionary();
         m_list = [];
         m_itemCount = 0;
         for each(_loc4_ in _loc3_)
         {
            _loc8_ = new ExchangeConfigDataItem();
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc1_ = new Vector.<PropBaseData>();
               _loc8_.exchangeId = int(_loc4_["Id"]);
               _loc8_.moonCakeNum = _loc4_["GhostCoinNum"].toString();
               _loc8_.isOnce = int(_loc4_["IsOnce"]) == 1;
               _loc8_.limitCnt = int(_loc4_["LimitCnt"]);
               _loc8_.weight = int(_loc4_["Weight"]);
               _loc2_ = StringUtil.extractStringToArray(_loc4_["RewardList"],";");
               for each(var _loc6_:String in _loc2_)
               {
                  _loc7_ = StringUtil.extractStringToIntArray(_loc6_);
                  _loc5_ = GameData.g_propList.getProp(_loc7_[0]);
                  if(_loc5_)
                  {
                     _loc5_.curHeapNum = _loc7_[1];
                     _loc1_.push(_loc5_);
                  }
               }
               _loc8_.rewardPropVec = _loc1_;
               m_dic[_loc8_.exchangeId] = _loc8_;
               m_list.push(_loc8_);
               m_itemCount = m_itemCount + 1;
            }
         }
         m_list.sort(compare);
      }
      
      public static function getInstance() : ExchangeConfigData
      {
         if(instance == null)
         {
            instance = new ExchangeConfigData();
            return instance;
         }
         return instance;
      }
      
      public function get dic() : Dictionary
      {
         return m_dic;
      }
      
      public function get exchangeList() : Array
      {
         return m_list;
      }
      
      private function compare(param1:ExchangeConfigDataItem, param2:ExchangeConfigDataItem) : int
      {
         return param1.weight - param2.weight;
      }
   }
}

