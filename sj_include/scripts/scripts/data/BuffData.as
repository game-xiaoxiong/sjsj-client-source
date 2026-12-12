package data
{
   import cfg.staticCFG;
   
   public class BuffData
   {
      
      public static const CLEAR_SWITCH_MAP:int = 2;
      
      public static const CLEAR_ENTER_COMPETE:int = 3;
      
      public static const CLEAR_ENTER_PASS:int = 4;
      
      public static const CLEAR_BE_ATTACK:int = 5;
      
      public var id:uint;
      
      public var name:String;
      
      public var icon:String;
      
      public var desc:String;
      
      public var bigIcon:String;
      
      public var buffTitle:String;
      
      public var buffLvl:int;
      
      public var interval:int;
      
      public var type:int;
      
      public var stroke:int;
      
      public var color:uint;
      
      public var effectact:int;
      
      public var hurtEffectAct:int;
      
      public var actId:int;
      
      public var effectRoleID:int;
      
      public var senderId:int;
      
      public var effectPropertyID:int;
      
      public var effectValue:int;
      
      public var place:int;
      
      public var layout:int;
      
      public var scope:int;
      
      public var groupArr:Array;
      
      public var group:uint;
      
      public var time:int;
      
      public var changeValue:int;
      
      public var totalTimeMonster:int;
      
      public var totalTimePlayer:int;
      
      public var objNameTop:int = -1;
      
      public var changeJumpToSkill:Array;
      
      public var delayEvent:Array;
      
      public var skinId:int;
      
      public var buff27Color:Array;
      
      public var valuesForMonster:Array;
      
      public var valuesForPlayer:Array;
      
      public var check:Array;
      
      public var skinEffectId:Array;
      
      public function BuffData()
      {
         super();
      }
      
      public function get totalTime() : int
      {
         if(this.effectRoleID > 0)
         {
            return this.totalTimePlayer;
         }
         return this.totalTimeMonster;
      }
      
      public function get values() : Array
      {
         if(this.effectRoleID > 0)
         {
            if(staticCFG.isPking())
            {
               return this.valuesForPlayer;
            }
         }
         return this.valuesForMonster;
      }
      
      public function getSkinEffectId(param1:int) : int
      {
         var _loc2_:int = 0;
         if(Boolean(this.skinEffectId) && this.skinEffectId.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < this.skinEffectId.length)
            {
               if(this.skinEffectId[_loc2_][0] == param1)
               {
                  return this.skinEffectId[_loc2_][1];
               }
               _loc2_++;
            }
         }
         return 0;
      }
      
      public function clone() : BuffData
      {
         var _loc1_:BuffData = new BuffData();
         _loc1_.id = this.id;
         _loc1_.name = this.name;
         _loc1_.icon = this.icon;
         _loc1_.bigIcon = this.bigIcon;
         _loc1_.buffTitle = this.buffTitle;
         _loc1_.desc = this.desc;
         _loc1_.buffLvl = this.buffLvl;
         _loc1_.interval = this.interval;
         _loc1_.type = this.type;
         _loc1_.stroke = this.stroke;
         _loc1_.color = this.color;
         _loc1_.totalTimeMonster = this.totalTimeMonster;
         _loc1_.totalTimePlayer = this.totalTimePlayer;
         _loc1_.valuesForMonster = this.valuesForMonster;
         _loc1_.valuesForPlayer = this.valuesForPlayer;
         _loc1_.effectact = this.effectact;
         _loc1_.hurtEffectAct = this.hurtEffectAct;
         _loc1_.actId = this.actId;
         _loc1_.skinEffectId = this.skinEffectId;
         _loc1_.place = this.place;
         _loc1_.layout = this.layout;
         _loc1_.scope = this.scope;
         _loc1_.groupArr = this.groupArr;
         _loc1_.group = this.group;
         _loc1_.check = this.check;
         _loc1_.objNameTop = this.objNameTop;
         _loc1_.changeJumpToSkill = this.changeJumpToSkill;
         _loc1_.delayEvent = this.delayEvent;
         _loc1_.buff27Color = this.buff27Color;
         return _loc1_;
      }
   }
}

