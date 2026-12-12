package func.orbment.skill
{
   import data.GameData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import func.newOrbment.NewOrbmentControl;
   import func.orbment.OrbmentModule;
   
   public class OneOrbmentSkill
   {
      
      private var m_id:int;
      
      private var m_color:int;
      
      private var m_attrList:Array;
      
      private var m_totalAttr:int;
      
      private var m_describe:String;
      
      private var m_lvl:int;
      
      private var m_awakeSkillId:int;
      
      private var m_seniorSkill:int;
      
      private var m_bestLine:Array;
      
      private var m_canLearn:Boolean;
      
      public function OneOrbmentSkill(param1:Object)
      {
         var _loc6_:String = null;
         var _loc8_:Array = null;
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         super();
         this.m_id = param1.SkillID;
         this.m_color = param1.Color;
         m_describe = param1.Describe;
         this.m_awakeSkillId = param1.AwakeSkillId;
         this.m_seniorSkill = param1.SeniorSkill;
         var _loc3_:SkillData = GameData.g_skillAll.getSkill(this.m_id);
         var _loc5_:String = "";
         this.m_attrList = [];
         var _loc4_:Array = String(param1.AttrList).split(";");
         for each(_loc6_ in _loc4_)
         {
            _loc8_ = _loc6_.split(",");
            if(_loc8_)
            {
               _loc7_ = int(_loc8_[0]);
               _loc2_ = int(_loc8_[1]);
               this.m_attrList[_loc7_] = _loc2_;
               if(OrbmentModule.STONE_LIMIT_NAME[_loc7_])
               {
                  _loc5_ += OrbmentModule.STONE_LIMIT_NAME[_loc7_] + "x" + _loc2_ + "  ";
               }
               else
               {
                  trace("读取星魂技能，_type为:",_loc7_);
               }
               m_totalAttr += _loc2_;
            }
         }
         if(_loc3_)
         {
            _loc3_.orbmentDescribe = _loc5_;
            this.m_lvl = _loc3_.level;
         }
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function get color() : int
      {
         return this.m_color;
      }
      
      public function get attrList() : Array
      {
         return this.m_attrList;
      }
      
      public function get totalAttr() : int
      {
         return this.m_totalAttr;
      }
      
      public function get awakeSkillId() : int
      {
         return this.m_awakeSkillId;
      }
      
      public function get describe() : String
      {
         return this.m_describe;
      }
      
      public function get bestLine() : Array
      {
         return m_bestLine;
      }
      
      public function get canLearn() : Boolean
      {
         return m_canLearn;
      }
      
      public function checkCanLearn(param1:Array) : Boolean
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc9_:SoulSlotData = null;
         var _loc5_:Array = null;
         var _loc7_:int = 0;
         var _loc6_:int = -100000;
         m_bestLine = null;
         for each(_loc2_ in param1)
         {
            _loc4_ = 0;
            _loc8_ = 1;
            while(_loc8_ <= 14)
            {
               _loc3_ = int(_loc2_[_loc8_]) - m_attrList[_loc8_];
               if(_loc3_ < 0)
               {
                  _loc4_ += _loc3_;
               }
               _loc8_++;
            }
            if(_loc4_ > _loc6_)
            {
               _loc6_ = _loc4_;
               m_bestLine = _loc2_;
            }
         }
         if(_loc6_ == 0)
         {
            m_canLearn = true;
            _loc9_ = SoulModel.getInstance().getSoul(NewOrbmentControl.getInstance().panelData.slotId);
            _loc5_ = _loc9_.ball.awakeSkillIdList;
            if(NewOrbmentControl.getInstance().getIfAwakeSkillById(this.m_id))
            {
               m_canLearn = false;
               _loc7_ = 0;
               while(_loc7_ < _loc5_.length)
               {
                  if(this.m_id == _loc5_[_loc7_])
                  {
                     m_canLearn = true;
                  }
                  _loc7_++;
               }
            }
         }
         else
         {
            m_canLearn = false;
         }
         return m_canLearn;
      }
      
      public function getSortIndex() : int
      {
         var _loc3_:int = 0;
         var _loc1_:int = 100;
         if(this.id == OrbmentModule.getInstance().currentEquipSkill)
         {
            return 1;
         }
         var _loc4_:SoulSlotData = SoulModel.getInstance().getSoul(NewOrbmentControl.getInstance().panelData.slotId);
         var _loc2_:Array = _loc4_.ball.awakeSkillIdList;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(this.awakeSkillId == _loc2_[_loc3_])
            {
               if(this.checkCanLearn(_loc4_.ball.lineCountArr))
               {
                  _loc1_ = this.getIndex(1);
               }
               else
               {
                  _loc1_ = this.getIndex(2);
               }
               return _loc1_ * 10 - this.m_lvl;
            }
            _loc3_++;
         }
         if(this.checkCanLearn(_loc4_.ball.lineCountArr))
         {
            if(NewOrbmentControl.getInstance().getCanAwakeSkillIdById(this.id))
            {
               _loc1_ = this.getIndex(3);
            }
            else
            {
               _loc1_ = this.getIndex(4);
            }
            return _loc1_ * 10 - this.m_lvl;
         }
         _loc1_ = this.getIndex(5);
         return _loc1_ * 10 - this.m_lvl;
      }
      
      private function getIndex(param1:int) : int
      {
         if(this.m_seniorSkill == 1)
         {
            return param1 * 2;
         }
         return param1 * 2 + 1;
      }
   }
}

