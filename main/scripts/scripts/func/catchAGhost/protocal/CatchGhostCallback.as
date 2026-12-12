package func.catchAGhost.protocal
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.catchAGhost.CatchAGhostControl;
   import net.Gateway;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.HashMap;
   import utils.ReportLogUtils;
   
   public class CatchGhostCallback
   {
      
      public function CatchGhostCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8478,onReceiveCatchGhostData);
         Gateway.register(8480,onReceiveAreaData);
         Gateway.register(8484,onReceiveCatchGhost);
         Gateway.register(8482,onReceiveEnterArea);
         Gateway.register(8486,onReceiveExchange);
         Gateway.register(8479,onReceivePresent);
         Gateway.register(8668,onReceiveBuyStep);
         Gateway.register(9155,onResolveBombData);
         Gateway.register(9157,onGetIdData);
         Gateway.register(9159,onUseJiYanData);
         Gateway.register(9161,onGetRewardData);
         Gateway.register(9163,onGetSlakeData);
      }
      
      private static function onReceiveBuyStep(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("购买成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("不在游戏中，购买失败");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("元宝不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("最多可购买15步");
         }
      }
      
      private static function onReceivePresent(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         CatchAGhostControl.getInstance().receivePresent(_loc2_);
      }
      
      private static function onReceiveExchange(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -4)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 1:
               PromptControl.getInstance().debugText("资源不足");
               break;
            case 2:
               PromptControl.getInstance().debugText("已兑换");
               break;
            case 5:
               PromptControl.getInstance().debugText("兑换不存在");
         }
         if(_loc2_ >= 0)
         {
            CatchAGhostControl.getInstance().afterExchangeSuccess(_loc2_);
         }
      }
      
      private static function onReceiveEnterArea(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -2)
         {
            case 0:
               PromptControl.getInstance().debugText("猎鬼符不足");
               break;
            case 1:
               PromptControl.getInstance().debugText("没有该区域信息");
               break;
            case 2:
               PromptControl.getInstance().debugText("成功");
               CatchAGhostControl.getInstance().afterEnterAreaSuccess();
               break;
            case 3:
               PromptControl.getInstance().debugText("上次游戏未完成，继续游戏");
         }
      }
      
      private static function onReceiveCatchGhost(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -4)
         {
            case 0:
               PromptControl.getInstance().debugText("不能点重复格子");
               break;
            case 1:
               PromptControl.getInstance().debugText("选择的格子不正确");
               break;
            case 2:
               PromptControl.getInstance().debugText("没有该区域信息");
               break;
            case 3:
               PromptControl.getInstance().debugText("需要重新开始游戏");
               CatchAGhostControl.getInstance().needRestart();
         }
         if(_loc2_ >= 0)
         {
            CatchAGhostControl.getInstance().afterOpenGridSuccess(_loc2_);
         }
      }
      
      private static function onReceiveAreaData(param1:ByteArray) : void
      {
         readCurAreaData(param1);
         CatchAGhostControl.getInstance().receiveAreaData();
      }
      
      private static function onReceiveCatchGhostData(param1:ByteArray) : void
      {
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc7_:HashMap = ByteArrayUtils.readHashMapEx(param1,2,2,2);
         var _loc8_:HashMap = ByteArrayUtils.readHashMapEx(param1,2,2,2);
         readCurAreaData(param1);
         CatchAGhostControl.getInstance().receiveMainData(_loc4_,_loc7_,_loc8_,_loc5_,_loc9_,_loc2_,_loc6_,_loc3_);
      }
      
      private static function readCurAreaData(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         CatchAGhostControl.getInstance().funcData.isInMap = _loc2_ == 1;
         if(_loc2_ == 1)
         {
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc9_ = [];
            _loc5_ = 0;
            while(_loc5_ < _loc7_)
            {
               _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc9_.push(_loc4_);
               _loc5_++;
            }
            CatchAGhostControl.getInstance().readCurAreaData(_loc6_,_loc3_,_loc8_,_loc9_);
         }
         else
         {
            PromptControl.getInstance().debugText("不存在map数据");
         }
      }
      
      private static function onResolveBombData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int;
         switch(_loc4_ = int(ByteArrayUtilsForRead.readShort(param1)))
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("拆除成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "BombState":_loc3_
               });
               ReportLogUtils.send(_loc2_,"CatchGhostPanel");
               CatchAGhostControl.getInstance().updatePageButton();
               if(_loc3_ == 2)
               {
                  CatchAGhostControl.getInstance().updatePage2();
               }
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未完成上一关");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已经拆除炸弹");
         }
      }
      
      private static function onGetIdData(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         if(_loc2_ != 0 && _loc2_ != 1)
         {
            AdventureMapContorl.getInstance().openToPass(_loc2_);
            CatchAGhostControl.getInstance().closeBombPanel();
         }
         CatchAGhostControl.getInstance().updatePage3();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("没有可以打的副本");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("今日挑战过了，请明天再来");
         }
      }
      
      private static function onUseJiYanData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "JiyanRune":_loc3_
               });
               ReportLogUtils.send(_loc2_,"CatchGhostPanel");
               CatchAGhostControl.getInstance().updatePage3();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未解锁第二章");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已完成");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("疾燕符资源不足,可前往商城进行购买");
         }
      }
      
      private static function onGetRewardData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               CatchAGhostControl.getInstance().updateSimaZhaoButton();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "SiMaZhao":_loc3_
               });
               ReportLogUtils.send(_loc2_,"CatchGhostPanel");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未完成");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已领取");
         }
      }
      
      private static function onGetSlakeData(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               CatchAGhostControl.getInstance().updateNum();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("未完成答题");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("已经合成了");
         }
      }
   }
}

