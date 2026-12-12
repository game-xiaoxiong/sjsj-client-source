package data.passData
{
   import common.common_define;
   import data.passData.specialEvent.IPassSpecialEventData;
   import data.passData.specialEvent.SpecialEventMonsterReach;
   import data.passData.specialEvent.SpecialEventProtect;
   import data.passData.specialEvent.SpecialEventTimeOver;
   import flash.geom.Point;
   
   public class PassData
   {
      
      public static const SPECIAL_EVENT_TIMELIMIT:int = 0;
      
      public static const SPECIAL_EVENT_PROTECT:int = 1;
      
      public static const SPECIAL_EVENT_PREVENT_MONSTER:int = 2;
      
      private var m_passType:int;
      
      private var m_id:int;
      
      private var m_limitGroup:int;
      
      public var name:String;
      
      public var degree:int;
      
      public var dreamId:int;
      
      public var pass:int;
      
      public var lvS:int;
      
      public var lvH:int;
      
      public var lv:String;
      
      public var consumeItems:String;
      
      private var _scenesInfo:String;
      
      public var sceneIds:Array;
      
      public var sceneTimes:Array;
      
      public var dreamSpan:Number;
      
      private var strDamageRankReward:String;
      
      public var arrDamageRankReward:Array;
      
      public var cycleType:int;
      
      public var cycleCount:int;
      
      public var rewardExp:int;
      
      public var rewardBox:String;
      
      public var boxRate:String;
      
      public var passSkillEvent:Array;
      
      public var passCondition:String;
      
      public var showRewardItem:String;
      
      public var adaptiveType:int;
      
      public var btnX:int;
      
      public var btnY:int;
      
      public var bossBitmap:String;
      
      public var routeName:String;
      
      public var routeX:int;
      
      public var routeY:int;
      
      public var condition:String;
      
      public var description:String;
      
      public var NextPassId:int;
      
      public var CanExchangeSoul:int;
      
      public var hintShowType:int;
      
      public var isMaze:int;
      
      public var isSpecialAdventure:int;
      
      public var SurviveReward:Array;
      
      private var m_isKingdomFightScene:Boolean;
      
      public var PassNum:int;
      
      public var reliveCount:int;
      
      public var startTime:int;
      
      public var endTime:int;
      
      public var useItemList:Array = [];
      
      public var activeElement:Array = [];
      
      private var m_specialEventArr:Array;
      
      public function PassData()
      {
         super();
         this.sceneIds = new Array();
         this.sceneTimes = new Array();
         this.passSkillEvent = new Array();
         this.arrDamageRankReward = new Array();
         this.m_specialEventArr = [];
      }
      
      public function get passType() : int
      {
         return this.m_passType;
      }
      
      public function set passType(param1:int) : void
      {
         this.m_passType = param1;
      }
      
      public function get limitGroup() : int
      {
         return this.m_limitGroup;
      }
      
      public function set limitGroup(param1:int) : void
      {
         this.m_limitGroup = param1;
      }
      
      public function set id(param1:int) : void
      {
         this.m_id = param1;
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function get isKingdomFightScene() : Boolean
      {
         return this.isSpecialAdventure == 1;
      }
      
      public function getSpecialArr(param1:String) : void
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:Vector.<Point> = null;
         var _loc7_:String = null;
         if(param1 != "")
         {
            _loc2_ = param1.split(";");
            for each(_loc3_ in _loc2_)
            {
               _loc4_ = _loc3_.split(",");
               switch(int(_loc4_[0]))
               {
                  case SPECIAL_EVENT_TIMELIMIT:
                     this.m_specialEventArr[int(_loc4_[0])] = new SpecialEventTimeOver(int(_loc4_[1]));
                     break;
                  case SPECIAL_EVENT_PROTECT:
                     this.m_specialEventArr[int(_loc4_[0])] = new SpecialEventProtect(int(_loc4_[1]));
                     break;
                  case SPECIAL_EVENT_PREVENT_MONSTER:
                     _loc5_ = 2;
                     _loc6_ = new Vector.<Point>();
                     while(Boolean(_loc4_[_loc5_]) && Boolean(_loc4_[_loc5_ + 1]))
                     {
                        _loc6_.push(new Point(int(_loc4_[_loc5_]),int(_loc4_[_loc5_ + 1])));
                        _loc5_ += 2;
                     }
                     _loc7_ = "";
                     if(_loc4_.length >= 5)
                     {
                        _loc7_ = _loc4_[_loc4_.length - 1];
                     }
                     this.m_specialEventArr[int(_loc4_[0])] = new SpecialEventMonsterReach(int(_loc4_[1]),_loc6_,_loc7_);
               }
            }
         }
      }
      
      public function receiveEventParam(param1:Array) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            if(Boolean(param1[_loc2_]) && Boolean(this.m_specialEventArr[_loc2_]))
            {
               (this.m_specialEventArr[_loc2_] as IPassSpecialEventData).receiveParam(param1[_loc2_]);
            }
            else if(Boolean(param1[_loc2_]) && !this.m_specialEventArr[_loc2_])
            {
               throw new Error("PassData 服务器发过来特殊事件信息，客户端却没有对应的事件");
            }
            _loc2_++;
         }
      }
      
      public function get specialEventArr() : Array
      {
         return this.m_specialEventArr;
      }
      
      public function get scenesInfo() : String
      {
         return this._scenesInfo;
      }
      
      public function getDegreeStr() : String
      {
         var _loc1_:String = "";
         switch(this.degree)
         {
            case common_define.PD_NORMAL:
               _loc1_ += "简单";
               break;
            case common_define.PD_HARD:
               _loc1_ += "困难";
               break;
            case common_define.PD_HERO:
               _loc1_ += "英雄";
               break;
            case common_define.PD_LEGEND:
               _loc1_ += "无双";
               break;
            default:
               return "";
         }
         return _loc1_;
      }
      
      public function getTitile() : String
      {
         var _loc1_:String = new String();
         _loc1_ = this.name;
         _loc1_ += " ";
         return _loc1_ + this.getDegreeStr();
      }
      
      public function set scenesInfo(param1:String) : void
      {
         var _loc4_:Array = null;
         this._scenesInfo = param1;
         var _loc2_:Array = this._scenesInfo.split(";");
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = (_loc2_[_loc3_] as String).split(",");
            this.sceneIds.push(int(_loc4_[0]));
            this.sceneTimes.push(int(_loc4_[1]));
            _loc3_++;
         }
      }
      
      public function set damageRankReward(param1:String) : void
      {
         if(param1.length == 0)
         {
            return;
         }
         this.strDamageRankReward = param1;
         var _loc2_:Array = this.strDamageRankReward.split(";");
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            this.arrDamageRankReward.push(_loc2_[_loc3_]);
            _loc3_++;
         }
      }
      
      public function checkInArray(param1:int, param2:Array) : Boolean
      {
         var _loc3_:int = 0;
         if(Boolean(param2))
         {
            _loc3_ = 0;
            while(_loc3_ < param2.length)
            {
               if(param1 == param2[_loc3_])
               {
                  return true;
               }
               _loc3_++;
            }
         }
         return false;
      }
   }
}

