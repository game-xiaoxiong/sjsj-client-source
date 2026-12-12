package func.chaosDemo
{
   import control.room.RoomControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.chaosDemo.data.CDSend;
   import func.desperatePass.DesperateTeamItem;
   import ui.prompt.PromptControl;
   
   public class ChaosDemoTeamPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_itemVec:Vector.<DesperateTeamItem>;
      
      private var m_btnSure:SimpleButton;
      
      private var m_btnCancleSure:SimpleButton;
      
      private var m_btnMatch:SimpleButton;
      
      private var m_btnCancleMatch:SimpleButton;
      
      private var m_btnChallenge:SimpleButton;
      
      private var m_btnClose:SimpleButton;
      
      public function ChaosDemoTeamPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_itemVec = new Vector.<DesperateTeamItem>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_itemVec.push(new DesperateTeamItem(m_content["fla_mcItemInfo" + _loc1_] as MovieClip,_loc1_ + 1,5));
            _loc1_++;
         }
         m_btnSure = m_content["fla_btnSure"];
         m_btnSure.addEventListener("click",onSure);
         m_btnCancleSure = m_content["fla_btnCancleSure"];
         m_btnCancleSure.addEventListener("click",onCancleSure);
         m_btnMatch = m_content["fla_mcMatchUp"];
         m_btnMatch.addEventListener("click",onMatch);
         m_btnMatch.visible = false;
         m_btnChallenge = m_content["fla_btnChallenge"];
         m_btnChallenge.addEventListener("click",onChallenge);
         m_btnChallenge.visible = false;
         m_btnCancleMatch = m_content["fla_btnCancleMatch"];
         m_btnCancleMatch.addEventListener("click",onCancleMatch);
         m_btnCancleMatch.visible = false;
         m_btnClose = m_content["fla_btnClose"];
         m_btnClose.addEventListener("click",onCloseButton);
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_itemVec[_loc1_].update();
            _loc1_++;
         }
         if(RoomControl.getInstance().stateData.isRoomOwner)
         {
            m_btnMatch.visible = ChaosDemoControl.getInstance().m_currentMatchState == 0;
            m_btnCancleMatch.visible = ChaosDemoControl.getInstance().m_currentMatchState == 1;
            m_btnChallenge.visible = true;
         }
         else
         {
            m_btnMatch.visible = false;
            m_btnCancleMatch.visible = false;
            m_btnChallenge.visible = false;
            this.m_btnSure.visible = RoomControl.getInstance().stateData.state == 0;
            this.m_btnCancleSure.visible = RoomControl.getInstance().stateData.state == 1;
         }
         var _loc2_:Boolean = RoomControl.getInstance().isInRoom;
         this.m_content.visible = _loc2_;
      }
      
      private function onCloseButton(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().isInRoom)
         {
            ChaosDemoControl.getInstance().exitRoom();
            CDSend.requestAllData();
         }
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().checkCanEnter(RoomControl.getInstance().stateData.roomType))
         {
            if(RoomControl.getInstance().stateData.state == 0)
            {
               RoomControl.getInstance().requestChangeReadyState(1);
            }
         }
      }
      
      private function onCancleSure(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().stateData.state == 1)
         {
            RoomControl.getInstance().requestChangeReadyState(0);
         }
      }
      
      private function onMatch(param1:MouseEvent) : void
      {
         CDSend.requestMatch(1);
      }
      
      private function onCancleMatch(param1:MouseEvent) : void
      {
         CDSend.requestMatch(0);
      }
      
      private function onChallenge(param1:MouseEvent) : void
      {
         if(ChaosDemoControl.getInstance().m_currentMatchState == 1)
         {
            PromptControl.getInstance().autoDestroyText("当前处于匹配状态中");
            return;
         }
         if(!RoomControl.getInstance().stateData.isAllReady)
         {
            PromptControl.getInstance().autoDestroyText("还有队员处于未准备状态");
            return;
         }
         RoomControl.getInstance().requestEnterPass(182342);
      }
   }
}

