package control.events
{
   import cfg.Global;
   import control.hide.HidePlayerControl;
   import data.GameData;
   import data.LogOnData;
   import event.GameEvent;
   import net.protocol.fight.Send;
   import net.protocol.game.Send;
   import net.protocol.map.Send;
   import net.protocol.td.Send;
   import ui.log.LogManager;
   
   public class NetEventManager
   {
      
      private const PACKAGE_STR:String = "ClientEventManager";
      
      private var m_main:Object;
      
      public function NetEventManager()
      {
         super();
         InitGameEventListener();
      }
      
      private function InitGameEventListener() : void
      {
         Global.g_NetEvents.addEventListener("GAME_JOIN_CITY",joinCity);
         Global.g_NetEvents.addEventListener("GAME_PLAYER_DETAIL_DATA",playerDetailData);
         Global.g_NetEvents.addEventListener("GAME_ROLE_MOVE",playerMoveHandler);
         Global.g_NetEvents.addEventListener("GAME_REQ_AREA",requestArea);
         Global.g_NetEvents.addEventListener("GAME_JOIN_AREA",joinArea);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_INSTANCE",switchInstance);
         Global.g_NetEvents.addEventListener("gameLeaveInstance",leaveInstance);
         Global.g_NetEvents.addEventListener("GAME_PLAY_THROW",playerThrowHandler);
         Global.g_NetEvents.addEventListener("GAME_PLAY_ATTACT",playerAttactHandler);
         Global.g_NetEvents.addEventListener("GAME_FLY_HIT",flyItemHitAttactHandler);
         Global.g_NetEvents.addEventListener("GAME_PLAY_HELP",playerHelpHandler);
         Global.g_NetEvents.addEventListener("GAME_LEARN_SKILL",learnSkill);
         Global.g_NetEvents.addEventListener("GAME_FORGET_SKILL",forgetSkill);
         Global.g_NetEvents.addEventListener("PK_PLAYER_ESCAPE",playerPKHandler);
         Global.g_NetEvents.addEventListener("GAME_CLOSE_MAPDIALOG",SendCloseMapDialog);
         Global.g_NetEvents.addEventListener("GUIDE_SEND_STEP",SendGuideStep);
         Global.g_NetEvents.addEventListener("TD_JOIN_TD",sendTDHandler);
         Global.g_NetEvents.addEventListener("TD_LEAVE_TD",sendTDHandler);
         Global.g_NetEvents.addEventListener("GAME_PLAYER_DETAIL_DATA",this.onIsHideplayerHandler);
      }
      
      private function joinCity(param1:GameEvent) : void
      {
         net.protocol.map.Send.joinCity(LogOnData.rID,LogOnData.gID);
      }
      
      private function playerDetailData(param1:GameEvent) : void
      {
      }
      
      private function playerMoveHandler(param1:GameEvent) : void
      {
         net.protocol.game.Send.Movement(param1.Parameter[0],param1.Parameter[1],param1.Parameter[2],param1.Parameter[3],param1.Parameter[4],param1.Parameter[5],param1.Parameter[6],param1.Parameter[7],param1.Parameter[8]);
      }
      
      private function playerThrowHandler(param1:GameEvent) : void
      {
         net.protocol.fight.Send.playThrow(param1.Parameter[0],param1.Parameter[1],param1.Parameter[2],param1.Parameter[3],param1.Parameter[4],param1.Parameter[5],param1.Parameter[6],param1.Parameter[7],param1.Parameter[8]);
      }
      
      private function playerAttactHandler(param1:GameEvent) : void
      {
         net.protocol.fight.Send.playerAttack(param1.Parameter);
      }
      
      private function flyItemHitAttactHandler(param1:GameEvent) : void
      {
         net.protocol.fight.Send.flyItemHitAttack(param1.Parameter);
      }
      
      private function requestArea(param1:GameEvent) : void
      {
         net.protocol.map.Send.requestArea(param1.Parameter);
         LogManager.logTrace("请求切换区域:",param1.Parameter);
      }
      
      private function playerHelpHandler(param1:GameEvent) : void
      {
      }
      
      private function joinArea(param1:GameEvent) : void
      {
         net.protocol.map.Send.joinArea(param1.Parameter);
      }
      
      private function switchInstance(param1:GameEvent) : void
      {
         net.protocol.map.Send.activeInstanceArea(param1.Parameter);
      }
      
      private function leaveInstance(param1:GameEvent) : void
      {
         if(param1.Parameter && int(param1.Parameter) == 1)
         {
            net.protocol.map.Send.leaveInstance(int(param1.Parameter));
         }
         else
         {
            net.protocol.map.Send.leaveInstance();
         }
      }
      
      private function learnSkill(param1:GameEvent) : void
      {
         net.protocol.fight.Send.learnSkill(param1.Parameter[0]);
      }
      
      private function forgetSkill(param1:GameEvent) : void
      {
         net.protocol.fight.Send.forgetSkill();
      }
      
      private function playerPKHandler(param1:GameEvent) : void
      {
         var _loc2_:* = param1.type;
         if("PK_PLAYER_ESCAPE" !== _loc2_)
         {
         }
      }
      
      private function SendCloseMapDialog(param1:GameEvent) : void
      {
      }
      
      private function SendGuideStep(param1:GameEvent) : void
      {
         if(GameData.me.guideStep >= param1.Parameter[0])
         {
            trace("要发送的新手指引步骤[",param1.Parameter[0],"]小于现在的步骤[",GameData.me.guideStep,"]因此不记录");
         }
         else
         {
            GameData.me.guideStep = param1.Parameter[0];
         }
         trace("发送新人指引任务步数       step:" + param1.Parameter[0] + "]index[" + param1.Parameter[1] + "]");
         net.protocol.game.Send.guideStep(param1.Parameter[0],param1.Parameter[1]);
      }
      
      private function sendTDHandler(param1:GameEvent) : void
      {
         switch(param1.type)
         {
            case "TD_JOIN_TD":
               net.protocol.td.Send.requestJoinTowerDefense(param1.Parameter);
               break;
            case "TD_LEAVE_TD":
               net.protocol.td.Send.requestLeaveTowerDefense();
         }
      }
      
      private function onIsHideplayerHandler(param1:GameEvent) : void
      {
         if(GameData.g_playerList.size > 70)
         {
            HidePlayerControl.getInstance().promptHidePlayerMsg();
         }
      }
   }
}

