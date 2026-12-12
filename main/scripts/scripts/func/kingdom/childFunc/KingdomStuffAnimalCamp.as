package func.kingdom.childFunc
{
   import data.GameData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.KingdomDataControl;
   import func.unifyTask.UnifyTaskModule;
   import uiComponent.text.F_label;
   
   public class KingdomStuffAnimalCamp extends KingdomStuffItem
   {
      
      private var m_btnAnimal:SimpleButton;
      
      private var m_textLevel:F_label;
      
      public function KingdomStuffAnimalCamp()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnAnimal = m_content["fla_btnAnimal"] as SimpleButton;
         m_textLevel = new F_label(m_content["fla_textLevel"] as TextField);
         m_textLevel.text = "---";
         m_textLevel.bold = true;
         m_btnAnimal.addEventListener("click",onContentClick);
         m_content.x = 725;
         m_content.y = 90;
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
            KingdomModule.getInstance().openAnimalCampPanel();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "KingdomStuff";
         m_mainViewClassName = "KingdomStuff_AnimalCamp";
      }
      
      override protected function abs_update() : void
      {
         super.abs_update();
         m_content.visible = true;
      }
   }
}

