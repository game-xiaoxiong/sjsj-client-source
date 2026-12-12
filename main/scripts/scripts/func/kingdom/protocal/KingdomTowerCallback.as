package func.kingdom.protocal
{
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.TowerBuildingData;
   import net.Gateway;
   import utils.ByteArrayUtilsForRead;
   
   public class KingdomTowerCallback
   {
      
      public function KingdomTowerCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30513,revceive_unify_sub_tower_data);
      }
      
      private static function revceive_unify_sub_tower_data(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         revceive_sub_tower_data(param1,_loc2_);
      }
      
      public static function revceive_sub_tower_data(param1:ByteArray, param2:int) : int
      {
         var _loc6_:int = 0;
         var _loc4_:String = null;
         var _loc8_:int = 0;
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc12_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc13_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc11_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc10_:Dictionary = new Dictionary();
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc4_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc10_[_loc4_] = _loc8_;
            _loc6_++;
         }
         var _loc14_:TowerBuildingData = KingdomDataControl.getInstance().getBuildingData_type_pid(7,param2) as TowerBuildingData;
         _loc14_.receiveTowerData(_loc7_,_loc12_,_loc9_,_loc13_,_loc11_,_loc10_,_loc3_);
         KingdomModule.getInstance().update(7);
         return _loc13_;
      }
   }
}

