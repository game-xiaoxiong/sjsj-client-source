package net.protocol.chengong
{
   import control.HintTextControl;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.chengong.ChenGongController;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class ChenGongCallback
   {
      
      public function ChenGongCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8488,onReceiveHorseData);
         Gateway.register(8490,onReceiveHorsePassData);
         Gateway.register(8492,onReceiveHorseRewardData);
         Gateway.register(8610,onReceiveChenGongData);
         Gateway.register(8612,onReceiveGetChenGong);
         Gateway.register(8614,onReceiveChenGongPuzzle);
         Gateway.register(8620,onReceiveChenGongFinalReward);
      }
      
      private static function onReceiveHorseData(param1:ByteArray) : void
      {
         var _loc9_:Array = null;
         var _loc8_:int = 0;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:Array = [];
         _loc8_ = _loc4_;
         while(_loc8_ > 0)
         {
            _loc9_ = [];
            _loc9_[0] = ByteArrayUtilsForRead.readUnsignedInt(param1);
            _loc9_[1] = ByteArrayUtilsForRead.readUnsignedShort(param1);
            _loc3_.push(_loc9_);
            _loc8_--;
         }
         var _loc10_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc7_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:Array = [];
         _loc8_ = _loc4_;
         while(_loc8_ > 0)
         {
            _loc9_ = [];
            _loc9_[0] = ByteArrayUtilsForRead.readUnsignedInt(param1);
            _loc9_[1] = ByteArrayUtilsForRead.readUnsignedShort(param1);
            _loc6_.push(_loc9_);
            _loc8_--;
         }
         ChenGongController.instance.setHorseData(_loc10_,_loc3_,_loc6_,_loc5_,_loc7_,_loc2_);
      }
      
      private static function onReceiveHorsePassData(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("玩家不在副本");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("副本ID错误;");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("该副本内你有奖励没领取，试试其它副本吧");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("没到通关的数量");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("奖励被领光了,明天再来哦");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("还在CD中，请稍等");
         }
      }
      
      private static function onReceiveHorseRewardData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("成功");
               _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "battleId":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveHorseRewardData");
               break;
            case 1:
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("你没有奖励可领取哦");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满,请整理背包后再来吧");
         }
      }
      
      private static function onReceiveChenGongData(param1:ByteArray) : void
      {
         var _loc6_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:Array = [];
         _loc5_ = _loc3_;
         while(_loc5_ > 0)
         {
            _loc6_ = [];
            _loc6_[0] = ByteArrayUtilsForRead.readInt(param1);
            _loc6_[1] = ByteArrayUtilsForRead.readInt(param1);
            _loc6_[2] = ByteArrayUtilsForRead.readInt(param1);
            _loc6_[3] = ByteArrayUtilsForRead.readInt(param1);
            _loc2_.push(_loc6_);
            _loc5_--;
         }
         ChenGongController.instance.setChangeChenGongData(_loc4_,_loc2_);
      }
      
      private static function onReceiveGetChenGong(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -4)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("拼图未完成");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("任务未完成,请完成任务再来哦");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已经领取过了");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("成功");
               ChenGongController.instance.gotoSec();
         }
      }
      
      private static function onReceiveChenGongPuzzle(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -3)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("已经设置过拼图了");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("任务未完成");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("没有这个任务");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("成功");
         }
      }
      
      private static function onReceiveChenGongFinalReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("成功");
               ChenGongController.instance.onShowGeteFinalReward();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("数量不够");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("你已经领取过了");
               break;
            case 3:
               HintTextControl.getInstance().showBagFullMsg();
         }
      }
   }
}

