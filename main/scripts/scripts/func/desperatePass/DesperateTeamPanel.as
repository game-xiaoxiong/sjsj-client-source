package func.desperatePass
{
   import control.room.RoomControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   
   public class DesperateTeamPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_heroVec:Vector.<DesperateHeroItem>;
      
      private var m_itemVec:Vector.<DesperateTeamItem>;
      
      private var m_btnSure:SimpleButton;
      
      private var m_btnMatch:SimpleButton;
      
      private var m_btnCancleMatch:SimpleButton;
      
      private var m_btnChallenge:SimpleButton;
      
      private var m_btnClose:SimpleButton;
      
      private var m_mcBuff:SimpleButton;
      
      private var m_mcBuffNum:MovieClip;
      
      public function DesperateTeamPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_heroVec = new Vector.<DesperateHeroItem>();
         m_itemVec = new Vector.<DesperateTeamItem>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_heroVec.push(new DesperateHeroItem(m_content["fla_mcHero" + _loc1_] as MovieClip,_loc1_ + 1,2));
            if(_loc1_ < 3)
            {
               m_itemVec.push(new DesperateTeamItem(m_content["fla_mcItemInfo" + _loc1_] as MovieClip,_loc1_ + 1,3));
            }
            _loc1_++;
         }
         m_btnSure = m_content["fla_btnSure"];
         m_btnSure.addEventListener("click",onSure);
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
         m_mcBuff = m_content["fla_mcBuff"];
         m_mcBuff.visible = false;
         m_mcBuffNum = m_content["fla_mcBuffNum"];
         m_mcBuffNum.visible = false;
         m_mcBuffNum.gotoAndStop(1);
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_heroVec[_loc1_].setDate();
            if(_loc1_ < 3)
            {
               m_itemVec[_loc1_].update();
            }
            _loc1_++;
         }
         if(RoomControl.getInstance().stateData.isRoomOwner)
         {
            m_btnMatch.visible = DesperatePassControl.getInstance().m_currentMatchState == 0;
            m_btnCancleMatch.visible = DesperatePassControl.getInstance().m_currentMatchState == 1;
            m_btnChallenge.visible = true;
         }
         else
         {
            m_btnMatch.visible = false;
            m_btnCancleMatch.visible = false;
            m_btnChallenge.visible = false;
         }
         var _loc2_:Boolean = RoomControl.getInstance().isInRoom;
         this.m_content.visible = _loc2_;
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         var _loc2_:int = DesperatePassControl.getInstance().m_currentSelectSoulId;
         DesperatePassSend.requestSoul(_loc2_);
      }
      
      private function onMatch(param1:MouseEvent) : void
      {
         DesperatePassSend.requestMatch(1);
      }
      
      private function onCancleMatch(param1:MouseEvent) : void
      {
         DesperatePassSend.requestMatch(0);
      }
      
      private function onChallenge(param1:MouseEvent) : void
      {
         if(DesperatePassControl.getInstance().m_currentMatchState == 1)
         {
            PromptControl.getInstance().autoDestroyText("当前处于匹配状态中");
            return;
         }
         RoomControl.getInstance().requestEnterPass(181852);
      }
      
      private function onCloseButton(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().isInRoom)
         {
            DesperatePassControl.getInstance().exitRoom();
            DesperatePassSend.requestAllData();
         }
      }
   }
}

