package func.chuochuowo.newChuoChuo.data
{
   import flash.utils.Dictionary;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoModule;
   
   public class ChuoChuoExchangeCondition
   {
      
      private static const RULE_SAME:int = 2;
      
      private static const RULE_ANY:int = 1;
      
      private static const RULE_DIFF:int = 3;
      
      private var m_avatarNum:int;
      
      private var m_allowGroup:Array = [];
      
      private var m_rule:int;
      
      public function ChuoChuoExchangeCondition(param1:int, param2:int, param3:Array)
      {
         super();
         m_rule = param1;
         m_avatarNum = param2;
         m_allowGroup = param3;
      }
      
      public function get allowGroup() : Array
      {
         return m_allowGroup;
      }
      
      public function get avatarNum() : int
      {
         return m_avatarNum;
      }
      
      public function checkIsMatch(param1:Array) : Boolean
      {
         if(param1.length != m_avatarNum)
         {
            return false;
         }
         if(!checkNumEnable(param1))
         {
            return false;
         }
         if(!checkAllowEnable(param1))
         {
            return false;
         }
         switch(m_rule - 1)
         {
            case 0:
               return checkByRuleAny(param1);
            case 1:
               return checkByRuleSame(param1);
            case 2:
               return checkByRuleDiff(param1);
            default:
               return false;
         }
      }
      
      private function checkAllowEnable(param1:Array) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            if(m_allowGroup.indexOf(param1[_loc2_]) == -1)
            {
               return false;
            }
            _loc2_++;
         }
         return true;
      }
      
      private function checkByRuleDiff(param1:Array) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = _loc3_ + 1;
            while(_loc2_ < param1.length)
            {
               if(param1[_loc3_] == param1[_loc2_])
               {
                  return false;
               }
               _loc2_++;
            }
            _loc3_++;
         }
         return true;
      }
      
      public function checkNumEnable(param1:Array) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:Dictionary = new Dictionary();
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(_loc4_[param1[_loc3_]])
            {
               _loc4_[param1[_loc3_]]++;
            }
            else
            {
               _loc4_[param1[_loc3_]] = 1;
            }
            _loc3_++;
         }
         for(var _loc2_ in _loc4_)
         {
            if(_loc4_[_loc2_] > ChuoChuoWoModule.getInstance().getAvatarNum(_loc2_) + ChuoChuoWoModule.getInstance().discountCount)
            {
               return false;
            }
         }
         return true;
      }
      
      private function checkByRuleAny(param1:Array) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:int = int(param1.length);
         if(param1.length != m_avatarNum)
         {
            return false;
         }
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            if(m_allowGroup.indexOf(param1[_loc2_]) == -1)
            {
               return false;
            }
            _loc2_++;
         }
         return true;
      }
      
      private function checkByRuleSame(param1:Array) : Boolean
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = int(param1.length);
         if(param1.length != m_avatarNum)
         {
            return false;
         }
         var _loc2_:int = int(param1[0]);
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc5_ = int(param1[_loc3_]);
            if(m_allowGroup.indexOf(_loc5_) == -1)
            {
               return false;
            }
            if(_loc5_ != _loc2_)
            {
               return false;
            }
            _loc3_++;
         }
         return true;
      }
   }
}

