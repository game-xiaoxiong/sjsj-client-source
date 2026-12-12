package net.protocol.activity.soulLevelReward
{
   import cfg.Global;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import func.soulLevelReward.SoulLevelRewardModule;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class SoulLevelRewardCallBack
   {
      
      public function SoulLevelRewardCallBack()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8314,onReceiveBLSLevelData);
         Gateway.register(8316,onReceiveGetRewardResult);
      }
      
      private static function onReceiveBLSLevelData(param1:ByteArray) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc2_:Array = ByteArrayUtils.readArrayInfo(param1,1,1);
         SoulLevelRewardModule.getInstance().receiveBLSInfo(_loc6_,_loc5_,_loc2_);
         if(_loc2_)
         {
            _loc3_ = true;
            _loc4_ = 1;
            while(_loc4_ < 11)
            {
               if(_loc2_[_loc4_ * 10] == null)
               {
                  _loc3_ = false;
                  break;
               }
               _loc4_++;
            }
            if(_loc3_)
            {
               TopButtonControl.getInstance().removeDynamicButton(1005);
            }
         }
      }
      
      private static function onReceiveGetRewardResult(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc7_:PropBaseData = GameData.g_propList.getProp(_loc6_);
         switch(_loc3_)
         {
            case 0:
               _loc5_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
               _loc4_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "soulId":_loc6_,
                  "rewardType":_loc5_,
                  "rewardId":_loc4_
               });
               ReportLogUtils.send(_loc2_,"zhuGeLiangSoulUp");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText(_loc7_.name + "未到指定等级");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 3:
               PromptControl.getInstance().debugText("奖励等级错误");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包已满");
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("LOTTERY_RESPONSE",_loc4_));
      }
   }
}

