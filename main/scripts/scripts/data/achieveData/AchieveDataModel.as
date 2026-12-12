package data.achieveData
{
   import cfg.Global;
   import data.medal.MedalData;
   import event.LocalEvent;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   
   public class AchieveDataModel
   {
      
      private static var m_instance:AchieveDataModel;
      
      private var m_passList:Vector.<AchievePassData>;
      
      private var m_medalList:Vector.<MedalData>;
      
      private var m_medalPoint:int;
      
      private var m_remainTime:Dictionary;
      
      private var m_wkDay:int;
      
      private var m_hour:int;
      
      private var m_min:int;
      
      private var m_timer:Timer;
      
      public function AchieveDataModel()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : AchieveDataModel
      {
         if(!m_instance)
         {
            m_instance = new AchieveDataModel();
         }
         return m_instance;
      }
      
      public function updatePassList(param1:Dictionary, param2:Dictionary, param3:int, param4:int) : void
      {
         var _loc5_:int = 0;
         m_remainTime = param1;
         m_wkDay = param3;
         m_hour = param4 / 100;
         m_min = param4 % 100;
         _loc5_ = 0;
         while(_loc5_ < m_passList.length)
         {
            m_passList[_loc5_].remainTime = m_remainTime[m_passList[_loc5_].passId];
            m_passList[_loc5_].isOpen = param2[m_passList[_loc5_].passId];
            _loc5_++;
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("ACHIEVE_GET_REMAIN_TIME"));
         m_timer.reset();
         m_timer.start();
      }
      
      public function updateRemain(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < m_passList.length)
         {
            if(m_passList[_loc3_].passId == param1)
            {
               m_passList[_loc3_].remainTime = param2;
            }
            _loc3_++;
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("ACHIEVE_GET_REMAIN_TIME"));
      }
      
      public function updateOpen(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < m_passList.length)
         {
            if(m_passList[_loc3_].passId == param1)
            {
               m_passList[_loc3_].isOpen = param2;
            }
            _loc3_++;
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("ACHIEVE_GET_REMAIN_TIME"));
      }
      
      public function getRemainTime() : Dictionary
      {
         return m_remainTime;
      }
      
      public function getPassList() : Vector.<AchievePassData>
      {
         return m_passList;
      }
      
      public function getMedalList() : Vector.<MedalData>
      {
         return m_medalList;
      }
      
      public function reqUpdatePassList() : void
      {
      }
      
      private function parseToPassData() : void
      {
         var _loc12_:XML = null;
         var _loc1_:AchievePassData = null;
         var _loc14_:* = null;
         var _loc13_:Array = null;
         var _loc11_:Array = null;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc15_:* = null;
         var _loc16_:Array = null;
         var _loc7_:* = null;
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:XML = Global.g_ResourcesManager.getResXML("propAchievePass");
         var _loc4_:XMLList = _loc9_..item;
         for each(_loc12_ in _loc4_)
         {
            _loc1_ = new AchievePassData();
            _loc1_.isSelected = false;
            _loc1_.passId = _loc12_.@PassId;
            _loc1_.passName = _loc12_.@Name;
            _loc1_.desc = _loc12_.@Desc;
            _loc1_.degree = _loc12_.@Degree;
            _loc1_.openTime = _loc12_.@OpenTime;
            _loc1_.awardStr = _loc12_.@Reward;
            _loc1_.exp = _loc12_.@Exp;
            _loc1_.money = _loc12_.@Money;
            _loc1_.mapType = _loc12_.@MapType;
            _loc2_ = _loc1_.awardStr.split(";");
            _loc1_.award = [];
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc5_].split(",");
               _loc1_.award.push(_loc3_);
               _loc5_++;
            }
            _loc13_ = _loc1_.openTime.split(";");
            if(_loc13_.length > 1)
            {
               _loc1_.openWeek = [];
               _loc1_.openMin = [];
               _loc5_ = 0;
               while(_loc5_ < _loc13_.length)
               {
                  _loc11_ = _loc13_[_loc5_].split(",");
                  _loc16_ = _loc13_[_loc5_ + 1].split(",");
                  if(_loc11_[0] == _loc11_[1])
                  {
                     _loc1_.openWeek.push(_loc11_[0]);
                     _loc1_.openMin.push(_loc16_);
                  }
                  else if(_loc11_[0] < _loc11_[1])
                  {
                     _loc6_ = int(_loc11_[0]);
                     while(_loc6_ <= _loc11_[1])
                     {
                        _loc1_.openWeek.push(_loc6_);
                        _loc1_.openMin.push(_loc16_);
                        _loc6_++;
                     }
                  }
                  else if(_loc11_[0] > _loc11_[1])
                  {
                     _loc6_ = int(_loc11_[0]);
                     while(_loc6_ <= _loc11_[1] + 7)
                     {
                        if(_loc6_ >= 8)
                        {
                           _loc1_.openWeek.push(_loc6_ - 7);
                        }
                        _loc1_.openMin.push(_loc16_);
                        _loc6_++;
                     }
                  }
                  _loc5_ += 2;
               }
            }
            m_passList.push(_loc1_);
         }
      }
      
      private function parseToMedalData() : void
      {
         var _loc2_:XML = null;
         var _loc1_:MedalData = null;
         var _loc4_:* = null;
         var _loc5_:XML = Global.g_ResourcesManager.getResXML("propAchieve");
         var _loc3_:XMLList = _loc5_..item;
         for each(_loc2_ in _loc3_)
         {
            _loc1_ = new MedalData();
            _loc1_.Id = _loc2_.@SN;
            _loc1_.name = _loc2_.@Name;
            _loc1_.desc = _loc2_.@Desc;
            _loc1_.mainName = _loc2_.@MainName;
            _loc1_.point = _loc2_.@Point;
            _loc1_.award = _loc2_.@Reward;
            _loc1_.type = _loc2_.@Type;
            _loc1_.prog = _loc2_.@Progress;
            m_medalList.push(_loc1_);
         }
      }
      
      private function init() : void
      {
         m_passList = new Vector.<AchievePassData>();
         parseToPassData();
         m_medalList = new Vector.<MedalData>();
         m_timer = new Timer(1000,60);
         m_timer.addEventListener("timerComplete",onTimerContinue);
      }
      
      private function onTimerContinue(param1:Event = null) : void
      {
         resetCurTIme();
         updateOpenTime();
         m_timer.reset();
         m_timer.start();
      }
      
      private function resetCurTIme() : void
      {
         m_min += 1;
         if(m_min >= 60)
         {
            m_min = 0;
            m_hour += 1;
         }
      }
      
      private function updateOpenTime() : void
      {
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Boolean = false;
         _loc1_ = 0;
         while(_loc1_ < m_passList.length)
         {
            if(m_passList[_loc1_].openWeek != null)
            {
               _loc3_ = 0;
               while(_loc3_ < m_passList[_loc1_].openWeek.length)
               {
                  if(m_passList[_loc1_].openWeek[_loc3_] == m_wkDay)
                  {
                     if(int(m_passList[_loc1_].openMin[_loc3_][0]) == m_hour * 100 + m_min)
                     {
                        m_passList[_loc1_].isOpen = 0;
                        _loc2_ = true;
                     }
                     else if(int(m_passList[_loc1_].openMin[_loc3_][1]) == m_hour * 100 + m_min)
                     {
                        m_passList[_loc1_].isOpen = 1;
                        _loc2_ = true;
                     }
                  }
                  _loc3_++;
               }
            }
            _loc1_++;
         }
         if(_loc2_ == true)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("ACHIEVE_GET_REMAIN_TIME"));
         }
      }
   }
}

