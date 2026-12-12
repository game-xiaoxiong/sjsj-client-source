package func.kingdom.childFunc
{
   import data.GameData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.MieMieYear.MieMieYearControl;
   import func.kingdom.data.KingdomDataControl;
   import func.unifyTask.UnifyTaskModule;
   
   public class KingdomStuffMieMieYear extends KingdomStuffItem
   {
      
      private var m_btnTree:SimpleButton;
      
      public function KingdomStuffMieMieYear()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnTree = m_content["fla_btnTree"] as SimpleButton;
         m_btnTree.addEventListener("click",onContentClick);
         m_content.x = 465;
         m_content.y = 170;
      }
      
      private function onContentClick(param1:MouseEvent) : void
      {
         if(m_curData && m_curData.playerData.id == GameData.me.id)
         {
            if(!KingdomDataControl.m_ifAllRecover)
            {
               UnifyTaskModule.getInstance().requestEnterOnePass(0);
               return;
            }
         }
         MieMieYearControl.getInstance().otherKingdomData = m_curData;
         MieMieYearControl.getInstance().openPanel(21);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "KingdomStuff";
         m_mainViewClassName = "KingdomStuff_MieMieYear";
      }
      
      override protected function abs_update() : void
      {
         super.abs_update();
         m_content.visible = true;
      }
   }
}

