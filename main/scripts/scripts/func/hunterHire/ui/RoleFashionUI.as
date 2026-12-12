package func.hunterHire.ui
{
   import data.GameData;
   import flash.display.MovieClip;
   import render.role.PlayerFashion;
   
   public class RoleFashionUI
   {
      
      private var m_content:MovieClip;
      
      private var m_fashion:PlayerFashion;
      
      public function RoleFashionUI(param1:MovieClip)
      {
         super();
         m_content = param1;
         updateRoleFunction();
      }
      
      public function updateRoleFunction() : void
      {
         m_fashion = new PlayerFashion();
         m_fashion.reset(GameData.me);
         m_fashion.setNationIconPosition(-58,-24);
         (m_content["fla_mcPlayerHolder"] as MovieClip).addChild(m_fashion);
      }
   }
}

