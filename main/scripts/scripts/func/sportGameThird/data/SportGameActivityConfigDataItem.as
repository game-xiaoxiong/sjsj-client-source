package func.sportGameThird.data
{
   import control.room.RoomControl;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.passData.LimitGroupData;
   import data.passData.PassData;
   import data.propData.PropBaseData;
   import ui.commonComponent.CommonTimeSection;
   import utils.CommonUtils;
   import utils.StringUtil;
   
   public class SportGameActivityConfigDataItem
   {
      
      public static const PASS_ZHENGFEN:int = 152502;
      
      public static const PASS_JIANZHONG:int = 730002;
      
      public static const PASS_GUOGUAN:int = 900001;
      
      public static const PASS_BINGUI:int = 700001;
      
      public static const PASS_MIEMIE:int = 153202;
      
      public static const PASS_MIEMIERACE:int = 206201;
      
      public static const PASS_KINGFUBALL:int = 225212;
      
      public static const PASS_JILIUCHONGLANG:int = 225202;
      
      public static const PASS_GUIHUNLU:int = 199502;
      
      public static const PASS_YEARANIMAL:int = 135202;
      
      public static const PASS_HUDANLONGWEI:int = 199202;
      
      public static const PASS_SHUYAO:int = 217912;
      
      public static const PASS_HUANJING:int = 211202;
      
      public static const PASS_GUODU:int = 227502;
      
      public static const PASS_JULONGTAN:int = 295324;
      
      private var m_id:int;
      
      private var m_activityName:String;
      
      private var m_firstStepInfo:String;
      
      private var m_finalStepInfo:String;
      
      private var m_propRewardVec:Vector.<PropBaseData>;
      
      private var m_nameIndex:int;
      
      private var m_condition:String;
      
      private var m_rule:String;
      
      private var m_pic:String;
      
      private var m_adventure:int;
      
      private var m_endTime:int;
      
      private var m_BeginTime:int;
      
      private var m_timeSectionArr:Vector.<CommonTimeSection>;
      
      public function SportGameActivityConfigDataItem(param1:Object)
      {
         super();
         m_id = param1["Id"];
         m_activityName = param1["ActivityName"];
         m_firstStepInfo = param1["FirstStepInfo"];
         m_finalStepInfo = param1["FinalStepInfo"];
         m_nameIndex = param1["NameIndex"];
         m_timeSectionArr = CommonUtils.readTimeSectionVec(param1["OpenTime"]);
         m_BeginTime = param1["ShowTimeBegin"];
         m_endTime = param1["ShowTime"];
         m_condition = param1["Condition"];
         m_adventure = param1["AdventureId"];
         m_rule = param1["Rule"];
         m_pic = param1["Pic"];
         m_propRewardVec = CommonUtils.readRewardVecFromXML(param1["PropReward"]);
      }
      
      public function get timeSectionArr() : Vector.<CommonTimeSection>
      {
         return m_timeSectionArr;
      }
      
      public function get notice() : String
      {
         return " ";
      }
      
      public function get rule() : String
      {
         m_rule = StringUtil.replace(m_rule,"\\n","\n");
         return m_rule;
      }
      
      public function get adventure() : int
      {
         return m_adventure;
      }
      
      public function get condition() : String
      {
         m_condition = StringUtil.replace(m_condition,"\\n","\n");
         return m_condition;
      }
      
      private function setInformation(param1:int) : String
      {
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:Array = null;
         var _loc11_:String = null;
         var _loc3_:Array = null;
         var _loc9_:String = null;
         var _loc2_:int = int(GameData.g_comPassList.getPassComCount(param1));
         var _loc10_:PassData = GameData.g_passKeyBox.getValue(param1);
         var _loc4_:Array = _loc10_.showRewardItem.split(",");
         if(int(param1 / 100000) == 7)
         {
            _loc7_ = AdventureModel.getInstance().getDataById(param1).countList;
            if(GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3)
            {
               _loc6_ = _loc7_[0] + _loc7_[1] - _loc2_;
               _loc5_ = _loc7_[0] + _loc7_[1];
            }
            else
            {
               _loc6_ = _loc7_[0] - _loc2_;
               _loc5_ = int(_loc7_[0]);
            }
         }
         else
         {
            _loc6_ = _loc10_.cycleCount - _loc2_;
            _loc5_ = int(_loc10_.cycleCount);
         }
         if(_loc6_ < 0)
         {
            _loc6_ = 0;
         }
         _loc11_ = _loc6_.toString();
         if(param1 == 900001)
         {
            _loc11_ = StringUtil.format("普通模式：{0}，精英模式：{1}",_loc6_,getLeftTime(910001));
         }
         else
         {
            _loc3_ = AdventureModel.getInstance().getDataById(param1).countList;
            _loc9_ = "";
            if(_loc3_ && _loc3_.length > 1 && _loc3_[1] > 0)
            {
               _loc9_ = "      （GP+" + _loc3_[1] + "次？？？）";
            }
            _loc11_ += "/" + _loc5_ + _loc9_;
         }
         return _loc11_;
      }
      
      private function getLeftTime(param1:int) : int
      {
         var _loc2_:int = int(GameData.g_comPassList.getPassComCount(param1));
         var _loc4_:PassData = GameData.g_passKeyBox.getValue(param1);
         var _loc3_:int = _loc4_.cycleCount - _loc2_;
         if(param1 == 910001 && (GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3))
         {
            _loc3_ += 1;
         }
         if(_loc3_ < 0)
         {
            _loc3_ = 0;
         }
         return _loc3_;
      }
      
      public function get openTime() : String
      {
         var _loc1_:int = 0;
         var _loc3_:String = null;
         var _loc2_:int = 0;
         if(m_timeSectionArr.length <= 0)
         {
            switch(id)
            {
               case 29:
               case 67:
                  return "每天可挑战3次";
               case 31:
                  return "每天副本次数刷新，欢迎挑战！";
               case 4:
                  return "";
               case 1:
               case 32:
               case 60:
               case 61:
                  break;
               case 33:
                  return "挑战次数：2次、GP+1次";
               case 35:
               case 37:
                  return "挑战次数：3次、GP+1次";
               case 89:
                  return "活动时间:13:00-13:30 20:00-20:30";
               case 90:
                  return "活动时间:全天";
               case 133:
                  return "每天可挑战2次";
               case 120:
                  return "活动时间:12:45-13:15 18:45-19:15";
               case 212:
                  return "涅槃净庭的翻牌小游戏";
               default:
                  return RoomControl.getInstance().getAdventureTimesDes(adventure);
            }
            return "欢迎挑战！";
         }
         _loc3_ = "";
         _loc2_ = 0;
         while(_loc2_ < m_timeSectionArr.length)
         {
            _loc3_ += m_timeSectionArr[_loc2_].timeStr + " ";
            _loc2_++;
         }
         return _loc3_;
      }
      
      private function getAdventuneTime(param1:*) : int
      {
         var _loc5_:int = 0;
         var _loc3_:LimitGroupData = null;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:PassData = GameData.g_passKeyBox.getValue(param1) as PassData;
         if(_loc7_ && _loc7_.limitGroup > 0)
         {
            _loc3_ = GameData.g_limitGroupBox.getValue(_loc7_.limitGroup) as LimitGroupData;
            _loc8_ = 0;
            _loc2_ = 0;
            _loc6_ = 0;
            while(_loc6_ < _loc3_.passIdArr.length)
            {
               _loc4_ = int(_loc3_.passIdArr[_loc6_]);
               _loc8_ += GameData.g_comPassList.getPassComCount(_loc4_);
               _loc6_++;
            }
            if(GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3)
            {
               _loc2_ = _loc3_.maxCnt + _loc3_.gpExtra;
            }
            else
            {
               _loc2_ = int(_loc3_.maxCnt);
            }
            _loc5_ = Math.max(_loc2_ - _loc8_,0);
         }
         return _loc5_;
      }
      
      public function get nameIndex() : int
      {
         return m_nameIndex;
      }
      
      public function get propRewardVec() : Vector.<PropBaseData>
      {
         return m_propRewardVec;
      }
      
      public function get finalStepInfo() : String
      {
         return m_finalStepInfo;
      }
      
      public function get firstStepInfo() : String
      {
         return m_firstStepInfo;
      }
      
      public function get activityName() : String
      {
         return m_activityName;
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function get endTime() : int
      {
         return m_endTime;
      }
      
      public function get beginTime() : int
      {
         return m_BeginTime;
      }
      
      public function get pic() : String
      {
         return m_pic;
      }
   }
}

