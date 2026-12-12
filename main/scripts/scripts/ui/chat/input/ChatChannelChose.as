package ui.chat.input
{
   import control.ui.ChatControl;
   import event.ChatEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import ui.chat.MF_button;
   
   public final class ChatChannelChose extends Sprite
   {
      
      private var m_boxWorld:MF_button;
      
      private var m_boxNation:MF_button;
      
      private var m_boxSence:MF_button;
      
      private var m_boxGodCamp:MF_button;
      
      private var m_boxFriend:MF_button;
      
      private var m_boxTeam:MF_button;
      
      private var m_curChannelID:uint;
      
      private var m_mcUI:MovieClip;
      
      public function ChatChannelChose(param1:MovieClip)
      {
         super();
         m_mcUI = param1;
         initUI();
         m_curChannelID = 0;
         setCurChannel(m_curChannelID);
      }
      
      private function initUI() : void
      {
         m_mcUI.fla_txtCur.mouseEnabled = false;
         m_boxNation = new MF_button(m_mcUI["fla_btnNation"] as SimpleButton);
         m_boxSence = new MF_button(m_mcUI["fla_btnScene"] as SimpleButton);
         m_boxWorld = new MF_button(m_mcUI["fla_btnWorld"] as SimpleButton);
         m_boxGodCamp = new MF_button(m_mcUI["fla_btnGodCamp"] as SimpleButton);
         m_boxFriend = new MF_button(m_mcUI["fla_btnFriend"] as SimpleButton);
         m_boxTeam = new MF_button(m_mcUI["fla_btnTeam"] as SimpleButton);
         m_boxWorld.addEventListener("click",ChannelTabClick);
         m_boxNation.addEventListener("click",ChannelTabClick);
         m_boxSence.addEventListener("click",ChannelTabClick);
         m_boxGodCamp.addEventListener("click",ChannelTabClick);
         m_boxFriend.addEventListener("click",ChannelTabClick);
         m_boxTeam.addEventListener("click",ChannelTabClick);
         m_boxNation.selected = false;
         m_boxNation.selected = false;
         m_boxSence.selected = false;
         m_boxWorld.selected = true;
         m_boxFriend.selected = false;
         m_boxTeam.selected = false;
      }
      
      private function setCurChannel(param1:uint) : void
      {
         var _loc2_:String = null;
         m_curChannelID = param1;
         switch(int(param1))
         {
            case 0:
               _loc2_ = "综合";
               break;
            case 1:
               _loc2_ = "当前";
               break;
            case 2:
               _loc2_ = "家族";
               break;
            case 3:
               _loc2_ = "队伍";
               break;
            case 4:
               _loc2_ = "组队";
               break;
            case 9:
               _loc2_ = "喇叭";
               break;
            case 12:
               _loc2_ = "军营";
               break;
            case 13:
               _loc2_ = "国家";
               break;
            case 14:
               _loc2_ = "好友";
         }
         if(_loc2_)
         {
            m_mcUI.fla_txtCur.text = _loc2_;
         }
      }
      
      public function getChannelEnabled(param1:uint) : Boolean
      {
         return true;
      }
      
      public function systemChangeChannel(param1:int) : void
      {
         m_boxNation.tabSelected = false;
         m_boxSence.tabSelected = false;
         m_boxWorld.tabSelected = false;
         m_boxGodCamp.tabSelected = false;
         m_boxFriend.tabSelected = false;
         m_boxTeam.tabSelected = false;
         switch(param1)
         {
            case 0:
               m_boxWorld.tabSelected = true;
               break;
            case 1:
               m_boxSence.tabSelected = true;
               break;
            case 4:
               m_boxTeam.tabSelected = true;
               break;
            case 12:
               m_boxGodCamp.tabSelected = true;
               break;
            case 13:
               m_boxNation.tabSelected = true;
               break;
            case 14:
               m_boxFriend.tabSelected = true;
               break;
            default:
               m_boxWorld.tabSelected = true;
         }
         afterChannelTabClick();
      }
      
      private function ChannelTabClick(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         afterChannelTabClick();
      }
      
      private function afterChannelTabClick() : void
      {
         m_boxNation.selected = m_boxNation.tabSelected;
         m_boxSence.selected = m_boxSence.tabSelected;
         m_boxWorld.selected = m_boxWorld.tabSelected;
         m_boxGodCamp.selected = m_boxGodCamp.tabSelected;
         m_boxFriend.selected = m_boxFriend.tabSelected;
         m_boxTeam.selected = m_boxTeam.tabSelected;
         m_boxNation.tabSelected = false;
         m_boxSence.tabSelected = false;
         m_boxWorld.tabSelected = false;
         m_boxGodCamp.tabSelected = false;
         m_boxFriend.tabSelected = false;
         m_boxTeam.tabSelected = false;
         if(m_boxNation.selected)
         {
            ChatControl.getInstance().setOutChannel(13);
            setCurChannel(13);
         }
         else if(m_boxSence.selected)
         {
            ChatControl.getInstance().setOutChannel(1);
            setCurChannel(1);
         }
         else if(m_boxWorld.selected)
         {
            ChatControl.getInstance().setOutChannel(0);
            setCurChannel(0);
         }
         else if(m_boxGodCamp.selected)
         {
            ChatControl.getInstance().setOutChannel(12);
            setCurChannel(12);
         }
         else if(m_boxFriend.selected)
         {
            ChatControl.getInstance().setOutChannel(14);
            setCurChannel(14);
         }
         else if(m_boxTeam.selected)
         {
            ChatControl.getInstance().setOutChannel(4);
            setCurChannel(4);
         }
         var _loc1_:ChatEvent = new ChatEvent("chat_id",m_curChannelID);
         dispatchEvent(_loc1_);
      }
      
      public function get curChannelID() : uint
      {
         return m_curChannelID;
      }
      
      public function setBoxVisible(param1:Boolean) : void
      {
         m_boxWorld.visible = param1;
         m_boxSence.visible = param1;
         m_boxNation.visible = param1;
         m_boxGodCamp.visible = param1;
         m_boxFriend.visible = param1;
         m_boxTeam.visible = param1;
      }
   }
}

