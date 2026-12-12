package ui.pk
{
   import control.prompt.PromptWindowControl;
   import data.IroleData;
   import ui.PopUpControl;
   import ui.pk.window.WindowPKInviteRole;
   
   public final class PKInviteWindowControl
   {
      
      private static var g_instance:PKInviteWindowControl;
      
      private var m_inviteRole:WindowPKInviteRole;
      
      public function PKInviteWindowControl()
      {
         super();
         if(g_instance)
         {
            throw Error("error!!");
         }
         this.init();
      }
      
      public static function getInstance() : PKInviteWindowControl
      {
         if(!g_instance)
         {
            g_instance = new PKInviteWindowControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         this.m_inviteRole = new WindowPKInviteRole();
      }
      
      public function setInvitePKRoleTimeOut() : void
      {
         this.m_inviteRole.setTimeOut();
      }
      
      public function openInvitePKRole(param1:IroleData) : void
      {
         if(PromptWindowControl.getInstance().isLock())
         {
            return;
         }
         this.m_inviteRole.update(param1);
         if(!this.m_inviteRole.isPopUp)
         {
            this.m_inviteRole.move(340,125);
            PopUpControl.addPopUp(this.m_inviteRole);
         }
      }
      
      public function closeInvitePKRole() : void
      {
         if(this.m_inviteRole.isPopUp)
         {
            m_inviteRole.windowClose();
         }
      }
      
      public function closeInvitePKInfo() : void
      {
      }
      
      public function closeInvitePKTeam() : void
      {
      }
      
      public function closeAllWindowPKInvite() : void
      {
         this.closeInvitePKRole();
         this.closeInvitePKInfo();
         this.closeInvitePKTeam();
      }
   }
}

