package control.data
{
   import cfg.Global;
   import data.GameData;
   import data.passData.DreamData;
   import data.passData.LimitGroupData;
   import data.passData.PassData;
   import utils.StringUtil;
   
   public class DataPassControl
   {
      
      private static var g_instance:DataPassControl;
      
      public function DataPassControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
         init();
      }
      
      public static function getInstance() : DataPassControl
      {
         if(g_instance == null)
         {
            g_instance = new DataPassControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         initDreamCFG();
         initPassCFG();
         initPassGroup();
      }
      
      private function initPassGroup() : void
      {
         var _loc2_:* = null;
         var _loc1_:LimitGroupData = null;
         var _loc4_:Object = null;
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("propPassGroup");
         for each(_loc4_ in _loc3_)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc1_ = parseToPassLimitGroup(_loc4_);
               GameData.g_limitGroupBox.put(_loc1_.id,_loc1_);
            }
         }
      }
      
      private function initDreamCFG() : void
      {
         var _loc2_:XML = null;
         var _loc1_:DreamData = null;
         var _loc4_:XML = Global.g_ResourcesManager.getResXML("propDream");
         var _loc3_:XMLList = _loc4_..item;
         for each(_loc2_ in _loc3_)
         {
            _loc1_ = parseToDream(_loc2_);
            if(_loc2_.@Enable == 1)
            {
               GameData.g_dreamKeyBox.put(_loc1_.id,_loc1_);
            }
            GameData.g_dreamList.push(_loc1_);
         }
      }
      
      private function parseToPassLimitGroup(param1:Object) : LimitGroupData
      {
         var _loc2_:LimitGroupData = new LimitGroupData();
         _loc2_.id = param1["GID"];
         _loc2_.passIdArr = StringUtil.extractStringToArray(param1["PassIDs"]);
         _loc2_.maxCnt = param1["MaxCnt"];
         _loc2_.gpExtra = param1["GPExtra"];
         _loc2_.holidayExtra = param1["HolidayExtra"];
         return _loc2_;
      }
      
      private function parseToDream(param1:XML) : DreamData
      {
         var _loc2_:DreamData = new DreamData();
         _loc2_.id = int(param1.@SN);
         _loc2_.name = param1.@Name;
         _loc2_.passListStr = param1.@PassList;
         _loc2_.passLimitStr = param1.@PassLimit;
         _loc2_.HostNpc = int(param1.@HostNpc);
         _loc2_.backGround = param1.@BackGround;
         _loc2_.enable = int(param1.@Enable);
         return _loc2_;
      }
      
      private function initPassCFG() : void
      {
         var _loc1_:XML = null;
         var _loc3_:PassData = null;
         var _loc4_:XML = Global.g_ResourcesManager.getResXML("propPass");
         var _loc2_:XMLList = _loc4_..item;
         for each(_loc1_ in _loc2_)
         {
            _loc3_ = parseToPass(_loc1_);
            GameData.g_passKeyBox.put(_loc3_.id,_loc3_);
         }
      }
      
      private function parseToPass(param1:XML) : PassData
      {
         var _loc7_:Array = null;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:PassData = new PassData();
         _loc6_.id = int(param1.@SN);
         _loc6_.name = param1.@Name;
         _loc6_.degree = int(param1.@Degree);
         _loc6_.dreamId = int(param1.@DreamId);
         _loc6_.pass = int(param1.@Pass);
         _loc6_.lvS = int(param1.@LvS);
         _loc6_.lvH = int(param1.@LvH);
         _loc6_.lv = param1.@Lv;
         _loc6_.consumeItems = param1.@ConsumeItems;
         _loc6_.scenesInfo = param1.@ScenesInfo;
         _loc6_.dreamSpan = param1.@DreawSpan;
         _loc6_.cycleType = param1.@CycleType;
         _loc6_.cycleCount = param1.@CycleCount;
         _loc6_.rewardExp = param1.@RewardExp;
         _loc6_.rewardBox = param1.@RewardBox;
         _loc6_.boxRate = param1.@BoxRate;
         _loc6_.passCondition = param1.@PassCondition;
         _loc6_.showRewardItem = param1.@ShowRewardItem;
         _loc6_.adaptiveType = param1.@AdaptiveType;
         _loc6_.limitGroup = param1.@PassGroup;
         _loc6_.btnX = param1.@BtnX;
         _loc6_.btnY = param1.@BtnY;
         _loc6_.bossBitmap = param1.@BossBitmap;
         _loc6_.routeName = param1.@RouteName;
         _loc6_.routeX = param1.@RouteX;
         _loc6_.routeY = param1.@RouteY;
         _loc6_.NextPassId = int(param1.@NextPassId);
         _loc6_.condition = param1.@Condition;
         _loc6_.description = param1.@description;
         _loc6_.CanExchangeSoul = param1.@CanExchangeSoul;
         _loc6_.getSpecialArr(param1.@SpecialEvent);
         _loc6_.hintShowType = int(param1.@ShowDPS);
         _loc6_.isMaze = int(param1.@IsMaze);
         _loc6_.PassNum = int(param1.@PassNum);
         _loc6_.passType = int(param1.@PassType);
         if(param1.@passSkillEvent)
         {
            _loc6_.passSkillEvent = StringUtil.extractStringToArrayArr(param1.@passSkillEvent);
         }
         _loc6_.isSpecialAdventure = int(param1.@isSpecialAdventure);
         _loc6_.damageRankReward = String(param1.@DamageRankReward);
         var _loc5_:Array = String(param1.@SurviveReward).split(";");
         var _loc3_:Array = [];
         for each(var _loc2_:String in _loc5_)
         {
            _loc7_ = _loc2_.split(",");
            _loc4_ = int(_loc7_[0]);
            _loc8_ = int(_loc7_[1]);
            _loc3_.push([_loc4_,_loc8_]);
         }
         return _loc6_;
      }
   }
}

