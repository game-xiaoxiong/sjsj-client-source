package func.nation
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.Dictionary;
   import func.nation.build.UnitedNationsContributeInfo;
   import func.nation.build.UnitedNationsDonateInfo;
   import func.nation.hall.UnitedNationsRankRewardInfo;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class UnitedNationsXMLData
   {
      
      private static var g_instance:UnitedNationsXMLData;
      
      private var m_xmlReward:Object;
      
      private var m_xmlLevel:Object;
      
      private var m_dicLevel:Array;
      
      private var m_dicReward:Array;
      
      private var m_dicExchange:Dictionary;
      
      public var minExp:int = 100000;
      
      public var maxExp:int = -100000;
      
      private var m_contributeObj:Object;
      
      private var m_contributeArr:Array;
      
      private var m_donateObj:Object;
      
      private var m_donateArr:Array;
      
      private var m_hatredObj:Object;
      
      private var m_hatredArr:Array;
      
      private var m_rankRewardObj:Object;
      
      private var m_rankRewardArr:Array;
      
      private var m_lotteryObj:Object;
      
      private var m_lotteryArr:Array;
      
      private var m_addedWeekGlory:Array;
      
      public function UnitedNationsXMLData()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initData();
      }
      
      public static function getInstance() : UnitedNationsXMLData
      {
         if(!g_instance)
         {
            g_instance = new UnitedNationsXMLData();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         initRewardData();
         initLevelData();
         initContributeData();
         initDonateData();
         initHatredArr();
         initRankRewardArr();
         initLotteryArr();
         initWeekGlory();
      }
      
      private function initWeekGlory() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:Array = [0,0,0,0,0];
         m_addedWeekGlory = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propNationMaxGlory");
         _loc4_ = 0;
         while(_loc4_ < 7)
         {
            _loc2_ = _loc1_[(_loc4_ + 1) % 7];
            if(!_loc2_)
            {
               throw new Error("每日最大贡献值表周" + (_loc4_ + 1) + "没有配置");
            }
            _loc3_ = String(_loc2_.MaxGlory).split(",");
            m_addedWeekGlory[_loc4_ + 1] = [];
            _loc5_ = 0;
            while(_loc5_ < 4)
            {
               var _loc7_:Number = _loc5_ + 1;
               var _loc8_:Number = _loc6_[_loc7_] + int(_loc3_[_loc5_]);
               _loc6_[_loc7_] = _loc8_;
               m_addedWeekGlory[_loc4_ + 1][_loc5_ + 1] = _loc6_[_loc5_ + 1];
               _loc5_++;
            }
            _loc4_++;
         }
      }
      
      private function initLotteryArr() : void
      {
         var _loc2_:Object = null;
         var _loc5_:Array = null;
         var _loc3_:Array = null;
         var _loc1_:PropBaseData = null;
         var _loc4_:* = null;
         m_lotteryObj = Global.g_ResourcesManager.getResXMLObject("propnationLottery");
         if(!m_lotteryObj)
         {
            throw new Error("propNationLottery 配置不存在");
         }
         m_lotteryArr = [];
         for each(_loc2_ in m_lotteryObj)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = StringUtil.extractStringToArray(_loc2_["ItemList"],";");
               _loc5_ = StringUtil.extractStringToIntArray(_loc3_[0]);
               _loc1_ = GameData.g_propList.getProp(_loc5_[0]);
               if(_loc1_)
               {
                  _loc1_.curHeapNum = _loc5_[1];
               }
               _loc2_["itemData"] = _loc1_;
               m_lotteryArr.push(_loc2_);
            }
         }
         m_lotteryArr.sort(compare);
      }
      
      private function compare(param1:Object, param2:Object) : int
      {
         return param1["TaskNum"] - param2["TaskNum"];
      }
      
      private function initContributeData() : void
      {
         var _loc2_:Object = null;
         var _loc1_:UnitedNationsContributeInfo = null;
         m_contributeObj = Global.g_ResourcesManager.getResXMLObject("propNationContribute");
         if(!m_contributeObj)
         {
            throw new Error("propNationContribute 配置不存在");
         }
         m_contributeArr = [];
         for each(_loc2_ in m_contributeObj)
         {
            if(!(_loc2_ is String))
            {
               _loc1_ = new UnitedNationsContributeInfo(_loc2_);
               m_contributeArr[_loc1_.index] = _loc1_;
            }
         }
      }
      
      private function initDonateData() : void
      {
         m_donateObj = Global.g_ResourcesManager.getResXMLObject("propNationDonate");
         if(!m_donateObj)
         {
            throw new Error("propNationDonate 配置不存在");
         }
         m_donateArr = [];
      }
      
      public function initHatredArr() : void
      {
         m_hatredObj = Global.g_ResourcesManager.getResXMLObject("propNationHatred");
         if(!m_hatredObj)
         {
            throw new Error("propNationHatred 配置不存在");
         }
         m_hatredArr = [];
      }
      
      public function initRankRewardArr() : void
      {
         m_rankRewardObj = Global.g_ResourcesManager.getResXMLObject("propNationRankReward");
         if(!m_rankRewardObj)
         {
            throw new Error("propNationRankReward 配置不存在");
         }
         m_rankRewardArr = [];
      }
      
      public function getLotteryDataByIndex(param1:int) : Object
      {
         return m_lotteryArr[param1];
      }
      
      public function getRankRewardById(param1:int) : UnitedNationsRankRewardInfo
      {
         var _loc3_:Object = null;
         var _loc2_:UnitedNationsRankRewardInfo = null;
         if(!m_rankRewardArr[param1])
         {
            _loc3_ = m_rankRewardObj[param1];
            if(_loc3_)
            {
               _loc2_ = new UnitedNationsRankRewardInfo(_loc3_);
               m_rankRewardArr[param1] = _loc2_;
            }
         }
         return m_rankRewardArr[param1];
      }
      
      public function getContributeDataById(param1:int) : UnitedNationsContributeInfo
      {
         var _loc3_:Object = null;
         var _loc2_:UnitedNationsContributeInfo = null;
         if(!m_contributeArr[param1])
         {
            _loc3_ = m_contributeObj[param1];
            if(_loc3_)
            {
               _loc2_ = new UnitedNationsContributeInfo(_loc3_);
               m_contributeArr[param1] = _loc2_;
            }
         }
         return m_contributeArr[param1];
      }
      
      public function getDonateDataById(param1:int) : UnitedNationsDonateInfo
      {
         var _loc3_:Object = null;
         var _loc2_:UnitedNationsDonateInfo = null;
         if(!m_donateArr[param1])
         {
            _loc3_ = m_donateObj[param1];
            if(_loc3_)
            {
               _loc2_ = new UnitedNationsDonateInfo(_loc3_);
               m_donateArr[param1] = _loc2_;
            }
         }
         return m_donateArr[param1];
      }
      
      public function getHatredInfoById(param1:int) : UnitedNationsHatredInfo
      {
         var _loc5_:Object = null;
         var _loc3_:UnitedNationsHatredInfo = null;
         var _loc2_:Date = DateManage.getInstance().getCheckedTime();
         var _loc4_:int = param1 * 100000000 + _loc2_.fullYearUTC * 10000 + (_loc2_.monthUTC + 1) * 100 + _loc2_.dateUTC;
         if(!m_hatredArr[_loc4_])
         {
            _loc5_ = m_hatredObj[_loc4_];
            if(_loc5_)
            {
               _loc3_ = new UnitedNationsHatredInfo(_loc5_);
               m_hatredArr[_loc4_] = _loc3_;
            }
         }
         return m_hatredArr[_loc4_];
      }
      
      private function initRewardData() : void
      {
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc1_:UNRewardItemData = null;
         var _loc5_:int = 0;
         var _loc2_:Array = null;
         var _loc6_:Array = null;
         m_xmlReward = Global.g_ResourcesManager.getResXMLObject("propNationLevelReward");
         m_dicReward = [];
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            m_dicReward.push([]);
            _loc3_++;
         }
         m_dicExchange = new Dictionary();
         for each(_loc4_ in m_xmlReward)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc5_ = int(_loc4_["NationId"]);
               if(!(_loc5_ > 4 || _loc5_ < 1))
               {
                  _loc1_ = new UNRewardItemData();
                  _loc1_.rewardId = int(_loc4_["RewardId"]);
                  _loc1_.nationId = _loc5_;
                  _loc1_.nationLv = int(_loc4_["NationLevel"]);
                  _loc1_.rewardType = int(_loc4_["RewardType"]);
                  _loc1_.counterId = int(_loc4_["CounterID"]);
                  _loc1_.price = int(_loc4_["Price"]);
                  _loc1_.priceType = int(_loc4_["PriceType"]);
                  _loc2_ = StringUtil.extractStringToArray(_loc4_["ItemList"],";");
                  _loc6_ = StringUtil.extractStringToIntArray(_loc2_[0]);
                  _loc1_.rewardData = GameData.g_propList.getProp(_loc6_[0]);
                  if(_loc1_.rewardData)
                  {
                     _loc1_.rewardData.curHeapNum = _loc6_[1];
                  }
                  if(_loc1_.rewardType == 2)
                  {
                     m_dicReward[_loc5_ - 1].push(_loc1_);
                  }
                  else
                  {
                     m_dicExchange[_loc1_.rewardId] = _loc1_;
                  }
               }
            }
         }
      }
      
      private function initLevelData() : void
      {
         var _loc2_:Object = null;
         var _loc1_:Object = null;
         var _loc3_:Array = null;
         m_xmlLevel = Global.g_ResourcesManager.getResXMLObject("propPopLevel");
         m_dicLevel = [];
         for each(_loc2_ in m_xmlLevel)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc1_ = [];
               _loc1_["level"] = _loc2_["PopLevel"];
               _loc3_ = StringUtil.extractStringToIntArray(_loc2_["PopRange"]);
               _loc1_["minExp"] = _loc3_[0];
               _loc1_["maxExp"] = _loc3_[1];
               if(minExp > _loc3_[0])
               {
                  minExp = _loc3_[0];
               }
               if(maxExp < _loc3_[1] - 1)
               {
                  maxExp = _loc3_[1] - 1;
               }
               m_dicLevel.push(_loc1_);
            }
         }
      }
      
      public function getRewardCount(param1:int) : int
      {
         return m_dicReward[param1 - 1].length;
      }
      
      public function getRewardByNationAndIndex(param1:int, param2:int) : UNRewardItemData
      {
         return m_dicReward[param1 - 1][param2];
      }
      
      public function getRewardByNationAndReputation(param1:int, param2:int) : PropBaseData
      {
         var _loc3_:UNRewardItemData = null;
         for each(_loc3_ in m_dicExchange)
         {
            if(_loc3_.nationId == param1 && _loc3_.nationLv == param2)
            {
               return _loc3_.rewardData;
            }
         }
         if(_loc3_ == null)
         {
            return null;
         }
         return _loc3_.rewardData;
      }
      
      public function getLevelByExp(param1:int) : Object
      {
         var _loc2_:Object = null;
         for each(_loc2_ in m_dicLevel)
         {
            if(_loc2_["minExp"] <= param1 && _loc2_["maxExp"] > param1)
            {
               return _loc2_;
            }
         }
         return _loc2_;
      }
      
      public function getHonorDescribeByContributeInfo(param1:UnitedNationsContributeInfo, param2:Boolean = false) : String
      {
         var _loc4_:String = null;
         var _loc3_:Array = null;
         if(param2)
         {
            _loc4_ = UnitedNationsModule.COUNTRY_NAME[UnitedNationsModule.getInstance().priData[1]] + ":";
            _loc4_ = _loc4_ + ("<font color=\'#00ff00\'>+" + param1.addPop + "声望" + " " + "+" + param1.addGlory + "繁荣度" + "</font><br>");
         }
         else
         {
            _loc4_ = UnitedNationsModule.COUNTRY_NAME[UnitedNationsModule.getInstance().priData[1]] + ":+" + param1.addPop;
         }
         var _loc5_:int = int(UnitedNationsModule.getInstance().priData[1]);
         var _loc6_:UnitedNationsHatredInfo = this.getHatredInfoById(_loc5_);
         if(_loc6_)
         {
            _loc3_ = _loc6_.hatredList;
         }
         for each(_loc5_ in _loc3_)
         {
            if(!param2)
            {
               _loc4_ += " " + UnitedNationsModule.COUNTRY_NAME[_loc5_] + ":-" + param1.delPop;
            }
            else
            {
               _loc4_ += UnitedNationsModule.COUNTRY_NAME[_loc5_] + ":";
               _loc4_ = _loc4_ + ("<font color=\'#ff0000\'>-" + param1.delPop + "声望" + "</font><br>");
            }
         }
         return _loc4_;
      }
      
      public function getHonorDescribeByDonateInfo(param1:UnitedNationsDonateInfo, param2:int = 0) : String
      {
         return getGoloryDesc(param1.addPop,param1.addGlory,param2,true,param1.delPop);
      }
      
      public function getGoloryDesc(param1:int, param2:int, param3:int = 1, param4:Boolean = false, param5:int = 0) : String
      {
         var _loc7_:String = null;
         var _loc8_:int = 0;
         var _loc9_:UnitedNationsHatredInfo = null;
         var _loc6_:Array = null;
         if(param3 == 1)
         {
            _loc7_ = UnitedNationsModule.COUNTRY_NAME[UnitedNationsModule.getInstance().priData[1]] + ":+" + param1 + "声望 " + "+" + param2 + "繁荣度";
         }
         else
         {
            _loc7_ = UnitedNationsModule.COUNTRY_NAME[UnitedNationsModule.getInstance().priData[1]] + ":+" + param1;
         }
         if(param4)
         {
            _loc8_ = int(UnitedNationsModule.getInstance().priData[1]);
            _loc9_ = UnitedNationsXMLData.getInstance().getHatredInfoById(_loc8_);
            if(_loc9_)
            {
               _loc6_ = _loc9_.hatredList;
            }
            for each(_loc8_ in _loc6_)
            {
               if(param3 == 1)
               {
                  _loc7_ += " " + UnitedNationsModule.COUNTRY_NAME[_loc8_] + ":-" + param5 + "声望";
               }
               else
               {
                  _loc7_ += " " + UnitedNationsModule.COUNTRY_NAME[_loc8_] + ":-" + param5;
               }
            }
         }
         return _loc7_;
      }
      
      public function getAddedGloryByWeekCountry(param1:int, param2:int) : int
      {
         return m_addedWeekGlory[param1][param2];
      }
   }
}

