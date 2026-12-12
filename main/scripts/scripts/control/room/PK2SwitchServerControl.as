package control.room
{
   import control.DelayManage;
   import data.ServerList;
   import func.dragonBoat.typingGame.DragonBoatController;
   import net.protocol.switchServer.Send;
   import ui.movetostop.MoveToStopControll;
   import ui.prompt.PromptControl;
   
   public class PK2SwitchServerControl
   {
      
      public static const SWITCH_TYPE_PLAYER:int = 1;
      
      public static const SWITCH_TYPE_ROOM:int = 2;
      
      private static var g_instance:PK2SwitchServerControl;
      
      public static var PK2state:int;
      
      private var m_isPKSwitch:Boolean;
      
      public function PK2SwitchServerControl()
      {
         super();
      }
      
      public static function getInstance() : PK2SwitchServerControl
      {
         if(!g_instance)
         {
            g_instance = new PK2SwitchServerControl();
         }
         return g_instance;
      }
      
      public function startSwitchServer() : void
      {
         m_isPKSwitch = true;
      }
      
      public function get isPK2Switch() : Boolean
      {
         return m_isPKSwitch;
      }
      
      public function switchSuccess() : void
      {
         DelayManage.getInstance().doDelay(5000,notRespondReturn);
         PromptControl.getInstance().debugText("切服成功，已经到达指定服务器:" + ServerList.lineId);
         Send.requestPK2SwitchServerEnd();
      }
      
      private function notRespondReturn() : void
      {
         trace("切服超时返回游戏服");
         m_isPKSwitch = false;
         RoomControl.getInstance().requestLeaveRoom();
         this.requestReturn();
         DelayManage.getInstance().removeFunc(notRespondReturn);
      }
      
      private function receiveRespond() : void
      {
         m_isPKSwitch = false;
         DelayManage.getInstance().removeFunc(notRespondReturn);
      }
      
      public function receiveGroupSwitchSuccess() : void
      {
         this.receiveRespond();
         PromptControl.getInstance().debugText("房间切服成功");
         if(RoomControl.getInstance().stateData.state == 2 && PK2state == 1)
         {
            PromptControl.getInstance().debugText("申请开始匹配");
            PK2Control.getInstance().requestStartPK2Match();
            PK2state = 2;
         }
      }
      
      public function receiveOneSwitchSuccess() : void
      {
         this.receiveRespond();
         PromptControl.getInstance().debugText("个人切服成功，退出房间");
         RoomControl.getInstance().receiveLeaveRoom();
         if(MoveToStopControll.instance.isMoveToStopSwitchServer)
         {
            MoveToStopControll.instance.sendMsgMatch();
         }
         if(DragonBoatController.instance.isDragonBoatSwitchServer)
         {
            DragonBoatController.instance.sendMsgMatch();
            return;
         }
      }
      
      public function requestCalculate(param1:int = 0, param2:int = 1) : void
      {
         PromptControl.getInstance().debugText("请求计算切到哪条线");
         Send.requestCalculate(param1,param2);
      }
      
      public function receiveCalculate(param1:int) : void
      {
         if(param1 == 0)
         {
            if(MoveToStopControll.instance.isMoveToStopSwitchServer)
            {
               MoveToStopControll.instance.sendMsgMatch();
               return;
            }
            if(DragonBoatController.instance.isDragonBoatSwitchServer)
            {
               DragonBoatController.instance.sendMsgMatch();
               return;
            }
            PK2Control.getInstance().requestStartPK2Match();
         }
         else if(param1 == ServerList.lineId)
         {
            if(MoveToStopControll.instance.isMoveToStopSwitchServer)
            {
               MoveToStopControll.instance.sendMsgMatch();
               return;
            }
            if(DragonBoatController.instance.isDragonBoatSwitchServer)
            {
               DragonBoatController.instance.sendMsgMatch();
               return;
            }
            PK2Control.getInstance().requestStartPK2Match();
         }
         else
         {
            PromptControl.getInstance().debugText("请求切服到:" + param1);
            if(MoveToStopControll.instance.isMoveToStopSwitchServer || DragonBoatController.instance.isDragonBoatSwitchServer)
            {
               trace("服务器推荐服务器线路：" + param1);
               Send.requestPK2SwitchServer(param1,1);
            }
            else
            {
               trace("服务器推荐服务器线路：" + param1);
               Send.requestPK2SwitchServer(param1,2);
            }
         }
      }
      
      public function requestReturn() : void
      {
         if(m_isPKSwitch)
         {
            PromptControl.getInstance().debugText("正在切服的时候收到玩家掉线的协议，请转告骏图",1);
         }
         if(ServerList.lineId != ServerList.origionLine)
         {
            trace("返回原始服务器：" + ServerList.origionLine);
            Send.requestPK2SwitchServer(ServerList.origionLine,1);
         }
      }
      
      public function requestRoomReturn() : void
      {
         if(m_isPKSwitch)
         {
            PromptControl.getInstance().debugText("正在切服的时候收到玩家掉线的协议，请转告骏图",1);
         }
         if(ServerList.lineId != ServerList.origionLine)
         {
            trace("返回原始服务器：" + ServerList.origionLine);
            Send.requestPK2SwitchServer(ServerList.origionLine,2);
         }
      }
   }
}

