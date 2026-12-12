package control.compete
{
   import cfg.Global;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class CompeteChannelData
   {
      
      public static const PKKING_TYPE:int = 1;
      
      public static const NORMAL_TYPE:int = 0;
      
      private var m_channel:int;
      
      private var m_minLevel:int;
      
      private var m_maxLevel:int;
      
      private var m_maxSoulLevel:int;
      
      private var m_type:int;
      
      private var m_channelInfo:String;
      
      private var m_dayLimit:Array;
      
      private var m_timeLimit:Array;
      
      private var m_soulLevelLimit:Array;
      
      private var m_soulsAllowArr:Array;
      
      private var m_isPKKing:Boolean;
      
      private var m_arrParams:Array;
      
      private var m_maxAudienceNum:int;
      
      private var m_useBeastSkill:Boolean;
      
      private var PPKCfgList:Object;
      
      public function CompeteChannelData(param1:Object)
      {
         var _loc6_:Array = null;
         var _loc8_:Array = null;
         super();
         this.m_channel = param1.ChannelId;
         var _loc5_:String = param1.ReqLv;
         var _loc9_:Array = _loc5_.split(",");
         this.m_minLevel = int(_loc9_[0]);
         this.m_maxLevel = int(_loc9_[1]);
         this.m_channelInfo = param1.ChannelInfo;
         this.m_type = param1.Type;
         this.m_maxAudienceNum = param1.SpectateCount;
         this.m_useBeastSkill = int(param1.UseBeastSkill) == 1;
         m_timeLimit = [];
         this.m_isPKKing = int(param1["PKKingType"]) == 1;
         if(m_isPKKing)
         {
            m_soulsAllowArr = getChannelCFG(m_channel);
         }
         else
         {
            m_soulsAllowArr = _loc6_ = StringUtil.extractStringToIntArray(param1["AllowSouls"]);
         }
         var _loc3_:String = param1["TimeLimit"];
         var _loc4_:Array = _loc3_.split(";");
         for each(var _loc7_:String in _loc4_)
         {
            if(_loc7_ != "")
            {
               _loc8_ = _loc7_.split(",");
               m_timeLimit.push([int(_loc8_[0]),int(_loc8_[1]),int(_loc8_[2]),int(_loc8_[3])]);
            }
         }
         m_dayLimit = StringUtil.extractStringToIntArray(param1["OpenWeekDay"]);
         var _loc2_:Array = String(param1["ReqSoulLv"]).split(",");
         m_soulLevelLimit = [int(_loc2_[0]),int(_loc2_[1])];
         m_maxSoulLevel = int(_loc2_[1]);
         m_arrParams = StringUtil.extractStringToIntArray(param1["Params"]);
      }
      
      public function get useBeastSkill() : Boolean
      {
         return this.m_useBeastSkill;
      }
      
      public function get maxAudienceNum() : int
      {
         return m_maxAudienceNum;
      }
      
      public function get isPKKing() : Boolean
      {
         return m_isPKKing;
      }
      
      public function get maxSoulLevel() : int
      {
         return m_maxSoulLevel;
      }
      
      public function set maxSoulLevel(param1:int) : void
      {
         m_maxSoulLevel = param1;
      }
      
      public function get soulsAllowArr() : Array
      {
         return m_soulsAllowArr;
      }
      
      public function set soulsAllowArr(param1:Array) : void
      {
         m_soulsAllowArr = param1;
      }
      
      public function get minLevel() : int
      {
         return this.m_minLevel;
      }
      
      public function get maxLevel() : int
      {
         return this.m_maxLevel;
      }
      
      public function get channel() : int
      {
         return this.m_channel;
      }
      
      public function get channelInfo() : String
      {
         return this.m_channelInfo;
      }
      
      public function get type() : int
      {
         return m_type;
      }
      
      public function checkIsOpen() : Boolean
      {
         var _loc1_:Date = DateManage.getInstance().getCheckedTime();
         if(m_dayLimit && m_dayLimit.indexOf(_loc1_.dayUTC) == -1)
         {
            return false;
         }
         var _loc3_:int = _loc1_.hoursUTC;
         var _loc4_:int = _loc1_.minutesUTC;
         if(!m_timeLimit || m_timeLimit.length == 0)
         {
            return true;
         }
         for each(var _loc2_:Array in m_timeLimit)
         {
            if(this.isInTime(_loc3_,_loc4_,_loc2_))
            {
               return true;
            }
         }
         return false;
      }
      
      private function isInTime(param1:int, param2:int, param3:Array) : Boolean
      {
         if(param1 > param3[0] || param1 == param3[0] && param2 >= param3[1])
         {
            if(param1 < param3[2] || param1 == param3[2] && param2 < param3[3])
            {
               return true;
            }
         }
         return false;
      }
      
      public function checkSoulLevel(param1:int) : Boolean
      {
         if(param1 < this.m_soulLevelLimit[0] || param1 > this.m_soulLevelLimit[1])
         {
            return false;
         }
         return true;
      }
      
      public function getSoulLevelDesc() : String
      {
         return "你需要出战等级为 " + m_soulLevelLimit[0] + "-" + m_soulLevelLimit[1] + " 的武魂才能开始游戏";
      }
      
      public function get arrParams() : Array
      {
         return m_arrParams;
      }
      
      public function initPPK() : void
      {
         PPKCfgList = Global.g_ResourcesManager.getResXMLObject("propChannelPKKing");
      }
      
      public function getChannelCFG(param1:int) : Array
      {
         var _loc3_:Object = null;
         var _loc4_:* = null;
         if(!PPKCfgList)
         {
            initPPK();
         }
         var _loc6_:Date = DateManage.getInstance().getCheckedTime();
         var _loc2_:int = _loc6_.monthUTC + 1;
         var _loc5_:String = _loc6_.fullYearUTC + getMonthString(_loc6_.monthUTC + 1);
         for each(_loc3_ in PPKCfgList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               if(_loc5_ == _loc3_["Month"])
               {
                  if(param1 == _loc3_["ChannelId"])
                  {
                     return StringUtil.extractStringToIntArray(_loc3_["AllowSouls"]);
                  }
               }
            }
         }
         return null;
      }
      
      private function getMonthString(param1:int) : String
      {
         if(param1 < 10)
         {
            return "0" + param1;
         }
         return param1.toString();
      }
   }
}

