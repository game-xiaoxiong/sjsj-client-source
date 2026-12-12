package ui.login.base
{
   public class RoleNameRenderer extends UserNameRenderer
   {
      
      public function RoleNameRenderer()
      {
         super();
      }
      
      override public function newInstance() : *
      {
         return new RoleNameRenderer();
      }
      
      override protected function initUI() : void
      {
         m_resName = "SJ_CreateRole_NameRenderer";
         super.initUI();
      }
   }
}

