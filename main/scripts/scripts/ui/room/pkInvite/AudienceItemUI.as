package ui.room.pkInvite
{
   import control.DelayManage;
   import control.ObjectManager;
   import control.room.RoomControl;
   import control.room.RoomPlayerItemData;
   import data.DataChatMsg;
   import data.GameData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import render.role.PlayerTalk;
   import ui.commonComponent.CommonSubUI;
   import ui.options.OptionsControl;
   import wx.core.UIComponent;
   
   public class AudienceItemUI extends CommonSubUI
   {
      
      private var m_mcIcon:MovieClip;
      
      private var m_talkFrame:PlayerTalk;
      
      private var m_txtName:TextField;
      
      private var m_btnKick:SimpleButton;
      
      private var m_roomPlayerData:RoomPlayerItemData;
      
      public function AudienceItemUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_content.visible = false;
         m_mcIcon = m_content["fla_mcIcon"];
         m_mcIcon.stop();
         m_txtName = m_content["fla_txtPlayerName"];
         m_btnKick = m_content["fla_btnTick"];
         (m_content as MovieClip).buttonMode = true;
         (m_content as MovieClip).addEventListener("click",onClickShowOption);
         m_btnKick.addEventListener("click",onKickClick);
      }
      
      private function onClickShowOption(param1:MouseEvent) : void
      {
         if(m_roomPlayerData && m_roomPlayerData.playerData && m_roomPlayerData.playerData.id != GameData.g_id)
         {
            OptionsControl.getInstance().showList(4,m_roomPlayerData.playerData);
         }
      }
      
      public function addTalk(param1:DataChatMsg) : void
      {
         if(!this.m_talkFrame)
         {
            this.m_talkFrame = ObjectManager.getInstance().getTalkFrame();
            (m_content as DisplayObjectContainer).addChild(this.m_talkFrame);
            DelayManage.getInstance().doDelay(4000,removeTalk);
         }
         this.m_talkFrame.updataMsgItem(param1);
         this.m_talkFrame.x = this.m_txtName.width + 10;
         this.m_talkFrame.y = -10;
      }
      
      private function removeTalk() : void
      {
         if(m_talkFrame && m_talkFrame.parent)
         {
            m_talkFrame.parent.removeChild(m_talkFrame);
            m_talkFrame.destroy();
            m_talkFrame = null;
         }
      }
      
      public function resetData(param1:RoomPlayerItemData = null) : void
      {
         var _loc2_:int = 0;
         m_roomPlayerData = param1;
         if(param1)
         {
            this.visible = true;
            m_txtName.text = param1.playerData.name;
            _loc2_ = int(param1.playerData.vipLevel);
            if(_loc2_ > 0)
            {
               m_mcIcon.visible = true;
               m_mcIcon.gotoAndStop(_loc2_);
            }
            else
            {
               m_mcIcon.visible = false;
            }
            switch(RoomControl.getInstance().stateData.checkCharacter())
            {
               case 0:
                  m_btnKick.visible = true;
                  break;
               default:
                  m_btnKick.visible = false;
            }
         }
         else
         {
            this.visible = false;
         }
      }
      
      private function onKickClick(param1:MouseEvent) : void
      {
         if(m_roomPlayerData)
         {
            RoomControl.getInstance().requestKickPlayer(m_roomPlayerData.playerData.id);
         }
         param1.stopPropagation();
      }
   }
}

