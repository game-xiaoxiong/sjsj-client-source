package newFunc.lvBuActivity
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class LvBuActivityCallback
   {
      
      public function LvBuActivityCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8948,receiveRescueGhostData);
         Gateway.register(8950,receiveRescueGhostGo);
         Gateway.register(8952,receiveRescueGhostRandom);
         Gateway.register(8954,receiveRescueGhostRandomReward);
         Gateway.register(8975,receiveRescueGhostReset);
      }
      
      private static function receiveRescueGhostData(param1:ByteArray) : void
      {
         var recvBuf:ByteArray = param1;
         var onNext:* = function():void
         {
            LvBuActivityControl.getInstance().update();
         };
         var _propNum:int = recvBuf.readInt();
         var _step:int = recvBuf.readInt();
         var _point:int = recvBuf.readInt();
         var _rewardProp:int = recvBuf.readInt();
         var _progress:int = recvBuf.readInt();
         var _isReward:int = recvBuf.readInt();
         var _isNewStory:int = recvBuf.readInt();
         var _isReset:int = recvBuf.readInt();
         LvBuActivityControl.getInstance().propNum = _propNum;
         LvBuActivityControl.getInstance().step = _step - 1;
         LvBuActivityControl.getInstance().point = _point - 1;
         LvBuActivityControl.getInstance().rewardProp = _rewardProp;
         LvBuActivityControl.getInstance().progress = _progress;
         LvBuActivityControl.getInstance().isReward = _isReward;
         LvBuActivityControl.getInstance().m_walking = false;
         LvBuActivityControl.getInstance().callBack = true;
         if(_isNewStory)
         {
            NewStoryModule.getInstance().startStory(300491,onNext);
         }
         else
         {
            LvBuActivityControl.getInstance().update();
         }
      }
      
      private static function receiveRescueGhostGo(param1:ByteArray) : void
      {
         var _loc6_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         LvBuActivityControl.getInstance().propNum = _loc3_;
         LvBuActivityControl.getInstance().step = _loc4_ - 1;
         LvBuActivityControl.getInstance().point = _loc5_ - 1;
         LvBuActivityControl.getInstance().updatePoint();
         if(_loc6_)
         {
            LvBuActivityControl.getInstance().m_walking = false;
         }
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "propNum":_loc3_,
            "point":_loc5_,
            "step":_loc4_,
            "ret":_loc6_
         });
         ReportLogUtils.send(_loc2_,"RescueGhostRes");
         switch(_loc6_)
         {
            case 0:
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已完成 ");
               break;
            case 3:
               LvBuActivityControl.getInstance().checkAdenture();
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc6_);
         }
      }
      
      private static function receiveRescueGhostRandom(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "progress":_loc3_,
                  "num":_loc4_
               });
               ReportLogUtils.send(_loc2_,"RescueGhost");
               PromptControl.getInstance().autoDestroyText("净化成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("上一层未完成");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已完成 ");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
      }
      
      private static function receiveRescueGhostRandomReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "bigReward":1
               });
               ReportLogUtils.send(_loc2_,"RescueGhost");
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未完成");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领取 ");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc3_);
         }
      }
      
      private static function receiveRescueGhostReset(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "reset":1
               });
               ReportLogUtils.send(_loc2_,"RescueGhost");
               PromptControl.getInstance().autoDestroyText("重置成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未完成");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已重置 ");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("道具不足");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc3_);
         }
      }
   }
}

