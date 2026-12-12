package func.halloween2013.data
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.Dictionary;
   import utils.StringUtil;
   
   public class HeartRewardConfigData
   {
      
      private static var instance:HeartRewardConfigData;
      
      private const XML_NAME:String = "propHeartReward";
      
      private var m_dic:Dictionary;
      
      public function HeartRewardConfigData()
      {
         var _loc5_:Object = null;
         var _loc9_:HeartRewardConfigDataItem = null;
         var _loc1_:Vector.<PropBaseData> = undefined;
         var _loc3_:Array = null;
         var _loc8_:Array = null;
         var _loc6_:PropBaseData = null;
         super();
         var _loc4_:Object = Global.g_ResourcesManager.getResXMLObject("propHeartReward");
         if(!_loc4_)
         {
            throw Error("万鬼节爱心奖励配置不存在");
         }
         var _loc2_:int = 0;
         m_dic = new Dictionary();
         for each(_loc5_ in _loc4_)
         {
            _loc9_ = new HeartRewardConfigDataItem();
            if(_loc5_ && !(_loc5_ is String))
            {
               _loc9_.id = int(_loc5_["Id"]);
               _loc9_.heartNum = int(_loc5_["HeartNum"]);
               _loc1_ = new Vector.<PropBaseData>();
               _loc3_ = StringUtil.extractStringToArray(_loc5_["RewardList"],";");
               for each(var _loc7_:String in _loc3_)
               {
                  _loc8_ = StringUtil.extractStringToIntArray(_loc7_);
                  _loc6_ = GameData.g_propList.getProp(_loc8_[0]);
                  if(_loc6_)
                  {
                     _loc6_.curHeapNum = _loc8_[1];
                     _loc1_.push(_loc6_);
                  }
               }
               _loc9_.propVec = _loc1_;
               m_dic[_loc9_.id] = _loc9_;
               _loc2_++;
            }
         }
         m_dic["length"] = _loc2_;
      }
      
      public static function getInstance() : HeartRewardConfigData
      {
         if(instance == null)
         {
            instance = new HeartRewardConfigData();
            return instance;
         }
         return instance;
      }
      
      public function getDataItem(param1:int) : HeartRewardConfigDataItem
      {
         return m_dic[param1] as HeartRewardConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return int(m_dic["length"]);
      }
   }
}

