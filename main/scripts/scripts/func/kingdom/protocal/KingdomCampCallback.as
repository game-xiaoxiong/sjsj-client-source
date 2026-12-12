package func.kingdom.protocal
{
   import flash.utils.ByteArray;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.CampBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class KingdomCampCallback
   {
      
      public function KingdomCampCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1833,receive_barrack_train_data);
         Gateway.register(1835,onRetST_BARRACK_TRAIN_SOUL);
         Gateway.register(1837,onRetST_BARRACK_TRAIN_FINISH);
         Gateway.register(1839,onRetST_BARRACK_TRAIN_SPEED_UP);
      }
      
      private static function receive_barrack_train_data(param1:ByteArray) : void
      {
         var _loc2_:CampBuildingData = null;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:String = null;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:int = 5;
         _loc7_ = _loc10_ * 1000 + 1;
         while(_loc7_ <= _loc10_ * 1000 + 3)
         {
            _loc2_ = KingdomDataControl.getInstance().getBuildingData(_loc7_) as CampBuildingData;
            if(_loc2_.lock == false)
            {
               _loc2_.soulUId = "";
            }
            _loc7_++;
         }
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc9_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc2_ = KingdomDataControl.getInstance().getBuildingData(_loc4_) as CampBuildingData;
            if(_loc2_ && _loc2_.lock == false)
            {
               _loc2_.soulUId = _loc9_;
               _loc2_.finishTime = _loc3_;
               _loc2_.rewardExp = _loc8_;
            }
            else
            {
               PromptControl.getInstance().debugText(_loc4_ + "数据不存在",1);
            }
            _loc6_++;
         }
         _loc7_ = _loc10_ * 1000 + 1;
         while(_loc7_ <= _loc10_ * 1000 + 3)
         {
            KingdomModule.getInstance().update(_loc7_);
            _loc7_++;
         }
      }
      
      private static function onRetST_BARRACK_TRAIN_SOUL(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -6)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("训练类型错误");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("武魂等级已经达到兵营可训练最高等级");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("兵营未开放");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("该兵营已经有武魂在训练了");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("武魂不符合条件");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("城池还没有收复");
               break;
            case 6:
         }
      }
      
      private static function onRetST_BARRACK_TRAIN_FINISH(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -6)
         {
            case 1:
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("元宝不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("训练未完成");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("存在对应武魂，并且未被锁定，未装备");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("没有正在训练的武魂");
         }
      }
      
      private static function onRetST_BARRACK_TRAIN_SPEED_UP(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -2)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("当前没有武魂需要使用迅猛令");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("购买失败");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("使用迅猛令，缩短了训练时间");
         }
      }
   }
}

