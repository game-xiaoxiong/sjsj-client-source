package utils
{
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soulAttrCalculater.OperateUnit;
   
   public class ConfigUtil
   {
      
      public function ConfigUtil()
      {
         super();
      }
      
      public static function readConfigRewardVec(param1:String) : Vector.<PropBaseData>
      {
         var _loc2_:Array = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc6_:PropBaseData = null;
         var _loc3_:Vector.<PropBaseData> = new Vector.<PropBaseData>();
         _loc2_ = StringUtil.extractStringToArray(param1.toString(),";");
         for each(_loc4_ in _loc2_)
         {
            _loc5_ = StringUtil.extractStringToIntArray(_loc4_);
            _loc6_ = GameData.g_propList.getProp(_loc5_[0]);
            if(Boolean(_loc6_))
            {
               _loc6_.curHeapNum = _loc5_[1];
               _loc3_.push(_loc6_);
            }
         }
         return _loc3_;
      }
      
      public static function analyseAttrOperate(param1:String) : Vector.<OperateUnit>
      {
         var _loc2_:Vector.<OperateUnit> = new Vector.<OperateUnit>();
         var _loc3_:Array = StringUtil.extractStringToArray(param1,";");
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_.push(new OperateUnit(_loc3_[_loc4_]));
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function analyseSubAttrOperate(param1:String) : OperateUnit
      {
         return new OperateUnit(param1);
      }
      
      public static function calAtk(param1:OperateUnit) : int
      {
         return param1.atk;
      }
      
      public static function calHit(param1:OperateUnit) : int
      {
         return param1.hit;
      }
      
      public static function calCrit(param1:OperateUnit) : int
      {
         return param1.crit;
      }
   }
}

