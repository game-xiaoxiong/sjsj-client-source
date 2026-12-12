package data.soul
{
   import utils.StringUtil;
   
   public class AbilityData
   {
      
      private var m_id:int;
      
      private var m_abilitys:Array;
      
      private var m_buffEffect:Array;
      
      private var m_hitEffect:Array;
      
      private var m_expArr:Array;
      
      private var m_iconName:String;
      
      private var m_abilityName:String;
      
      public function AbilityData(param1:Object = null)
      {
         super();
         if(Boolean(param1))
         {
            this.m_id = param1.AbilityId;
            this.m_abilitys = this.readAbilitys(param1);
            this.m_buffEffect = StringUtil.extractStringToArray(param1.BuffEffect);
            this.m_hitEffect = StringUtil.extractStringToArray(param1.HitEffect);
            this.m_expArr = StringUtil.extractStringToArray(param1.Exp);
            this.m_iconName = param1.IconName;
            this.m_abilityName = param1.AbilityName;
         }
         else
         {
            this.m_id = 0;
            this.m_abilityName = "未解放";
            this.m_iconName = "icon_hunlijiefang_fengyin";
         }
      }
      
      public function get abilityName() : String
      {
         return this.m_abilityName;
      }
      
      public function get iconName() : String
      {
         return this.m_iconName;
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function get abilitys() : Array
      {
         return this.m_abilitys;
      }
      
      public function get buffEffect() : Array
      {
         return this.m_buffEffect;
      }
      
      public function get expArr() : Array
      {
         return this.m_expArr;
      }
      
      public function get hitEffect() : Array
      {
         return this.m_hitEffect;
      }
      
      private function readAbilitys(param1:Object) : Array
      {
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:Array = new Array();
         var _loc3_:Array = StringUtil.extractStringToArray(param1.Abilitys);
         var _loc4_:Array = StringUtil.extractStringToArray(param1.Value,";");
         _loc2_.length = 12;
         var _loc8_:int = 0;
         while(_loc8_ < _loc4_.length)
         {
            _loc5_ = StringUtil.extractStringToArray(_loc4_[_loc8_]);
            _loc6_ = [0,0,0,0,0,0,0,0,0];
            _loc9_ = 0;
            while(_loc9_ < _loc3_.length)
            {
               _loc7_ = int(_loc3_[_loc9_]);
               _loc6_[_loc7_] = int(_loc5_[_loc9_]);
               _loc9_++;
            }
            _loc2_[_loc8_] = _loc6_;
            _loc8_++;
         }
         return _loc2_;
      }
   }
}

