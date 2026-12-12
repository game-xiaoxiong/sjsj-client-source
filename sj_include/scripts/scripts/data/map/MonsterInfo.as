package data.map
{
   import data.GameData;
   import data.skill.SkillData;
   import utils.StringUtil;
   
   public class MonsterInfo
   {
      
      public var id:int;
      
      public var classId:int;
      
      public var name:String;
      
      public var bossType:int;
      
      public var title:String;
      
      public var filterType:int;
      
      public var appearTalk:String;
      
      public var atkTalk:String;
      
      public var idleTalk:String;
      
      public var dieTalk:String;
      
      public var avatarResource:int;
      
      public var staticDir:int;
      
      public var hasAppearAct:int;
      
      public var maxHpBar:int;
      
      public var appearTime:Array;
      
      public var noHurtTime:int;
      
      public var openPage:int;
      
      public var clientAI:Boolean;
      
      public var skillList:Array = [];
      
      public var skillDataList:Array = [];
      
      public var beClientAI:Boolean;
      
      public var bahaviacTreeName:String;
      
      public var hitHeight:int;
      
      public var monType:int;
      
      public var xRange:int;
      
      public var yRange:int;
      
      public var lastTime:Number;
      
      public var isEscape:int;
      
      public function MonsterInfo()
      {
         super();
      }
      
      public function initSkillData() : void
      {
         var _loc2_:SkillData = null;
         this.skillDataList = [];
         var _loc1_:int = 0;
         while(_loc1_ < this.skillList.length)
         {
            _loc2_ = GameData.g_skillAll.getSkill(this.skillList[_loc1_]);
            if(Boolean(_loc2_))
            {
               this.skillDataList.push(_loc2_.clone());
            }
            _loc1_++;
         }
         this.skillDataList.sort(this.compare);
      }
      
      private function compare(param1:SkillData, param2:SkillData) : int
      {
         if(param1.boxid == param2.boxid)
         {
            return param1.id - param2.id;
         }
         return param2.boxid - param1.boxid;
      }
      
      public function updateSkillDataCoolTime(param1:int) : void
      {
         var _loc3_:SkillData = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.skillDataList.length)
         {
            _loc3_ = this.skillDataList[_loc2_];
            if(_loc3_.id == param1)
            {
               _loc3_.coolTime = _loc3_.cool;
               break;
            }
            _loc2_++;
         }
      }
      
      public function refreshSkillCoolTime(param1:int) : void
      {
         var _loc2_:SkillData = null;
         for each(_loc2_ in this.skillDataList)
         {
            if(_loc2_.coolTime > 0)
            {
               _loc2_.coolTime -= param1;
               if(_loc2_.coolTime < 0)
               {
                  _loc2_.coolTime = 0;
               }
            }
         }
      }
      
      public function set appearEffect(param1:String) : void
      {
         var _loc3_:Array = null;
         if(!param1)
         {
            return;
         }
         var _loc2_:Array = StringUtil.extractStringToArrayInArray(param1);
         for each(_loc3_ in _loc2_)
         {
            switch(_loc3_[0])
            {
               case 1:
                  this.appearTime = [_loc3_[1],_loc3_[2]];
                  break;
               case 2:
                  this.noHurtTime = _loc3_[1];
            }
         }
      }
   }
}

