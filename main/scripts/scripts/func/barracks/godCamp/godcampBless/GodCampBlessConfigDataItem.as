package func.barracks.godCamp.godcampBless
{
   import utils.StringUtil;
   
   public class GodCampBlessConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_blessType:int;
      
      private var m_blessLevel:int;
      
      private var m_effectDesc:String;
      
      private var m_needPower:int;
      
      private var m_effect:Array;
      
      private var m_levelUpRes:Array;
      
      public function GodCampBlessConfigDataItem(param1:*)
      {
         var _loc3_:int = 0;
         super();
         m_id = param1["Id"];
         m_blessType = param1["BlessType"];
         m_blessLevel = param1["BlessLevel"];
         m_effectDesc = param1["EffectDesc"];
         m_needPower = param1["NeedPower"];
         m_effect = StringUtil.extractStringToIntArray(param1["Effect"]);
         m_levelUpRes = [];
         var _loc2_:Array = StringUtil.extractStringToArrayArr(param1["LevelUpRes"]);
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            m_levelUpRes.push({
               "resId":_loc2_[_loc3_][0],
               "resNum":_loc2_[_loc3_][1]
            });
            _loc3_++;
         }
      }
      
      public function get levelUpRes() : Array
      {
         return m_levelUpRes;
      }
      
      public function get effect() : Array
      {
         return m_effect;
      }
      
      public function get needPower() : int
      {
         return m_needPower;
      }
      
      public function get effectDesc() : String
      {
         return m_effectDesc;
      }
      
      public function get blessLevel() : int
      {
         return m_blessLevel;
      }
      
      public function get blessType() : int
      {
         return m_blessType;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

