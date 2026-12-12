package data.Adventure
{
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class AdventureData
   {
      
      private var m_adventureId:int;
      
      private var m_passId:int;
      
      private var m_groupId:int;
      
      private var m_passName:String;
      
      private var m_title:String;
      
      private var m_adventureLevel:int;
      
      private var m_minLevel:int;
      
      private var m_maxLevel:int;
      
      private var m_limitSoul:Array;
      
      private var m_limitAdventure:Array;
      
      private var m_vit:int;
      
      private var m_image:String;
      
      private var m_itemList:Array;
      
      private var m_timeList:Array;
      
      private var m_countList:Array;
      
      private var m_passGold:int;
      
      private var m_isLimit:int;
      
      private var m_weekendDouble:int;
      
      private var m_evaluate:int;
      
      private var m_goldStatus:int;
      
      private var m_enabled:Boolean;
      
      private var m_overdue:int;
      
      private var m_iGPOnly:int;
      
      private var m_iTimeLimitType:int;
      
      private var m_iAdvenMatch:int;
      
      private var m_limitZhuan:int;
      
      private var m_LimitBeast:int;
      
      private var m_mShowGuide:int;
      
      private var m_beastTipLv:int;
      
      private var m_rewardVec:Vector.<PropBaseData>;
      
      private var m_commonArea:int;
      
      private var m_protectNum:int;
      
      private var m_teamType:int;
      
      private var m_dateList:Array;
      
      public function AdventureData()
      {
         super();
      }
      
      public function get rewardVec() : Vector.<PropBaseData>
      {
         return this.m_rewardVec;
      }
      
      public function readData(param1:XML) : void
      {
         this.m_adventureId = param1.@SN;
         this.m_passId = param1.@PassID;
         this.m_groupId = param1.@GroupId;
         this.m_passName = param1.@PassName;
         this.m_title = param1.@Title;
         this.m_adventureLevel = param1.@AdventureLevel;
         this.m_teamType = param1.@AdventureType;
         var _loc2_:Array = StringUtil.extractStringToIntArray(param1.@LimitLevel);
         this.m_minLevel = _loc2_[0];
         this.m_maxLevel = _loc2_[1];
         this.m_limitSoul = StringUtil.extractStringToIntArray(param1.@LimitSoul);
         this.m_limitAdventure = StringUtil.extractStringToIntArray(param1.@LimitAdventure);
         this.m_weekendDouble = param1.@WeekendDouble;
         this.m_vit = param1.@Vit;
         this.m_image = param1.@Image;
         this.m_itemList = StringUtil.extractStringToIntArray(param1.@ItemList);
         this.m_timeList = StringUtil.extractStringToArrayInArray(param1.@TimeLimit);
         this.m_countList = StringUtil.extractStringToIntArray(param1.@CountLimit);
         this.m_dateList = StringUtil.extractStringToArrayInArray(param1.@datelimit);
         this.m_isLimit = int(param1.@IsLimitCount);
         this.m_iGPOnly = int(param1.@GPOnly);
         this.m_rewardVec = StringUtil.readRewardVecFromXML(param1.@ClearReward);
         this.m_overdue = int(param1.@Overdue);
         this.m_iTimeLimitType = int(param1.@TimeLimitType);
         this.m_iAdvenMatch = int(param1.@AdvenMatch);
         this.m_limitZhuan = int(param1.@LimitZhuan);
         this.m_LimitBeast = int(param1.@LimitBeast);
         this.m_mShowGuide = int(param1.@isShowGuide);
         this.m_beastTipLv = int(param1.@beastTipLv);
         this.m_commonArea = int(param1.@CommonArea);
         var _loc3_:Array = StringUtil.extractStringToIntArray(param1.@RewardProtect);
         if(Boolean(_loc3_[0]))
         {
            this.m_protectNum = _loc3_[0];
         }
         else
         {
            this.m_protectNum = 0;
         }
      }
      
      public function get commonArea() : int
      {
         return 0;
      }
      
      public function set commonArea(param1:int) : void
      {
         this.m_commonArea = param1;
      }
      
      public function get id() : int
      {
         return this.m_adventureId;
      }
      
      public function initStaticData(param1:int, param2:String, param3:int, param4:int) : void
      {
         this.m_adventureId = param1;
         this.m_passName = param2;
         this.m_title = param2;
         this.m_teamType = param3;
         this.m_adventureLevel = param4;
      }
      
      public function get passId() : int
      {
         return this.m_passId;
      }
      
      public function get groupId() : int
      {
         return this.m_groupId;
      }
      
      public function get title() : String
      {
         return this.m_title;
      }
      
      public function get passName() : String
      {
         return this.m_passName;
      }
      
      public function get Level() : int
      {
         return this.m_adventureLevel;
      }
      
      public function get minLevel() : int
      {
         return this.m_minLevel;
      }
      
      public function get maxLevel() : int
      {
         return this.m_maxLevel;
      }
      
      public function getLimitAdventure() : AdventureData
      {
         if(this.m_limitAdventure.length == 0)
         {
            return null;
         }
         return AdventureModel.getInstance().getDataById(this.m_limitAdventure[0]);
      }
      
      public function get limitSoulList() : Array
      {
         return this.m_limitSoul;
      }
      
      public function get vit() : int
      {
         return this.m_vit;
      }
      
      public function get image() : String
      {
         return this.m_image;
      }
      
      public function get itemList() : Array
      {
         return this.m_itemList;
      }
      
      public function get weekendDouble() : Boolean
      {
         return this.m_weekendDouble == 1;
      }
      
      public function get timeList() : Array
      {
         return this.m_timeList;
      }
      
      public function set timeList(param1:Array) : void
      {
         this.m_timeList = param1;
      }
      
      public function get countList() : Array
      {
         return this.m_countList;
      }
      
      public function get isLimit() : int
      {
         return this.m_isLimit;
      }
      
      public function get passGold() : int
      {
         return this.m_passGold;
      }
      
      public function set evaluate(param1:int) : void
      {
         this.m_evaluate = param1;
      }
      
      public function get evaluate() : int
      {
         return this.m_evaluate;
      }
      
      public function set goldStatus(param1:int) : void
      {
         this.m_goldStatus = param1;
      }
      
      public function get clearStatus() : Boolean
      {
         return this.m_evaluate > 0;
      }
      
      public function resetEnabled() : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:AdventureData = null;
         if(this.id == 112971)
         {
         }
         if(this.timeOver)
         {
            this.m_enabled = false;
            return false;
         }
         if(this.m_limitAdventure.length == 0 || this.m_limitAdventure.length == 1 && this.m_limitAdventure[0] == 0)
         {
            this.m_enabled = true;
            return true;
         }
         this.m_enabled = false;
         var _loc1_:int = 0;
         while(_loc1_ < this.m_limitAdventure.length)
         {
            _loc2_ = int(this.m_limitAdventure[_loc1_]);
            _loc3_ = AdventureModel.getInstance().getDataById(_loc2_);
            if(Boolean(_loc3_) && _loc3_.clearStatus)
            {
               this.m_enabled = true;
               break;
            }
            _loc1_++;
         }
         return this.m_enabled;
      }
      
      public function get enabled() : Boolean
      {
         return this.m_enabled;
      }
      
      public function get iGPOnly() : int
      {
         return this.m_iGPOnly;
      }
      
      public function get timeOver() : Boolean
      {
         return this.m_overdue == 2;
      }
      
      public function checkAddTeamList() : Boolean
      {
         return this.m_overdue == 0 && this.m_teamType > 0;
      }
      
      public function get teamType() : int
      {
         return this.m_teamType;
      }
      
      public function get iTimeLimitType() : int
      {
         return this.m_iTimeLimitType;
      }
      
      public function get iAdvenMatch() : int
      {
         return this.m_iAdvenMatch;
      }
      
      public function get ilimitZhuan() : int
      {
         return this.m_limitZhuan;
      }
      
      public function get ilimitBeast() : int
      {
         return this.m_LimitBeast;
      }
      
      public function get isShowGuide() : int
      {
         return this.m_mShowGuide;
      }
      
      public function get beastTipLv() : int
      {
         return this.m_beastTipLv;
      }
      
      public function get protectNum() : int
      {
         return this.m_protectNum;
      }
      
      public function get dateList() : Array
      {
         return this.m_dateList;
      }
   }
}

