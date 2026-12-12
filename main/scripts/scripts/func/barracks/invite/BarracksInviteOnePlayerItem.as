package func.barracks.invite
{
   import control.ui.ChatMessageControl;
   import data.GameData;
   import data.PlayerData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.barracks.godCamp.GodCampControl;
   import render.role.PlayerFashion;
   import ui.commonComponent.CommonSubUI;
   import ui.otherPlayerInfo.OtherPlayerInfoControl;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   import wx.core.UIComponent;
   
   public class BarracksInviteOnePlayerItem extends CommonSubUI
   {
      
      private var m_inviteCallback:Function;
      
      private var m_btnTalk:F_button;
      
      private var m_btnInvite:F_button;
      
      private var m_textLine:F_label;
      
      private var m_textLineDescribe:F_label;
      
      private var m_mcPlayerFashionHolder:MovieClip;
      
      private var m_textPlayerName:F_playerName;
      
      private var m_fasion:PlayerFashion;
      
      private var m_data:PlayerData;
      
      private var m_hasInvite:Boolean;
      
      public function BarracksInviteOnePlayerItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      public function get inviteCallback() : Function
      {
         return m_inviteCallback;
      }
      
      public function set inviteCallback(param1:Function) : void
      {
         m_inviteCallback = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initName();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc1_:GodCampBuildingData = GodCampControl.getInstance().godCampFuncData;
         if(m_cfgIndex - 1 >= _loc1_.applicantPlayerVec.length)
         {
            resetData(null);
         }
         else
         {
            resetData(_loc1_.applicantPlayerVec[m_cfgIndex - 1].playerData);
         }
      }
      
      private function initName() : void
      {
         m_btnTalk = new F_button(m_content["fla_btnTalk"] as SimpleButton);
         m_btnInvite = new F_button(m_content["fla_btnInvite"] as SimpleButton);
         m_textLine = new F_label(m_content["fla_textLine"] as TextField);
         m_textLineDescribe = new F_label(m_content["fla_textLineDescribe"] as TextField);
         m_mcPlayerFashionHolder = m_content["fla_mcPlayerFashionHolder"] as MovieClip;
         m_textPlayerName = new F_playerName(m_content["fla_textPlayerName"] as TextField);
         m_fasion = new PlayerFashion();
         m_fasion.setNationIconVisible(false);
         m_mcPlayerFashionHolder.addChild(m_fasion);
         m_btnInvite.addEventListener("click",onInvite);
         m_btnTalk.addEventListener("click",onTalk);
      }
      
      public function resetData(param1:PlayerData) : void
      {
         if(this.m_data != param1)
         {
            this.m_hasInvite = false;
         }
         this.m_data = param1;
         if(m_data)
         {
            m_textPlayerName.showFrame = true;
            m_textPlayerName.update(m_data);
            m_fasion.reset(m_data);
            if(this.m_hasInvite)
            {
               this.m_btnInvite.enabled = false;
            }
            else
            {
               this.m_btnInvite.enabled = true;
            }
            this.m_btnTalk.enabled = true;
            this.m_textLine.text = String(m_data.line);
            m_textLineDescribe.text = "线";
         }
         else
         {
            this.m_textLine.text = "";
            m_textLineDescribe.text = "";
            this.m_btnTalk.enabled = false;
            this.m_btnInvite.enabled = false;
            m_textPlayerName.update(null);
            m_fasion.reset(null);
         }
      }
      
      private function onInvite(param1:MouseEvent) : void
      {
         if(m_inviteCallback != null)
         {
            m_inviteCallback(this.m_data.id,1);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("已发送邀请，请等待对方回复。");
            BarracksInviteModule.getInstance().requestEnterTeam(this.m_data.id,this.m_data.account,1);
         }
         m_hasInvite = true;
         this.m_btnInvite.enabled = false;
      }
      
      private function onTalk(param1:MouseEvent) : void
      {
         if(this.m_data.id == GameData.g_id)
         {
            PromptControl.getInstance().autoDestroyText("不能与自己交谈");
            return;
         }
         OtherPlayerInfoControl.getInstance().showPlayerInfo(this.m_data,1);
         ChatMessageControl.getInstance().openWindow(this.m_data.name,this.m_data.id);
      }
   }
}

