package net.protocol.activity
{
   import cfg.staticCFG;
   import control.HintTextControl;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.springGPReward.SpringGPRewardControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.activity.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(813,onInitNewsPaper);
         Gateway.register(8390,onReceiveGPFashionData);
         Gateway.register(8392,onReceiveFashionRewardRes);
         Gateway.register(9167,onReceiveGPFashionNextPage);
      }
      
      public static function onInitNewsPaper(param1:ByteArray) : void
      {
         staticCFG.hasOpenNewsPaper = true;
      }
      
      public static function onReceiveGPFashionNextPage(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("开启成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励未领取完成");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未达到开启条件");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("开启失败" + _loc2_);
         }
      }
      
      public static function onReceiveGPFashionData(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:Array = [];
         var _loc5_:Boolean = true;
         _loc6_ = 0;
         while(_loc6_ < _loc10_)
         {
            _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc9_[_loc7_] = _loc8_;
            if(_loc8_ == 0 || _loc3_ == 0)
            {
               _loc5_ = false;
            }
            _loc6_++;
         }
         SpringGPRewardControl.getInstance().receiveData(_loc4_,_loc2_,_loc9_,_loc3_);
         if(_loc5_)
         {
            TopButtonControl.getInstance().removeDynamicButton(1002);
         }
      }
      
      public static function onReceiveFashionRewardRes(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int;
         switch((_loc4_ = int(ByteArrayUtilsForRead.readShort(param1))).toString())
         {
            case "0":
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "rewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"GPFashionReward");
               break;
            case "1":
            case "-2":
               HintTextControl.getInstance().showBagFullMsg();
               break;
            case "2":
               PromptControl.getInstance().autoDestroyText("物品不存在");
               break;
            case "-1":
               PromptControl.getInstance().autoDestroyText("不可领取");
               break;
            case "3":
               PromptControl.getInstance().autoDestroyText("礼包领取次数已满");
         }
      }
   }
}

