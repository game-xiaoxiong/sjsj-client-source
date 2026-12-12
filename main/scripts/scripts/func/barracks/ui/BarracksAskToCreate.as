package func.barracks.ui
{
   import cfg.Global;
   import data.ButtonLogCfg;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.inviteFriends.Send;
   import ui.inviteFriends.InviteFriendsControl;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class BarracksAskToCreate extends F_window
   {
      
      private var m_level:F_label;
      
      private var m_create:SimpleButton;
      
      private var m_invite:SimpleButton;
      
      private var m_inited:Boolean;
      
      public function BarracksAskToCreate()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_barType = 1;
         moveable = false;
         m_resourceList = ["Barracks_Jion"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
         updatePanel();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Barracks_Jion_Commander") as MovieClip;
         m_level = new F_label(m_mainView["fla_txtLevel"] as TextField);
         m_create = m_mainView["fla_btnCreate"] as SimpleButton;
         m_create.addEventListener("click",onCreate);
         m_invite = m_mainView["fla_btnInvite"] as SimpleButton;
         m_invite.addEventListener("click",onInvite);
         super.createChildren();
         m_inited = true;
         updatePanel();
      }
      
      public function updatePanel() : void
      {
         if(!m_inited)
         {
            return;
         }
         m_level.text = "50";
      }
      
      private function onCreate(param1:MouseEvent) : void
      {
         windowClose();
      }
      
      private function onInvite(param1:MouseEvent) : void
      {
         Send.getInitPanel();
         InviteFriendsControl.getInstance().openPanel();
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.InviteFriend]));
      }
   }
}

