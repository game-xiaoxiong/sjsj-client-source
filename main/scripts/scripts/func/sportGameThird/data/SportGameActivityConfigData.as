package func.sportGameThird.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   import utils.DateManage;
   import utils.HashMap;
   import utils.StringUtil;
   
   public class SportGameActivityConfigData
   {
      
      private static var g_instance:SportGameActivityConfigData;
      
      public static const ACTIVITY_RUN_BOSS:int = 1;
      
      public static const ACTIVITY_TREASURE:int = 2;
      
      public static const ACTIVITY_HURRYUP:int = 3;
      
      public static const ACTIVITY_CHIBI:int = 4;
      
      public static const ACTIVITY_JIANZHONG:int = 5;
      
      public static const ACTIVITY_CONQUER:int = 6;
      
      public static const ACTIVITY_SPEED:int = 7;
      
      private const XML_NAME:String = "propSportGameActivity";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      private var m_activity:Array = [];
      
      public var m_notAdventureIdMap:HashMap;
      
      public var m_scoreItemList:Vector.<SportGameScoreData>;
      
      private var g_sportArr:Array;
      
      private var g_sportRewardArr:Array;
      
      public var sportScoreDate:Array;
      
      public function SportGameActivityConfigData()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         this.initSportsConfig();
         this.initSportsNationRewardConfig();
         this.initConfig();
         m_scoreItemList = new Vector.<SportGameScoreData>();
         initScoreCFG();
         this.parseToScoreItem();
      }
      
      private static function compareTask(param1:String, param2:String) : int
      {
         return int(param1) - int(param2);
      }
      
      public static function getInstance() : SportGameActivityConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new SportGameActivityConfigData();
         return g_instance;
      }
      
      public function initConfig() : void
      {
         var _loc6_:Object = null;
         var _loc9_:SportGameActivityConfigDataItem = null;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("propSportGameActivity");
         if(!_loc3_)
         {
            throw Error("武运会积分配置不存在");
         }
         var _loc7_:Array = [];
         m_activity = [];
         m_notAdventureIdMap = new HashMap();
         var _loc1_:Date = DateManage.getInstance().getCheckedNowTime();
         var _loc5_:Date = new Date(_loc1_.time + 28800000);
         var _loc8_:int = _loc1_.time / 1000;
         for each(_loc6_ in _loc3_)
         {
            if(_loc6_ && !(_loc6_ is String))
            {
               _loc9_ = new SportGameActivityConfigDataItem(_loc6_);
               m_dic[_loc9_.id] = _loc9_;
               m_length = m_length + 1;
               m_activity[_loc6_["Sort"] - 1] = _loc9_.id;
               _loc2_ = [];
               if(_loc6_["OpenWeekDay"] && _loc6_["OpenWeekDay"] != "")
               {
                  _loc2_ = StringUtil.extractStringToIntArray(_loc6_["OpenWeekDay"]);
               }
               if(_loc2_.length > 0 && _loc2_.indexOf(_loc5_.dayUTC) == -1)
               {
                  _loc7_.push(_loc6_["Sort"] - 1);
                  if(int(_loc6_["AdventureId"]) > 0)
                  {
                     m_notAdventureIdMap.put(_loc6_["AdventureId"],1);
                  }
               }
               else if(_loc9_.endTime != 0)
               {
                  if(_loc9_.endTime < _loc8_ || _loc9_.beginTime > _loc8_)
                  {
                     _loc7_.push(_loc6_["Sort"] - 1);
                     if(int(_loc6_["AdventureId"]) > 0)
                     {
                        m_notAdventureIdMap.put(_loc6_["AdventureId"],1);
                     }
                  }
               }
            }
         }
         if(_loc7_.length != 0)
         {
            _loc7_.sort(compareTask);
            _loc4_ = 0;
            while(_loc4_ < _loc7_.length)
            {
               m_activity.splice(_loc7_[_loc4_] - _loc4_,1);
               _loc4_++;
            }
         }
      }
      
      private function initSportsConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propSportsDay");
         g_sportArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_sportArr.push(_loc2_);
            }
         }
      }
      
      public function getSportsDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_sportArr)
         {
            initSportsConfig();
         }
         for each(var _loc2_:Object in g_sportArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      private function initSportsNationRewardConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propSportsNationReward");
         g_sportRewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_sportRewardArr.push(_loc2_);
            }
         }
      }
      
      public function getSportsRewardDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_sportRewardArr)
         {
            initSportsNationRewardConfig();
         }
         for each(var _loc2_:Object in g_sportRewardArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["NationRank"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getItem(param1:int) : SportGameActivityConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as SportGameActivityConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
      
      public function getActivityDic() : Array
      {
         return m_activity;
      }
      
      public function getSportItem(param1:int) : SportGameActivityConfigDataItem
      {
         if(!m_dic[m_activity[param1]])
         {
            return null;
         }
         return m_dic[m_activity[param1]] as SportGameActivityConfigDataItem;
      }
      
      private function initScoreCFG() : void
      {
         var _loc2_:Object = null;
         this.sportScoreDate = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propSportsDayEx");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               this.sportScoreDate.push(_loc2_);
            }
         }
      }
      
      private function parseToScoreItem() : void
      {
         var _loc1_:SportGameScoreData = null;
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         m_scoreItemList = new Vector.<SportGameScoreData>();
         _loc3_ = 0;
         while(_loc3_ < sportScoreDate.length)
         {
            _loc1_ = new SportGameScoreData();
            _loc2_ = sportScoreDate[_loc3_];
            _loc1_.Id = int(_loc2_["Id"]);
            _loc1_.desc = _loc2_["Desc"];
            _loc1_.score = int(_loc2_["Score"]);
            _loc1_.maxScore = int(_loc2_["MaxScore"]);
            _loc1_.finalScore = int(_loc2_["FinalScore"]);
            _loc1_.finalMaxScore = int(_loc2_["FinalMaxScore"]);
            m_scoreItemList.push(_loc1_);
            _loc3_++;
         }
      }
   }
}

