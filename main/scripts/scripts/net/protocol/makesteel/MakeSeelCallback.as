package net.protocol.makesteel
{
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import func.rewardBubble.RewardBubbleControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.steel.MakerSteelData;
   import utils.ByteArrayUtilsForRead;
   
   public class MakeSeelCallback
   {
      
      public function MakeSeelCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8456,onReceiveData);
         Gateway.register(8458,onWeaponForging);
         Gateway.register(8460,onWeaponHammer);
         Gateway.register(8462,onWeaponReward);
         Gateway.register(8463,onGetStoveWeaponReward);
      }
      
      private static function onReceiveData(param1:ByteArray) : void
      {
         var _loc8_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:Array = [];
         _loc6_ = _loc2_;
         while(_loc6_ > 0)
         {
            _loc8_ = [];
            _loc8_[0] = ByteArrayUtilsForRead.readInt(param1);
            _loc8_[1] = ByteArrayUtilsForRead.readInt(param1);
            _loc3_.push(_loc8_);
            _loc6_--;
         }
         _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:Array = [];
         _loc6_ = _loc2_;
         while(_loc6_ > 0)
         {
            _loc8_ = [];
            _loc8_[0] = ByteArrayUtilsForRead.readInt(param1);
            _loc8_[1] = ByteArrayUtilsForRead.readInt(param1);
            _loc4_.push(_loc8_);
            _loc6_--;
         }
         MakerSteelData.instance.steelNum = _loc7_;
         MakerSteelData.instance.iHasHammer = _loc5_;
         MakerSteelData.instance.setWeaponData(_loc3_,_loc4_);
      }
      
      private static function onWeaponForging(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -2)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("铜币不足，过关斩将可获");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("精铁不够哦");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("炼制成功！快去敲打回收武器");
               RewardBubbleControl.getInstance().addBubble(30099,_loc2_,new Point(574,264),1);
         }
      }
      
      private static function onWeaponHammer(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -3)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("背包满,请整理背包后再来哦");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没有锤子了哦，请锻造出锤子后再来哦");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("该武器已经被回收了, 不能再锻造了哦");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("锻造成功");
         }
      }
      
      private static function onWeaponReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -4)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("背包满,请整理背包后再来哦");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已经领过奖了");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("没有参与该武器的回收, 不能领取奖励");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("武器还未被回收,不能领取奖励");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("武器回收成功");
         }
      }
      
      private static function onGetStoveWeaponReward(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc7_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:int;
         switch(_loc6_ = int(ByteArrayUtilsForRead.readInt(param1)))
         {
            case 0:
               _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc3_ = [];
               _loc5_ = _loc2_;
               while(_loc5_ > 0)
               {
                  _loc7_ = [];
                  _loc7_[0] = ByteArrayUtilsForRead.readInt(param1);
                  _loc7_[1] = ByteArrayUtilsForRead.readInt(param1);
                  _loc3_.push(_loc7_);
                  _loc5_--;
               }
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("背包满了哦，请整理背包后再来哦");
         }
      }
   }
}

