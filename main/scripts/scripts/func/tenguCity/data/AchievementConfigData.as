package func.tenguCity.data
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.Dictionary;
   import utils.StringUtil;
   
   public class AchievementConfigData
   {
      
      private static var instance:AchievementConfigData;
      
      private const XML_NAME:String = "propMoonwarReward";
      
      public var m_moonWarDic:Dictionary;
      
      public var m_ghostInvasionDic:Dictionary;
      
      private var m_finalRewardItem:AchievementConfigDataItem;
      
      public function AchievementConfigData()
      {
         var _loc4_:Object = null;
         var _loc8_:AchievementConfigDataItem = null;
         var _loc1_:Vector.<PropBaseData> = undefined;
         var _loc6_:Array = null;
         var _loc2_:Array = null;
         var _loc5_:PropBaseData = null;
         super();
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("propMoonwarReward");
         if(!_loc3_)
         {
            throw Error("天狗之城战功配置不存在");
         }
         m_moonWarDic = new Dictionary();
         m_ghostInvasionDic = new Dictionary();
         for each(_loc4_ in _loc3_)
         {
            _loc8_ = new AchievementConfigDataItem();
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc1_ = new Vector.<PropBaseData>();
               _loc8_.rewardId = int(_loc4_["RewardId"]);
               _loc6_ = StringUtil.extractStringToArray(_loc4_["RewardList"].toString(),";");
               for each(var _loc7_:String in _loc6_)
               {
                  _loc2_ = StringUtil.extractStringToIntArray(_loc7_);
                  _loc5_ = GameData.g_propList.getProp(_loc2_[0]);
                  if(_loc5_)
                  {
                     _loc5_.curHeapNum = _loc2_[1];
                     _loc1_.push(_loc5_);
                  }
               }
               _loc8_.prop = _loc1_[0];
               _loc8_.propVec = _loc1_;
               _loc6_ = StringUtil.extractStringToIntArray(_loc4_["ExploitRange"].toString());
               _loc8_.startAchieve = _loc6_[0];
               _loc8_.endAchieve = _loc6_[1];
               _loc8_.title = _loc4_["Title"].toString();
               _loc8_.titleId = int(_loc4_["TitleId"]);
               _loc8_.timeStamp = Number(_loc4_["RewardTstamp"]);
               if(Number(_loc4_["RewardTstamp"]) != 0)
               {
                  m_finalRewardItem = _loc8_;
               }
               if(int(_loc4_["WarType"]) == 0)
               {
                  m_moonWarDic[_loc8_.rewardId] = _loc8_;
               }
               else if(int(_loc4_["WarType"]) == 1)
               {
                  m_ghostInvasionDic[_loc8_.titleId] = _loc8_;
               }
            }
         }
      }
      
      public static function getInstance() : AchievementConfigData
      {
         if(instance == null)
         {
            instance = new AchievementConfigData();
            return instance;
         }
         return instance;
      }
      
      public function get finalRewardItem() : AchievementConfigDataItem
      {
         return m_finalRewardItem;
      }
      
      public function getInvasionData_TitleId(param1:int) : AchievementConfigDataItem
      {
         return m_ghostInvasionDic[param1] as AchievementConfigDataItem;
      }
   }
}

