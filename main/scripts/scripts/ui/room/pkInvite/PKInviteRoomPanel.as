package ui.room.pkInvite
{
   import control.compete.CompeteChannelData;
   import control.compete.CompeteChannelDataControl;
   import control.room.RoomControl;
   import control.room.RoomPlayerItemData;
   import control.room.RoomStateData;
   import data.DataChatMsg;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import ui.room.CompeteRoomPanel;
   import ui.room.RoomPlayerItem;
   
   public class PKInviteRoomPanel extends CompeteRoomPanel
   {
      
      private var m_hasShowSoulLevelNotMatch:Boolean;
      
      public function PKInviteRoomPanel(param1:MovieClip)
      {
         super(param1);
         m_roomName = "竞技约战";
      }
      
      override protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         if(RoomControl.getInstance().checkCurrentType() == 10)
         {
            return true;
         }
         return false;
      }
      
      override public function hide() : void
      {
         m_hasShowSoulLevelNotMatch = false;
         super.hide();
      }
      
      override protected function setAdvertisementVisible(param1:Boolean) : void
      {
         m_mcAdvVec[3].visible = param1;
      }
      
      override protected function resetState() : void
      {
         super.resetState();
         var _loc1_:int = RoomControl.getInstance().stateData.roomType;
         if(!CompeteChannelDataControl.getInstance().curSoulCanEnter(_loc1_))
         {
            if(!this.isMatching)
            {
               if(!m_hasShowSoulLevelNotMatch)
               {
                  this.showSoulLevelMsg();
                  m_hasShowSoulLevelNotMatch = true;
               }
            }
         }
      }
      
      override protected function initName() : void
      {
         var _loc1_:int = 0;
         super.initName();
         m_mcPlayerListNormal.visible = false;
         m_mcPlayerListInvite.visible = true;
         m_audiencePanel.visible = true;
         m_playerArr = [];
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_playerArr.push(new RoomPlayerItem(m_mcPlayerListInvite["fla_mcPlayer" + _loc1_],_loc1_ + 1));
            _loc1_++;
         }
      }
      
      private function showSoulLevelMsg() : void
      {
         var _loc2_:int = RoomControl.getInstance().stateData.roomType;
         var _loc1_:CompeteChannelData = CompeteChannelDataControl.getInstance().getChannelData(_loc2_);
         PromptControl.getInstance().autoDestroyText(_loc1_.getSoulLevelDesc());
      }
      
      override public function onStartGame(param1:MouseEvent) : void
      {
         var _loc2_:int = RoomControl.getInstance().stateData.roomType;
         if(RoomControl.getInstance().stateData.playerCount == 2)
         {
            RoomControl.getInstance().requestStartPK();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("世间最痛苦的事莫过于难逢敌手，你还差一个对手");
         }
      }
      
      override public function onGetReady(param1:MouseEvent) : void
      {
         var _loc2_:int = RoomControl.getInstance().stateData.roomType;
         if(!CompeteChannelDataControl.getInstance().curSoulCanEnter(_loc2_))
         {
            showSoulLevelMsg();
         }
         else
         {
            super.onGetReady(param1);
         }
      }
      
      override protected function resetRoomData() : void
      {
         super.resetRoomData();
         m_audiencePanel.update();
         if(RoomControl.getInstance().stateData.isAudience)
         {
            m_btnCancelReady.visible = false;
            m_btnCanelMatch.visible = false;
            m_btnReady.visible = false;
            m_btnStart.visible = false;
            return;
         }
      }
      
      public function addChatMsgToAudience(param1:int, param2:DataChatMsg) : void
      {
         var _loc4_:int = 0;
         var _loc3_:RoomPlayerItemData = null;
         var _loc5_:Array = RoomControl.getInstance().stateData.audienceArr;
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            _loc3_ = _loc5_[_loc4_] as RoomPlayerItemData;
            if(_loc3_ && _loc3_.playerData.id == param1)
            {
               m_audiencePanel.addTalk(_loc4_,param2);
               break;
            }
            _loc4_++;
         }
      }
   }
}

