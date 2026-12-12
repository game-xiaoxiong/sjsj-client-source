package func.signIn.nationday.protocal
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.signIn.nationday.NationDay20140928Control;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class NationDay20140928Callback
   {
      
      public function NationDay20140928Callback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8670,receiveAllData);
         Gateway.register(8672,receiveStartGame);
         Gateway.register(8674,receiveChangeCard);
         Gateway.register(8676,receiveSubmitGame);
         Gateway.register(8678,receiveBuyStar);
         Gateway.register(8680,receiveStarReward);
      }
      
      public static function receiveAllData(param1:ByteArray) : void
      {
         NationDay20140928Control.getInstance().receiveMainData(param1);
      }
      
      public static function receiveStartGame(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ == 0)
         {
            NationDay20140928Control.getInstance().receiveStartGame();
         }
         else
         {
            NationDay20140928Control.getInstance().funcData.animationStatus = 0;
            switch(_loc2_ - 1)
            {
               case 0:
                  PromptControl.getInstance().autoDestroyText("冷却时间未结束");
                  break;
               case 1:
                  PromptControl.getInstance().autoDestroyText("正在游戏中");
                  break;
               case 2:
                  PromptControl.getInstance().autoDestroyText("没有剩余次数");
                  break;
               case 3:
                  PromptControl.getInstance().autoDestroyText("不在活动期间");
            }
         }
      }
      
      public static function receiveChangeCard(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc4_ == 0)
         {
            NationDay20140928Control.getInstance().receiveChangeCard();
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "uid":GameData.me.id,
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "goldNum":_loc3_
            });
            ReportLogUtils.send(_loc2_,"NationDayCardExchange");
         }
         else
         {
            NationDay20140928Control.getInstance().funcData.animationStatus = 0;
            switch(_loc4_ - 1)
            {
               case 0:
                  PromptControl.getInstance().autoDestroyText("不在游戏中");
                  break;
               case 1:
                  PromptControl.getInstance().autoDestroyText("不在活动期间");
                  break;
               case 2:
                  PromptControl.getInstance().autoDestroyText("元宝不足");
            }
         }
      }
      
      public static function receiveSubmitGame(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc4_ == 0)
         {
            NationDay20140928Control.getInstance().receiveSubmitSuccess();
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "uid":GameData.me.id,
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "reward":_loc3_
            });
            ReportLogUtils.send(_loc2_,"NationDayCard");
         }
         else
         {
            switch(_loc4_ - 1)
            {
               case 0:
                  PromptControl.getInstance().autoDestroyText("结算结果不规范");
                  break;
               case 1:
                  PromptControl.getInstance().autoDestroyText("不在游戏中");
                  break;
               case 2:
                  PromptControl.getInstance().autoDestroyText("结算结果错误");
                  break;
               case 3:
                  PromptControl.getInstance().autoDestroyText("背包满");
            }
         }
      }
      
      public static function receiveBuyStar(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc3_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("补充成功");
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "uid":GameData.me.id,
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc()
            });
            ReportLogUtils.send(_loc2_,"NationDayCardStar");
         }
         else
         {
            switch(_loc3_ - 1)
            {
               case 0:
                  PromptControl.getInstance().autoDestroyText("这颗已补充过");
                  break;
               case 1:
                  PromptControl.getInstance().autoDestroyText("无法补充今天之后");
                  break;
               case 2:
                  PromptControl.getInstance().autoDestroyText("元宝不足");
            }
         }
      }
      
      public static function receiveStarReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc3_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("领取成功");
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "uid":GameData.me.id,
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "reward":"1"
            });
            ReportLogUtils.send(_loc2_,"NationDayCardStar");
         }
         else
         {
            switch(_loc3_ - 1)
            {
               case 0:
                  PromptControl.getInstance().autoDestroyText("已领取");
                  break;
               case 1:
                  PromptControl.getInstance().autoDestroyText("未收集齐所有");
                  break;
               case 2:
                  PromptControl.getInstance().autoDestroyText("礼包过期");
            }
         }
      }
   }
}

