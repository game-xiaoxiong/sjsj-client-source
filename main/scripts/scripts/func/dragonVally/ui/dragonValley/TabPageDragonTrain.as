package func.dragonVally.ui.dragonValley
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.dragonVally.DragonVallyModule;
   import uiComponent.window.WindowPage;
   
   public class TabPageDragonTrain extends WindowPage
   {
      
      private var m_btnGo:SimpleButton;
      
      public function TabPageDragonTrain(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         super.initName();
         m_btnGo = m_content["fla_btnGo"];
         m_btnGo.addEventListener("click",onMouseClick);
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         this.hide();
         DragonVallyModule.getInstance().openDragonCampPanel();
      }
      
      override public function addInit() : void
      {
         super.addInit();
      }
      
      override public function removeInit() : void
      {
         super.removeInit();
      }
      
      override public function refresh(param1:int) : void
      {
         super.refresh(param1);
      }
   }
}

