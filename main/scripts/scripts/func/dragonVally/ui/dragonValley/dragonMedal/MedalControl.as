package func.dragonVally.ui.dragonValley.dragonMedal
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.Dictionary;
   import func.sportGameThird.SportGameThirdControl;
   import ui.newGuide.NewGuideControl;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   import utils.MissionCalculateControl;
   import utils.StringUtil;
   
   public class MedalControl
   {
      
      public static const LABORDAY_ALL:int = 0;
      
      public static const LABORDAY_PAGE_ORBMENT:int = 1;
      
      public static const LABORDAY_PAGE_BATTLEFIELD:int = 2;
      
      public static const LABORDAY_PAGE_BULLY:int = 3;
      
      public static const LABORDAY_PAGE_GAME:int = 4;
      
      public static const LABORDAY_SOULVIEW:int = 11;
      
      public static const LABORDAY_ORBMENT_BADGE:int = 12;
      
      public static const DEFAULT_PAGE:int = 1;
      
      private static var g_instance:MedalControl;
      
      private var m_totalRewardDic:Dictionary;
      
      private var m_singleRewardDic:Dictionary;
      
      private var m_singleRewardArr:Array;
      
      private var m_singleRewardDic2:Dictionary;
      
      private var m_lotteryArr:Array;
      
      public var orbment_badge_count:int;
      
      private var m_finished_count:int;
      
      private var m_dailyConsume:int;
      
      private var m_weekyCharge:int;
      
      public var m_rebrithNum:int;
      
      public var m_rebrithNum100:int;
      
      public var m_PKNum50:int;
      
      public var m_PKNum100:int;
      
      public var m_fashionNum:int;
      
      public var m_soulNum:int;
      
      public var m_soulNum6:int;
      
      public var m_lotteryArrTen:Array = [];
      
      public var HIDE_MSG:Boolean = false;
      
      private var m_canSign:Boolean;
      
      private var m_hasShow:Boolean;
      
      private var m_select:int;
      
      private var m_slotId:int;
      
      public var saveCanRewardCount:int;
      
      private var m_groupDic:Dictionary;
      
      private var m_groupMaxValueDic:Dictionary = new Dictionary();
      
      public function MedalControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initData();
      }
      
      public static function getInstance() : MedalControl
      {
         if(!g_instance)
         {
            g_instance = new MedalControl();
         }
         return g_instance;
      }
      
      public function get weekyCharge() : int
      {
         return m_weekyCharge;
      }
      
      public function set weekyCharge(param1:int) : void
      {
         m_weekyCharge = param1;
      }
      
      public function get dailyConsume() : int
      {
         return m_dailyConsume;
      }
      
      public function set dailyConsume(param1:int) : void
      {
         m_dailyConsume = param1;
      }
      
      public function get rebrithNum() : int
      {
         return m_rebrithNum;
      }
      
      public function set rebrithNum(param1:int) : void
      {
         m_rebrithNum = param1;
      }
      
      public function get rebrithNum100() : int
      {
         return m_rebrithNum100;
      }
      
      public function set rebrithNum100(param1:int) : void
      {
         m_rebrithNum100 = param1;
      }
      
      public function get PKNum50() : int
      {
         return m_PKNum50;
      }
      
      public function set PKNum50(param1:int) : void
      {
         m_PKNum50 = param1;
      }
      
      public function get PKNum100() : int
      {
         return m_PKNum100;
      }
      
      public function set PKNum100(param1:int) : void
      {
         m_PKNum100 = param1;
      }
      
      public function get FashionNum() : int
      {
         return m_fashionNum;
      }
      
      public function set FashionNum(param1:int) : void
      {
         m_fashionNum = param1;
      }
      
      public function get soulNum() : int
      {
         return m_soulNum;
      }
      
      public function set soulNum(param1:int) : void
      {
         m_soulNum = param1;
      }
      
      public function get soulNum6() : int
      {
         return m_soulNum6;
      }
      
      public function set soulNum6(param1:int) : void
      {
         m_soulNum6 = param1;
      }
      
      public function set condition_finished_count(param1:int) : void
      {
         m_finished_count = param1;
         for each(var _loc2_:Object in m_totalRewardDic)
         {
            if(_loc2_)
            {
               _loc2_["status"] = m_finished_count < _loc2_["id"] ? 0 : 1;
            }
         }
      }
      
      public function get condition_finished_count() : int
      {
         return m_finished_count;
      }
      
      public function set sign_time_stamp(param1:int) : void
      {
         m_canSign = DateManage.getInstance().checkPassedTime(param1,0);
         if(m_canSign && !m_hasShow)
         {
            if(!NewGuideControl.getInstance().isInGuide())
            {
               m_hasShow = true;
            }
         }
      }
      
      public function set condition_select(param1:int) : void
      {
         if(m_select != param1)
         {
            m_select = param1;
            this.refresh(12);
         }
      }
      
      public function get condition_select() : int
      {
         return m_select;
      }
      
      public function changeSlot(param1:int) : void
      {
         if(m_slotId != param1)
         {
            m_slotId = param1;
            this.refresh(11);
         }
      }
      
      public function get slot() : int
      {
         return m_slotId;
      }
      
      private function initData() : void
      {
         initTotalData();
         initSingleData();
         initSingleData2();
         initLotteryData();
      }
      
      private function initTotalData() : void
      {
         var _loc2_:Object = null;
         var _loc1_:Object = null;
         var _loc4_:Array = null;
         var _loc3_:Array = null;
         var _loc8_:Array = null;
         var _loc5_:PropBaseData = null;
         var _loc6_:Object = Global.g_ResourcesManager.getResXMLObject("propOrbmentBadgeReward");
         if(!_loc6_)
         {
            throw Error("OrbmentBadgeReward配置不存在");
         }
         m_totalRewardDic = new Dictionary();
         for each(_loc2_ in _loc6_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc1_ = {};
               _loc4_ = [];
               _loc3_ = StringUtil.extractStringToArray(_loc2_["RewardList"],";");
               for each(var _loc7_:String in _loc3_)
               {
                  _loc8_ = StringUtil.extractStringToIntArray(_loc7_);
                  _loc5_ = GameData.g_propList.getProp(_loc8_[0]);
                  if(_loc5_)
                  {
                     _loc5_.curHeapNum = _loc8_[1];
                     _loc4_.push(_loc5_);
                  }
               }
               _loc1_["reward"] = _loc4_;
               _loc1_["id"] = int(_loc2_["OrbmentBadgeRewardNum"]);
               _loc1_["status"] = 0;
               m_totalRewardDic[_loc1_["id"]] = _loc1_;
            }
         }
      }
      
      private function getGroupArr(param1:int) : Array
      {
         if(m_groupDic == null)
         {
            m_groupDic = new Dictionary();
         }
         if(m_groupDic[param1] == null)
         {
            m_groupDic[param1] = [];
         }
         return m_groupDic[param1];
      }
      
      private function initSingleData() : void
      {
         var _loc2_:Object = null;
         var _loc1_:Object = null;
         var _loc5_:Array = null;
         var _loc3_:Array = null;
         var _loc10_:Array = null;
         var _loc7_:PropBaseData = null;
         var _loc8_:Array = null;
         var _loc4_:int = 0;
         var _loc6_:Object = Global.g_ResourcesManager.getResXMLObject("propOrbmentBadgeCond");
         if(!_loc6_)
         {
            throw Error("OrbmentBadgeCond配置不存在");
         }
         m_singleRewardDic = new Dictionary();
         m_singleRewardDic2 = new Dictionary();
         m_singleRewardArr = [];
         for each(_loc2_ in _loc6_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc1_ = {};
               _loc5_ = [];
               _loc3_ = StringUtil.extractStringToArray(_loc2_["RewardList"],";");
               for each(var _loc9_:String in _loc3_)
               {
                  _loc10_ = StringUtil.extractStringToIntArray(_loc9_);
                  _loc7_ = GameData.g_propList.getProp(_loc10_[0]);
                  if(_loc7_)
                  {
                     _loc7_.curHeapNum = _loc10_[1];
                     _loc5_.push(_loc7_);
                  }
               }
               _loc1_["reward"] = _loc5_;
               _loc1_["id"] = int(_loc2_["OrbmentBadgeCondId"]);
               _loc1_["type"] = int(_loc2_["CondType"]);
               _loc1_["describe"] = _loc2_["Desc"];
               _loc1_["status"] = 0;
               _loc1_["showGroup"] = int(_loc2_["ShowGroup"]);
               _loc1_["resetType"] = int(_loc2_["ResetType"]);
               _loc1_["info"] = StringUtil.extractStringToArray(_loc2_["Info"]);
               if(_loc1_["showGroup"] == 0)
               {
                  _loc8_ = [];
                  m_singleRewardArr.push(_loc8_);
               }
               else
               {
                  _loc8_ = getGroupArr(_loc1_["showGroup"]);
                  if(_loc8_.length == 0)
                  {
                     m_singleRewardArr.push(_loc8_);
                  }
               }
               _loc8_.push(_loc1_);
               m_singleRewardDic[_loc1_["id"]] = _loc1_;
               _loc4_ = int(_loc1_["info"]);
               m_singleRewardDic2[_loc1_["info"][0]] = {"p":0};
            }
         }
      }
      
      private function initSingleData2() : void
      {
      }
      
      private function compare(param1:Object, param2:Object) : int
      {
         return int(param1["id"]) - int(param2["id"]);
      }
      
      private function compareByStatus(param1:Object, param2:Object) : int
      {
         if(param1[0]["showGroup"] == 9)
         {
            return -2147483648;
         }
         if(param1[0]["showGroup"] == 8)
         {
            return -2147483648 + 1;
         }
         return int(param1[0]["id"]) - int(param2[0]["id"]);
      }
      
      public function refreshSort() : void
      {
      }
      
      private function compareByRewardStatus(param1:Object, param2:Object) : int
      {
         return param1[0]["status"] - param2[0]["status"];
      }
      
      private function initLotteryData() : void
      {
         var _loc3_:Object = null;
         var _loc1_:Object = null;
         var _loc5_:Array = null;
         var _loc4_:Array = null;
         var _loc8_:Array = null;
         var _loc6_:PropBaseData = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propOrbmentBadgeLottery");
         if(!_loc2_)
         {
            throw Error("OrbmentBadgeLottery配置不存在");
         }
         m_lotteryArr = [];
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc1_ = {};
               _loc5_ = [];
               _loc4_ = StringUtil.extractStringToArray(_loc3_["RewardList"],";");
               for each(var _loc7_:String in _loc4_)
               {
                  _loc8_ = StringUtil.extractStringToIntArray(_loc7_);
                  _loc6_ = GameData.g_propList.getProp(_loc8_[0]);
                  if(_loc6_)
                  {
                     _loc6_.curHeapNum = _loc8_[1];
                     if(_loc6_.ItemKind2 == 16)
                     {
                        _loc6_.soulBallSkillArr[1] = getSkillId(_loc6_.itemId);
                        _loc6_.soulBallLv = 1;
                     }
                  }
                  _loc5_.push(_loc6_);
               }
               _loc1_["reward"] = _loc5_;
               _loc1_["id"] = int(_loc3_["OrbmentBadgeRewardLotteryId"]);
               m_lotteryArr.push(_loc1_);
            }
         }
         m_lotteryArr.sort(compare);
      }
      
      private function getSkillId(param1:int) : int
      {
         return int((param1 - 9000) * 10000 + 201);
      }
      
      public function changeTotalDataStatus(param1:int, param2:int) : Boolean
      {
         var _loc3_:Object = m_totalRewardDic[param1];
         if(_loc3_)
         {
            var _loc4_:String = "status";
            var _loc5_:Number = _loc3_[_loc4_] + param2;
            _loc3_[_loc4_] = _loc5_;
            return int(_loc3_["status"]) == 1;
         }
         PromptControl.getInstance().debugText("服务器的Reward配置与客户端不一致");
         return false;
      }
      
      public function getTotalDataById(param1:int) : Object
      {
         return m_totalRewardDic[param1];
      }
      
      public function initGroupMaxValue() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < m_singleRewardArr.length)
         {
            _loc1_ = m_singleRewardArr[_loc3_];
            _loc2_ = _loc1_[0]["info"];
            _loc4_ = int(_loc1_[0]["showGroup"]);
            m_groupMaxValueDic[_loc4_] = getMaxValueByGroup(_loc4_,_loc2_);
            _loc3_++;
         }
      }
      
      public function checkAndChangeMissionStatus() : void
      {
         var _loc5_:int = 0;
         var _loc1_:Array = null;
         var _loc7_:int = 0;
         var _loc6_:Object = null;
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         initGroupMaxValue();
         _loc5_ = 0;
         while(_loc5_ < m_singleRewardArr.length)
         {
            _loc1_ = m_singleRewardArr[_loc5_];
            _loc7_ = 0;
            while(_loc7_ < _loc1_.length)
            {
               _loc6_ = _loc1_[_loc7_];
               _loc4_ = _loc6_["info"];
               _loc8_ = int(_loc6_["showGroup"]);
               _loc2_ = int(_loc4_[_loc4_.length - 1]);
               if(_loc8_ == 13 || _loc8_ == 14)
               {
                  _loc3_ = int(_loc4_[_loc4_.length - 2]);
                  if(m_groupMaxValueDic[_loc8_] >= _loc3_)
                  {
                     _loc6_["canReward"] = 1;
                  }
                  else
                  {
                     _loc6_["canReward"] = 0;
                  }
               }
               else if(m_groupMaxValueDic[_loc8_] >= _loc2_)
               {
                  _loc6_["canReward"] = 1;
               }
               else
               {
                  _loc6_["canReward"] = 0;
               }
               _loc7_++;
            }
            _loc5_++;
         }
      }
      
      private function getMaxValueByGroup(param1:int, param2:Array) : int
      {
         if(param1 >= 100)
         {
            return m_singleRewardDic2[param2[0]]["p"];
         }
         switch(param1)
         {
            case 1:
               return SportGameThirdControl.getInstance().dataScore.totalScore;
            case 2:
               return 0;
            case 3:
               return MissionCalculateControl.getInstance().maxWeaponSoulLevel[4];
            case 4:
               return MissionCalculateControl.getInstance().maxWeaponSoulLevel[2];
            case 5:
               return MissionCalculateControl.getInstance().maxWeaponSoulLevel[1];
            case 6:
               return MissionCalculateControl.getInstance().maxWeaponSoulLevel[0];
            case 7:
               return MissionCalculateControl.getInstance().maxWeaponSoulLevel[3];
            case 8:
               return weekyCharge;
            case 9:
               return dailyConsume;
            case 10:
               return MissionCalculateControl.getInstance().numOfSoulWithInscription;
            case 11:
               return MissionCalculateControl.getInstance().numOfSoulWith6Inscription;
            case 12:
               return MissionCalculateControl.getInstance().numOfSoulWith6Treasure;
            case 13:
               return soulNum;
            case 14:
               return soulNum6;
            case 15:
               return MissionCalculateControl.getInstance().numOfSoulWith100Level;
            case 16:
               return MissionCalculateControl.getInstance().numOfSoulWithRareAbility;
            case 17:
               return rebrithNum;
            case 18:
               return rebrithNum100;
            case 19:
               return PKNum50;
            case 20:
               return PKNum100;
            case 21:
               return FashionNum;
            default:
               return 0;
         }
      }
      
      public function initMissionStatus() : void
      {
      }
      
      public function changeSingleDataStatus(param1:int, param2:int) : Boolean
      {
         var _loc3_:Object = m_singleRewardDic[param1];
         if(_loc3_)
         {
            switch(_loc3_["resetType"])
            {
               case 0:
                  if(param2 == 0)
                  {
                     _loc3_["status"] = 0;
                  }
                  else
                  {
                     _loc3_["status"] = 2;
                  }
                  break;
               case 1:
                  if(param2 == 0)
                  {
                     _loc3_["status"] = 0;
                  }
                  else
                  {
                     _loc3_["status"] = 2;
                  }
                  break;
               case 2:
                  if(param2 == 0)
                  {
                     _loc3_["status"] = 0;
                  }
                  else
                  {
                     _loc3_["status"] = 2;
                  }
            }
            return _loc3_["status"] == 0;
         }
         PromptControl.getInstance().debugText("服务器的Badge配置与客户端不一致");
         return false;
      }
      
      public function changeTotalDataStatus2(param1:int, param2:int) : Boolean
      {
         var _loc3_:Object = m_singleRewardDic2[param1];
         if(_loc3_)
         {
            _loc3_["p"] = param2;
            return true;
         }
         PromptControl.getInstance().debugText("服务器的Badge配置与客户端不一致");
         return false;
      }
      
      public function getSingleDataById(param1:int) : Array
      {
         if(param1 < m_singleRewardArr.length)
         {
            return m_singleRewardArr[param1];
         }
         return null;
      }
      
      public function getSingleDataLength() : int
      {
         return m_singleRewardArr.length;
      }
      
      public function getLotteryDataLength() : int
      {
         return m_lotteryArr.length;
      }
      
      public function getLotteryById(param1:int) : PropBaseData
      {
         if(param1 >= 0 && param1 < m_lotteryArr.length)
         {
            return m_lotteryArr[param1]["reward"][0];
         }
         return null;
      }
      
      public function sortSingleData() : void
      {
         m_singleRewardArr.sort(compareByStatus);
      }
      
      public function openPanel() : void
      {
      }
      
      public function closePanel() : void
      {
      }
      
      public function refresh(param1:int = 0) : void
      {
         SportGameThirdControl.getInstance().updatePanel(6);
      }
      
      public function getCanRewardCount() : int
      {
         return 0;
      }
   }
}

