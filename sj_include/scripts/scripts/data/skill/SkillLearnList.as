package data.skill
{
   import flash.utils.Dictionary;
   
   public class SkillLearnList
   {
      
      public var m_dics:Dictionary = new Dictionary();
      
      public var m_careers:Dictionary = new Dictionary();
      
      public function SkillLearnList()
      {
         super();
      }
      
      public function addItem(param1:SkillLearnData) : void
      {
         var _loc2_:Dictionary = null;
         var _loc3_:Array = null;
         if(Boolean(this.m_careers[param1.careerID]))
         {
            _loc2_ = this.m_careers[param1.careerID] as Dictionary;
         }
         else
         {
            _loc2_ = new Dictionary();
            this.m_careers[param1.careerID] = _loc2_;
         }
         if(Boolean(_loc2_[param1.name]))
         {
            _loc3_ = _loc2_[param1.name] as Array;
         }
         else
         {
            _loc3_ = [];
            _loc2_[param1.name] = _loc3_;
         }
         _loc3_[param1.skillLevel] = param1;
         this.m_dics[param1.id] = param1;
      }
      
      public function getValues(param1:int) : Dictionary
      {
         return this.m_careers[param1] as Dictionary;
      }
      
      public function getItem(param1:int) : SkillLearnData
      {
         return this.m_dics[param1] as SkillLearnData;
      }
      
      public function findNextItem(param1:SkillLearnData) : SkillLearnData
      {
         var _loc2_:Dictionary = this.getValues(param1.careerID);
         if(!_loc2_)
         {
            return null;
         }
         var _loc3_:Array = _loc2_[param1.name] as Array;
         if(!_loc3_)
         {
            return null;
         }
         return _loc3_[param1.skillLevel + 1] as SkillLearnData;
      }
   }
}

