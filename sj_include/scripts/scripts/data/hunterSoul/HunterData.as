package data.hunterSoul
{
   import data.SoulAvatarData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import utils.StringUtil;
   
   public class HunterData extends SoulSlotData
   {
      
      public var palaceID:int;
      
      public var pageID:int;
      
      public var slotID:int;
      
      public var state:int;
      
      public var degree:int;
      
      public var sceneID:int;
      
      public var passID:int;
      
      public var level:int;
      
      public var avatar:SoulAvatarData;
      
      public var passRes:int;
      
      public var enable:Boolean;
      
      public var x:int;
      
      public var y:int;
      
      public var canChangeSoul:Boolean;
      
      public var rewardRule:String;
      
      private var m_soulTalk:String;
      
      private var m_openCondition:String;
      
      private var m_evalMap:Array = ["","F","F","C","B","A","S","SS"];
      
      public function HunterData()
      {
         super();
      }
      
      public function get soulTalk() : String
      {
         return this.m_soulTalk;
      }
      
      public function set soulTalk(param1:String) : void
      {
         this.m_soulTalk = param1;
      }
      
      public function getOpenCondition() : String
      {
         return this.m_openCondition;
      }
      
      public function set openCondition(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         if(itemId == 10010)
         {
            this.m_openCondition = " 远航寻找刘备，8月17日王者降临。";
            this.sceneID = 8888888;
            this.enable = false;
            return;
         }
         if(itemId == 10096)
         {
            this.m_openCondition = "参与【愚人节活动】，集齐100个吻开启草草马战魂模式";
            return;
         }
         if(param1.length == 0 || param1[0] == "")
         {
            this.m_openCondition = "";
            this.m_openCondition += "无";
         }
         else
         {
            this.m_openCondition = "";
            _loc2_ = 0;
            while(_loc2_ < param1.length)
            {
               _loc3_ = StringUtil.extractStringToArray(param1[_loc2_],",");
               if(_loc3_.length >= 2)
               {
                  switch(_loc3_[0])
                  {
                     case "1":
                        _loc4_ = int(_loc3_[1]);
                        _loc7_ = int(_loc3_[2]);
                        this.m_openCondition += "拥有" + _loc4_ + "级的武魂" + _loc7_ + "个";
                        break;
                     case "2":
                        _loc4_ = int(_loc3_[2]);
                        _loc5_ = int(_loc3_[1]);
                        _loc6_ = SoulModel.getInstance().getSoulNameByID(_loc5_);
                        this.m_openCondition += _loc6_ + "武魂达到" + _loc4_ + "级";
                        break;
                     case "3":
                        _loc7_ = int(_loc3_[1]);
                        this.m_openCondition += "战魂殿胜利次数" + _loc7_ + "次";
                        break;
                     case "4":
                        _loc5_ = int(_loc3_[1]);
                        _loc7_ = int(_loc3_[2]);
                        _loc6_ = SoulModel.getInstance().getSoulNameByID(_loc5_);
                        this.m_openCondition += "战胜" + _loc6_ + _loc7_ + "次";
                        break;
                     case "5":
                        _loc5_ = int(_loc3_[1]);
                        _loc7_ = int(_loc3_[2]);
                        _loc6_ = SoulModel.getInstance().getSoulNameByID(_loc5_);
                        this.m_openCondition += "战胜" + _loc6_ + "评价达到" + this.m_evalMap[_loc7_] + "以上";
                        break;
                     case "6":
                        this.m_openCondition += "";
                  }
                  this.m_openCondition += "<br>";
                  this.m_openCondition += "或者出战武魂达到" + this.level + "级";
               }
               _loc2_++;
            }
         }
      }
   }
}

