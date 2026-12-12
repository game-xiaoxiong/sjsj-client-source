package net.protocol.starImage
{
   import control.AchieveRewardControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import func.StarImage.StarImageControl;
   import func.driveYearBeast.DriveYearBeastSend;
   import net.Gateway;
   import newFunc.lvBuActivity.LvBuActivityControl;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5751,receiveStarImageInfo);
         Gateway.register(5753,receiveStarImageTaskReward);
         Gateway.register(5755,receiveStarImageReward);
         Gateway.register(5757,receiveStarImageBigReward);
         Gateway.register(5759,receiveDrinkInfo);
         Gateway.register(5761,receiveDrinkResult);
         Gateway.register(5763,receiveReset);
         Gateway.register(5765,receiveExchangeBox);
         Gateway.register(5767,receiveExchangeSoul);
         Gateway.register(5769,receiveActiveStarPoint);
      }
      
      private static function receiveExchangeBox(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               prompt("兑换成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "itemId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"starImageBoxExchange");
               break;
            case 1:
               prompt("未完成四个阶段的修炼");
               break;
            case 2:
               prompt("兑换道具不足");
               break;
            case 3:
               prompt("背包已满");
               break;
            default:
               prompt("兑换失败" + _loc4_);
         }
      }
      
      private static function receiveExchangeSoul(param1:ByteArray) : void
      {
         var _loc5_:PropBaseData = null;
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc6_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               prompt("召唤成功");
               _loc5_ = GameData.g_propList.getProp(_loc4_);
               if(_loc5_)
               {
                  _loc2_ = _loc5_.name;
                  AchieveRewardControl.getInstance().openOneInfoPanel(_loc5_);
               }
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "soulId":_loc4_ + "|" + _loc2_
               });
               ReportLogUtils.send(_loc3_,"starImageSoulCall");
               break;
            case 1:
               prompt("未达到召唤条件");
               break;
            case 2:
               prompt("已召唤");
               break;
            case 3:
               prompt("背包已满");
               break;
            default:
               prompt("召唤失败" + _loc6_);
         }
      }
      
      private static function receiveActiveStarPoint(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               prompt("修炼成功");
               DriveYearBeastSend.requestAllData();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "stage":_loc3_,
                  "sort":_loc4_
               });
               ReportLogUtils.send(_loc2_,"starImageActiveSort");
               break;
            case 1:
               prompt("修炼失败，配置不存在");
               break;
            case 2:
               prompt("修炼失败，上一个还没修炼");
               break;
            case 3:
               prompt("已经修炼了");
               break;
            case 4:
               prompt("所需道具不足");
               break;
            default:
               prompt("修炼失败" + _loc5_);
         }
      }
      
      private static function receiveStarImageInfo(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc12_:int = 0;
         _loc6_ = 0;
         var _loc2_:int = 0;
         var _loc11_:int = 0;
         _loc12_ = 0;
         var _loc5_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc7_ = param1.readInt();
            StarImageControl.getInstance().starRewardList[_loc6_] = [];
            _loc8_ = 0;
            while(_loc8_ < _loc7_)
            {
               _loc12_ = param1.readInt();
               StarImageControl.getInstance().starRewardList[_loc6_][_loc8_] = _loc12_;
               _loc8_++;
            }
            _loc6_++;
         }
         var _loc10_:int = param1.readInt();
         StarImageControl.getInstance().taskRewardList = [];
         _loc6_ = 0;
         while(_loc6_ < _loc10_)
         {
            _loc2_ = param1.readInt();
            _loc11_ = param1.readInt();
            _loc12_ = param1.readInt();
            StarImageControl.getInstance().taskRewardList.push([_loc2_,_loc11_,_loc12_]);
            _loc6_++;
         }
         StarImageControl.getInstance().sortTask();
         StarImageControl.getInstance().currStage = _loc5_;
         StarImageControl.getInstance().starPoint = _loc9_;
         StarImageControl.getInstance().bigRewardStatus = _loc4_;
         StarImageControl.getInstance().updatePanel();
         LvBuActivityControl.getInstance().updateTaskPanel();
      }
      
      private static function receiveStarImageTaskReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               prompt("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "taskId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"starImageTaskReward");
               break;
            case 1:
               prompt("任务奖励没有配置");
               break;
            case 2:
               prompt("非今天任务");
               break;
            case 3:
               prompt("已经领取过该奖励");
               break;
            case 4:
               prompt("背包已满");
               break;
            default:
               prompt("领取失败" + _loc4_);
         }
      }
      
      private static function receiveStarImageReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               prompt("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "stage":_loc3_,
                  "sort":_loc4_
               });
               ReportLogUtils.send(_loc2_,"starImagePointReward");
               break;
            case 1:
               prompt("没有该奖励");
               break;
            case 2:
               prompt("还没修炼");
               break;
            case 3:
               prompt("已经领取过了");
               break;
            case 4:
               prompt("背包已满");
               break;
            default:
               prompt("领取失败" + _loc5_);
         }
      }
      
      private static function receiveStarImageBigReward(param1:ByteArray) : void
      {
         var _loc4_:PropBaseData = null;
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc5_:int;
         switch(_loc5_ = param1.readShort())
         {
            case 0:
               prompt("领取成功");
               _loc4_ = GameData.g_propList.getProp(10208);
               if(_loc4_)
               {
                  _loc2_ = _loc4_.name;
                  _loc4_.quality = 3;
                  AchieveRewardControl.getInstance().openOneInfoPanel(_loc4_);
               }
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "soulName":_loc2_,
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc3_,"starImageBigReward");
               break;
            case 1:
               prompt("领取条件未达成");
               break;
            case 2:
               prompt("已领取该奖励");
               break;
            case 3:
               prompt("背包已满");
               break;
            default:
               prompt("领取失败" + _loc5_);
         }
      }
      
      private static function receiveDrinkInfo(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         StarImageControl.getInstance().drinkStatus = _loc3_;
         StarImageControl.getInstance().reset = _loc2_;
         StarImageControl.getInstance().getSoul = _loc4_;
      }
      
      private static function receiveDrinkResult(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               prompt("斗酒成功");
               StarImageControl.getInstance().drinkStatus = _loc3_;
               StarImageControl.getInstance().updateDrinkPanel();
               StarImageControl.getInstance().dirnkEffect();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "status":_loc3_
               });
               ReportLogUtils.send(_loc2_,"starImageDrink");
               break;
            case 1:
               prompt("未到斗酒条件");
               break;
            case 2:
               prompt("已召唤");
               break;
            case 3:
               prompt("饮酒状态已满");
               break;
            case 4:
               prompt("所需道具不足");
               break;
            default:
               prompt("斗酒失败" + _loc4_);
         }
      }
      
      private static function receiveReset(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               prompt("重启成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc2_,"starImageReset");
               break;
            case 1:
               prompt("已重启过了");
               break;
            case 2:
               prompt("未达到重启条件");
               break;
            case 3:
               prompt("元宝不足");
               break;
            case 4:
               prompt("奖励未领取完成");
               break;
            default:
               prompt("重启失败" + _loc3_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

