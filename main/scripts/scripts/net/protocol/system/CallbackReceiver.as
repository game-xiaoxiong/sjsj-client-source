package net.protocol.system
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.net.NetGameControl;
   import control.ui.ChatControl;
   import data.LogOnData;
   import event.GameEvent;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import net.Gateway;
   import net.protocol.game.Send;
   import ui.log.LogManager;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.DateManage;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "net.protocol.system.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(36873,gameServerPing);
         Gateway.register(36876,gameServerPKPing);
         Gateway.register(810,openDebugMode);
         Gateway.register(36879,onRecvServerTime);
      }
      
      public static function openDebugMode(param1:ByteArray) : void
      {
         staticCFG.debugMode = 1;
      }
      
      public static function onRecvServerTime(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         DateManage.getInstance().resetTime(_loc2_,_loc3_);
      }
      
      public static function gameServerPing(param1:ByteArray) : void
      {
         var _loc3_:Date = null;
         var _loc4_:int = 0;
         LogOnData.serverPingArriveTime = getTimer();
         var _loc5_:int = getTimer() - LogOnData.pingStartTime;
         LogOnData.pingResult = _loc5_ / 2;
         LogOnData.addPingResult(LogOnData.pingResult);
         var _loc2_:int = param1.readInt();
         LogOnData.pingCnt = param1.readInt();
         NetGameControl.getInstance().addDelayTime();
         if(LogOnData.pingResult > 2000)
         {
            _loc3_ = new Date();
            _loc4_ = _loc3_.getTime() / 1000;
            net.protocol.game.Send.sendPingResult(0,_loc4_,LogOnData.pingResult,0,0);
         }
      }
      
      public static function gameServerPKPing(param1:ByteArray) : void
      {
         var _loc2_:int = getTimer() - LogOnData.pkpingStartTime;
         LogOnData.addPKPingResult(int(_loc2_ / 2));
      }
      
      public static function systemError(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         LogManager.logTrace("net.protocol.system.CallbackReceiver"," 收到配置信息的ID：",_loc2_);
      }
      
      public static function disconnect(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         if(_loc2_ == 1)
         {
            LogManager.logTrace("net.protocol.system.CallbackReceiver"," socket断开通知：登录正常断开");
         }
         else if(_loc2_ == 2)
         {
            LogManager.logTrace("net.protocol.system.CallbackReceiver"," socket断开通知：切服正常断开");
         }
         else
         {
            LogManager.logTrace("net.protocol.system.CallbackReceiver"," socket断开通知：其他原因断开");
         }
         Global.g_NetEvents.dispatchEvent(new GameEvent("gameDisconnectNormally"));
      }
      
      public static function systemMsg(param1:ByteArray) : void
      {
         var _loc2_:String = ByteArrayUtils.readString(param1);
         ChatControl.getInstance().addChatStrMsg(_loc2_);
      }
   }
}

