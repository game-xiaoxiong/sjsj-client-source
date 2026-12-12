package data.friendData
{
   import common.common_define;
   import data.PlayerData;
   import flash.utils.getTimer;
   
   public class FriendRoleData
   {
      
      public static const RELATION:Array = ["好友","师傅","徒弟","恋人","挚友","结拜"];
      
      private var m_id:int;
      
      private var m_rid:Number;
      
      private var m_classID:int;
      
      private var m_level:int;
      
      private var m_name:String;
      
      private var m_friendDegree:int;
      
      private var m_createTime:uint = 0;
      
      private var m_sex:int;
      
      private var m_online:int;
      
      private var m_vipLevel:int;
      
      private var m_vipState:int;
      
      private var m_line:int;
      
      private var m_sign:String;
      
      private var m_tor:int;
      
      private var m_flag:String;
      
      private var m_account:String;
      
      private var m_barracksType:int;
      
      private var m_ownTorch:int;
      
      private var m_relation:int;
      
      private var m_intimacy:int;
      
      private var m_campName:String = "";
      
      private var m_notes:String = "";
      
      public var isReturn:int;
      
      public var relationLv:int;
      
      public var masterOrApprentice:int;
      
      public var isNotGraduation:int;
      
      public var isNew:int;
      
      private var m_checkTime:int;
      
      private var m_checkStatus:int;
      
      public var helpStatus:int;
      
      public function FriendRoleData(param1:int = 0, param2:int = 0, param3:int = 0, param4:int = 0, param5:String = "", param6:int = 0, param7:int = 0, param8:String = "", param9:int = 0)
      {
         super();
         this.m_id = param1;
         this.m_rid = param2;
         this.m_classID = param3;
         this.m_level = param4;
         this.m_name = param5;
         this.m_friendDegree = param6;
         this.m_sex = param7;
         this.m_createTime = getTimer();
         this.m_account = param8;
         this.m_barracksType = param9;
      }
      
      public function getRelationDesc() : String
      {
         if(this.relation > 0)
         {
            if(this.masterOrApprentice > 0)
            {
               return RELATION[this.masterOrApprentice] + "&" + RELATION[this.relation];
            }
            return RELATION[this.relation];
         }
         return RELATION[this.masterOrApprentice];
      }
      
      public function getPlayerData() : PlayerData
      {
         var _loc1_:PlayerData = new PlayerData();
         _loc1_.classID = this.m_classID;
         _loc1_.level = this.m_level;
         _loc1_.name = this.m_name;
         _loc1_.id = this.m_id;
         _loc1_.rid = this.m_rid;
         _loc1_.sex = this.m_sex;
         _loc1_.account = this.m_account;
         _loc1_.vipStatus = this.m_vipState;
         _loc1_.vipLevel = this.m_vipLevel;
         _loc1_.online = this.m_online == 1;
         return _loc1_;
      }
      
      public function addReturnStr() : String
      {
         if(this.isReturn == 1)
         {
            return "(回归)";
         }
         return "";
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function set id(param1:int) : void
      {
         this.m_id = param1;
      }
      
      public function get sex() : int
      {
         return this.m_sex;
      }
      
      public function set sex(param1:int) : void
      {
         this.m_sex = param1;
      }
      
      public function set relation(param1:int) : void
      {
         var _loc2_:int = 0;
         if(this.m_relation > 0 && param1 == 0)
         {
            _loc2_ = 33;
         }
         this.m_relation = param1;
      }
      
      public function get relation() : int
      {
         return this.m_relation;
      }
      
      public function get intimacy() : int
      {
         return this.m_intimacy;
      }
      
      public function set intimacy(param1:int) : void
      {
         this.m_intimacy = param1;
      }
      
      public function get campName() : String
      {
         return this.m_campName;
      }
      
      public function set campName(param1:String) : void
      {
         this.m_campName = param1;
      }
      
      public function get notes() : String
      {
         return this.m_notes;
      }
      
      public function set notes(param1:String) : void
      {
         this.m_notes = param1;
      }
      
      public function get checkStatus() : int
      {
         return this.m_checkStatus;
      }
      
      public function set checkStatus(param1:int) : void
      {
         this.m_checkStatus = param1;
      }
      
      public function get checkTime() : int
      {
         return this.m_checkTime;
      }
      
      public function set checkTime(param1:int) : void
      {
         this.m_checkTime = param1;
      }
      
      public function get online() : int
      {
         return this.m_online;
      }
      
      public function set online(param1:int) : void
      {
         this.m_online = param1;
      }
      
      public function get rid() : Number
      {
         return this.m_rid;
      }
      
      public function set rid(param1:Number) : void
      {
         this.m_rid = param1;
      }
      
      public function get tor() : Number
      {
         return this.m_tor;
      }
      
      public function set tor(param1:Number) : void
      {
         this.m_tor = param1;
      }
      
      public function get flag() : String
      {
         return this.m_flag;
      }
      
      public function set flag(param1:String) : void
      {
         this.m_flag = param1;
      }
      
      public function get name() : String
      {
         return this.m_name;
      }
      
      public function set name(param1:String) : void
      {
         this.m_name = param1;
      }
      
      public function get classID() : int
      {
         return this.m_classID;
      }
      
      public function set classID(param1:int) : void
      {
         this.m_classID = param1;
      }
      
      public function get level() : int
      {
         return this.m_level;
      }
      
      public function set level(param1:int) : void
      {
         this.m_level = param1;
      }
      
      public function get friendDegree() : int
      {
         return this.m_friendDegree;
      }
      
      public function set friendDegree(param1:int) : void
      {
         this.m_friendDegree = param1;
      }
      
      public function get createTime() : uint
      {
         return this.m_createTime;
      }
      
      public function toString() : String
      {
         return "{id:" + this.id + ",rid:" + this.rid + ",name:" + this.name + ",classID:" + this.classID + ",level:" + this.level + "}";
      }
      
      public function get VIPLevel() : int
      {
         return this.m_vipLevel;
      }
      
      public function set VIPLevel(param1:int) : void
      {
         this.m_vipLevel = param1;
      }
      
      public function get VIPState() : int
      {
         return this.m_vipState;
      }
      
      public function set VIPState(param1:int) : void
      {
         this.m_vipState = param1;
      }
      
      public function get VIPWeight() : int
      {
         if(this.m_vipState == common_define.VIPS_OPEN)
         {
            return this.m_vipLevel;
         }
         return 0;
      }
      
      public function set line(param1:int) : void
      {
         this.m_line = param1;
      }
      
      public function get line() : int
      {
         return this.m_line;
      }
      
      public function set sign(param1:String) : void
      {
         this.m_sign = param1;
      }
      
      public function get sign() : String
      {
         return this.m_sign;
      }
      
      public function get account() : String
      {
         return this.m_account;
      }
      
      public function set account(param1:String) : void
      {
         this.m_account = param1;
      }
      
      public function get barracksType() : int
      {
         return this.m_barracksType;
      }
      
      public function set barracksType(param1:int) : void
      {
         this.m_barracksType = param1;
      }
      
      public function set ownTorch(param1:int) : void
      {
         this.m_ownTorch = param1;
      }
      
      public function get ownTorch() : int
      {
         return this.m_ownTorch;
      }
   }
}

