package func.kingdom.protocal
{
   import control.room.RoomControl;
   import data.GameData;
   import flash.utils.ByteArray;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.WallBuildingData;
   import func.kingdom.kingdomAttack.KingdomAttackControl;
   import func.kingdom.kingdomAttack.KingdomAttackReportData;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class KingdomWallCallback
   {
      
      public function KingdomWallCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30496,onRetST_UNIFY_EXPEDITION_SET_WALL_SOUL);
         Gateway.register(30498,onRetST_UNIFY_EXPEDITION_BUY_WALL_SOLDIER);
         Gateway.register(30500,onRetST_UNIFY_EXPEDITION_EQUIP_WALL_SOLDIER);
         Gateway.register(30494,receive_unify_expedition_data);
         Gateway.register(30509,receive_unify_expedition_match_data);
      }
      
      private static function receive_unify_expedition_match_data(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         receive_sub_expedition_data(param1,_loc2_);
         KingdomAttackControl.getInstance().curWallData = KingdomDataControl.getInstance().getBuildingData_type_pid(6,_loc2_) as WallBuildingData;
         if(_loc2_ == GameData.me.id || KingdomAttackControl.getInstance().curWallData.isRevenge == 1)
         {
            RoomControl.getInstance().requestAccessToOnePass(117501);
         }
         else if(_loc2_ != GameData.me.id)
         {
            KingdomAttackControl.getInstance().update();
         }
      }
      
      public static function receive_unify_report(param1:ByteArray, param2:int) : void
      {
         var _loc6_:int = 0;
         var _loc15_:int = 0;
         var _loc9_:String = null;
         var _loc13_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc11_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:KingdomAttackReportData = null;
         var _loc14_:WallBuildingData = KingdomDataControl.getInstance().getBuildingData_type_pid(6,param2) as WallBuildingData;
         _loc14_.reportArr = [];
         _loc14_.hasReward = false;
         var _loc12_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc6_ = 0;
         while(_loc6_ < _loc12_)
         {
            _loc15_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc9_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc13_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc11_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc10_ = new KingdomAttackReportData(_loc15_,_loc9_,_loc7_,_loc5_,_loc11_,_loc3_,_loc13_,_loc4_,_loc8_);
            if(_loc3_ == 0 && _loc7_ == 0)
            {
               _loc14_.hasReward = true;
            }
            _loc14_.reportArr[_loc12_ - _loc6_ - 1] = _loc10_;
            _loc6_++;
         }
      }
      
      private static function receive_unify_expedition_data(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         receive_sub_expedition_data(param1,_loc2_);
         receive_unify_report(param1,_loc2_);
         if(_loc2_ == GameData.me.id)
         {
            KingdomModule.getInstance().update(6);
         }
      }
      
      public static function receive_sub_expedition_data(param1:ByteArray, param2:int) : int
      {
         var _loc7_:int = 0;
         var _loc16_:int = 0;
         var _loc21_:int = 0;
         var _loc9_:int = 0;
         var _loc17_:int = 0;
         var _loc6_:int = 0;
         var _loc19_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc11_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc13_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         readWeaponGhost(param1);
         var _loc18_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc22_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc23_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc14_:Array = [];
         _loc9_ = 0;
         while(_loc9_ < _loc7_)
         {
            _loc16_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc21_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc14_[_loc16_ - 1] = _loc21_;
            _loc9_++;
         }
         var _loc12_:Array = [];
         _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc9_ = 0;
         while(_loc9_ < _loc7_)
         {
            _loc17_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc12_[_loc17_ - 1] = _loc6_;
            _loc9_++;
         }
         var _loc15_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc24_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc20_:WallBuildingData = KingdomDataControl.getInstance().getBuildingData_type_pid(6,_loc18_) as WallBuildingData;
         if(_loc20_)
         {
            _loc20_.receiveExpiditionData(_loc11_,_loc14_,_loc12_,_loc15_,_loc19_,_loc18_,_loc8_,_loc22_,_loc4_,_loc23_,_loc24_);
         }
         if(param2 == GameData.me.id)
         {
            if(_loc18_ != param2 || _loc22_ == "" || GameData.me.country != 0 && _loc23_ == 0)
            {
               KingdomModule.getInstance().requestUpdatePlayerInfo();
            }
         }
         return _loc18_;
      }
      
      private static function readWeaponGhost(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         if(_loc2_ == 0)
         {
            return;
         }
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc8_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc6_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc5_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc7_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc4_++;
         }
      }
      
      private static function onRetST_UNIFY_EXPEDITION_SET_WALL_SOUL(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -5)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("设置失败");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("武魂不正确");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未加入国家联盟");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("未加入国家联盟");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("城池还没有创建");
         }
      }
      
      private static function onRetST_UNIFY_EXPEDITION_BUY_WALL_SOLDIER(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -3)
         {
            case 0:
               PromptControl.getInstance().debugText("铜币不够");
               break;
            case 1:
               PromptControl.getInstance().debugText("士兵类型不正确");
               break;
            case 2:
               PromptControl.getInstance().debugText("城池数据没有创建");
         }
      }
      
      private static function onRetST_UNIFY_EXPEDITION_EQUIP_WALL_SOLDIER(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -3)
         {
            case 0:
               PromptControl.getInstance().debugText("的地方");
               break;
            case 1:
               PromptControl.getInstance().debugText("士兵类型不正确");
               break;
            case 2:
               PromptControl.getInstance().debugText("城池数据没有创建");
         }
      }
   }
}

