package control.events
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.GameStateControl;
   import control.ui.UILoginControl;
   import event.GameEvent;
   import event.LocalEvent;
   import ui.log.LogManager;
   
   public class LocalEventManager
   {
      
      public function LocalEventManager()
      {
         super();
         this.initLocalEventlistener();
      }
      
      private function initLocalEventlistener() : void
      {
         Global.g_LocalEvents.addEventListener("NEW_SOCKET_CONNECT",newSocketConnect);
         Global.g_Stage.addEventListener("LOGON_OUT",logOnOut);
         Global.g_LocalEvents.addEventListener("errorCfgEvent",errorCFGHandler);
      }
      
      private function newSocketConnect(param1:LocalEvent) : void
      {
         Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_JOIN_CITY"));
      }
      
      private function logOnOut(param1:LocalEvent) : void
      {
         LogManager.logTrace("游戏结束");
      }
      
      private function errorCFGHandler(param1:LocalEvent) : void
      {
         switch(param1.Parameter)
         {
            case 1300:
            case 1301:
            case 1302:
            case 1306:
            case 10015:
            case 10019:
            case 10020:
            case 5:
               UILoginControl.getInstance().returnLogin();
               break;
            case 0:
            case 10000:
            case 10002:
            case 10003:
            case 10004:
            case 10005:
            case 10006:
            case 10007:
            case 10008:
            case 10009:
            case 10010:
            case 10011:
            case 10012:
               Global.g_NetEvents.dispatchEvent(new GameEvent("gameLoginFailed"));
               break;
            case 10070:
            case 10071:
            case 10017:
            case 10018:
            case 10308:
               if(GameStateControl.getInstance().currentStateType == 5)
               {
                  UILoginControl.getInstance().lockWindowCreate(false);
               }
               break;
            case 10536:
            case 10546:
               staticCFG.autoOpenChooseChannel = false;
               break;
            case 10561:
            case 10087:
            case 10106:
            case 10094:
            case 10102:
            case 10110:
            case 10560:
            case 10143:
            case 10130:
            case 10060:
            case 10061:
            case 10096:
            case 10063:
            case 10085:
            case 10571:
            case 10120:
            case 10062:
               Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SWITCH_FAILED"));
         }
      }
   }
}

