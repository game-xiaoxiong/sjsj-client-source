package func.dragonVally.ui.dragonValley.dragonMedal
{
   import flash.display.MovieClip;
   import uiComponent.window.WindowPage;
   
   public class TabPageDragonMedal extends WindowPage
   {
      
      private var m_condition:MedalCondition;
      
      private var m_lottery:MedalLottery;
      
      public function TabPageDragonMedal(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      private function initPanel() : void
      {
         m_condition = new MedalCondition(m_content["fla_mcCondition"] as MovieClip);
         m_lottery = new MedalLottery(m_content["fla_mcLottery"] as MovieClip);
      }
      
      override protected function initName() : void
      {
         super.initName();
         initPanel();
      }
      
      override public function refresh(param1:int) : void
      {
         super.refresh(param1);
         m_condition.refresh();
         m_lottery.refresh();
      }
      
      override public function addInit() : void
      {
         super.addInit();
      }
      
      override public function removeInit() : void
      {
         super.removeInit();
      }
   }
}

