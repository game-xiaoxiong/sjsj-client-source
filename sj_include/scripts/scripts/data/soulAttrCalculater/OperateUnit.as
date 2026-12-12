package data.soulAttrCalculater
{
   import flash.utils.Dictionary;
   import utils.StringUtil;
   
   public class OperateUnit
   {
      
      public static const ATTR_START:int = 0;
      
      public static const MAX_HP:int = 0;
      
      public static const MAX_MP:int = 1;
      
      public static const ATK:int = 2;
      
      public static const DEF:int = 3;
      
      public static const CRITICAL:int = 4;
      
      public static const PARRY:int = 5;
      
      public static const TEN:int = 6;
      
      public static const HIT:int = 7;
      
      public static const ATTR_END:int = 7;
      
      public static const OP_ADD:int = 0;
      
      public static const OP_MUL:int = 1;
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_op:int;
      
      private var m_attr:int;
      
      private var m_value:int;
      
      private var m_atk:int;
      
      private var m_crit:int;
      
      private var m_hit:int;
      
      private var m_arr:Array;
      
      public function OperateUnit(param1:String)
      {
         super();
         var _loc2_:Array = StringUtil.extractStringToArray(param1,",");
         this.m_arr = _loc2_;
         if(_loc2_[0] == "ADD")
         {
            this.m_op = OP_ADD;
            this.m_attr = this.getAttrIdx(_loc2_[1]);
            this.m_value = int(_loc2_[2]);
         }
         else if(_loc2_[0] == "MUL")
         {
            this.m_op = OP_MUL;
            this.m_attr = this.getAttrIdx(_loc2_[1]);
            this.m_value = int(_loc2_[2]);
         }
         this.m_dic[this.m_attr] = this.m_value;
      }
      
      public function get hit() : int
      {
         return this.m_hit;
      }
      
      public function get crit() : int
      {
         return this.m_crit;
      }
      
      public function get atk() : int
      {
         return this.m_atk;
      }
      
      public function get dic() : Dictionary
      {
         return this.m_dic;
      }
      
      private function getAttrIdx(param1:String) : int
      {
         var _loc2_:int = MAX_HP;
         switch(param1)
         {
            case "MAX_HP":
               _loc2_ = MAX_HP;
               break;
            case "MAX_MP":
               _loc2_ = MAX_MP;
               break;
            case "ATK":
               _loc2_ = ATK;
               this.m_atk = this.m_arr[2];
               break;
            case "DEF":
               _loc2_ = DEF;
               break;
            case "CRITICAL":
               _loc2_ = CRITICAL;
               this.m_crit = this.m_arr[2];
               break;
            case "PARRY":
               _loc2_ = PARRY;
               break;
            case "TEN":
               _loc2_ = TEN;
               break;
            case "HIT":
               _loc2_ = HIT;
               this.m_hit = this.m_arr[2];
         }
         return _loc2_;
      }
      
      public function get value() : int
      {
         return this.m_value;
      }
      
      public function set value(param1:int) : void
      {
         this.m_value = param1;
      }
      
      public function get attr() : int
      {
         return this.m_attr;
      }
      
      public function set attr(param1:int) : void
      {
         this.m_attr = param1;
      }
      
      public function get op() : int
      {
         return this.m_op;
      }
      
      public function set op(param1:int) : void
      {
         this.m_op = param1;
      }
   }
}

