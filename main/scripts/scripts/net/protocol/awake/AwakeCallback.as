package net.protocol.awake
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.awake.AwakeControll;
   import func.awake.AwakeData;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class AwakeCallback
   {
      
      public function AwakeCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8502,onReceiveSunRuData);
         Gateway.register(8504,onReceiveSunRuRemake);
         Gateway.register(8506,onReceiveSunRuReward);
         Gateway.register(8510,onAwakeWeapon);
         Gateway.register(8512,onUseMoonStore);
         Gateway.register(8514,onGetAwakeStore);
         Gateway.register(8508,onawakeSunRuSecondData);
         Gateway.register(8534,onReceiveThreeData);
         Gateway.register(8536,onReceiveThreeReward);
      }
      
      private static function onReceiveSunRuData(param1:ByteArray) : void
      {
         AwakeData.instance.getAwakeData(param1);
      }
      
      private static function onReceiveSunRuRemake(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc4_)
         {
            case 0:
               if(AwakeData.instance.isComplete() && AwakeData.instance.getAwakeRewardByIndex(AwakeData.instance.index))
               {
                  PromptControl.getInstance().autoDestroyText("调整成功，获得月之尘晶" + _loc3_ + "个");
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("调整成功，获得月之祝福" + _loc3_ + "个");
               }
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Tip":"调整",
                  "num":_loc3_,
                  "TYPE":AwakeData.instance.isComplete()
               });
               ReportLogUtils.send(_loc2_,"receiveAwakeData");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      private static function onReceiveSunRuReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Tip":"获得麒麟弓"
               });
               ReportLogUtils.send(_loc2_,"receiveAwakeData");
               AwakeControll.instance.onOpenAwakePanelByTag(2);
               NewStoryModule.getInstance().startStory(300271);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("请调整完成后再来领取奖励");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("你已经领取过了哦");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满了，请整理背包后再来领取哦");
         }
      }
      
      private static function onAwakeWeapon(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("第一期未完成,还不能唤醒武器哦");
         }
      }
      
      private static function onUseMoonStore(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("使用识海之目成功，获得月之祝福" + _loc3_ + "个");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Tip":"加速",
                  "num":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveAwakeData");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("识海之目不够,先到副本得到再来吧");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("使用的识海之目数超过上限");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      private static function onGetAwakeStore(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Tip":"拿到密钥"
               });
               ReportLogUtils.send(_loc2_,"receiveAwakeData");
               AwakeControll.instance.onOpenAwakePanelByTag(3);
               NewStoryModule.getInstance().startStory(300281);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未完成，还不能领取奖励哦");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("非未领取状态");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满了，请整理背包后再来领取哦");
         }
      }
      
      private static function onawakeSunRuSecondData(param1:ByteArray) : void
      {
         AwakeData.instance.getAwakeSecondData(param1);
      }
      
      private static function onReceiveThreeReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Tip":"服下密钥"
               });
               ReportLogUtils.send(_loc2_,"receiveAwakeData");
               AwakeControll.instance.onOpenAwakePanelByTag(4);
               NewStoryModule.getInstance().startStory(300291);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("第二阶段未完成,请完成再来领取");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满,请整理背包后再来吧");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("资源不足");
         }
      }
      
      private static function onReceiveThreeData(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         AwakeData.instance.iThreeRewardState = _loc3_;
         AwakeControll.instance.onUpdate();
      }
   }
}

