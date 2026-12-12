package data.tanabata
{
   import common.DefineIk;
   import data.GameData;
   import data.propData.PropBaseData;
   import utils.StringUtil;
   
   public class TanabataExchangData
   {
      
      public var ruleId:int;
      
      public var desc:String;
      
      public var fromItemList:Array;
      
      public var sex:int;
      
      public var enabled:Boolean;
      
      public var rewardId:int;
      
      public function TanabataExchangData()
      {
         super();
      }
      
      public function readData(param1:Object) : void
      {
         this.ruleId = int(param1.RuleId);
         this.desc = param1.Desc;
         this.fromItemList = this.getMagpieList(param1.FromItemList);
         this.sex = param1.Sex;
         this.rewardId = int(param1.RewardId);
      }
      
      private function getPropList(param1:String) : Array
      {
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:PropBaseData = null;
         var _loc6_:int = 0;
         var _loc2_:Array = StringUtil.extractStringToArray(param1,";");
         _loc4_ = new Array();
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc3_ = StringUtil.extractStringToArray(_loc2_[_loc6_]);
            _loc5_ = GameData.g_propList.getProp(_loc3_[0]);
            _loc5_.curHeapNum = _loc3_[1];
            if(_loc5_.ItemKind2 == DefineIk.IK2_SOUL)
            {
               _loc5_.getDefaultSkill();
               _loc5_.soulBallLv = 1;
            }
            _loc4_.push(_loc5_);
            _loc6_++;
         }
         return _loc4_;
      }
      
      private function getMagpieList(param1:String) : Array
      {
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:Array = StringUtil.extractStringToArray(param1,";");
         _loc4_ = new Array();
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = StringUtil.extractStringToArray(_loc2_[_loc5_]);
            _loc4_.push(_loc3_);
            _loc5_++;
         }
         return _loc4_;
      }
      
      private function getMagpieStyle(param1:int) : int
      {
         switch(param1)
         {
            case 30001:
               return 1;
            case 30002:
               return 2;
            case 30003:
               return 3;
            case 30004:
               return 4;
            case 30005:
               return 5;
            case 30006:
               return 6;
            case 30007:
               return 7;
            default:
               return 1;
         }
      }
   }
}

