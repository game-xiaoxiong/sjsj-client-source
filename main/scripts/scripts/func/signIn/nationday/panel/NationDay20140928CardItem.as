package func.signIn.nationday.panel
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import uiComponent.F_displayPlugin;
   
   public class NationDay20140928CardItem extends F_displayPlugin
   {
      
      private var m_mcTurnOn:MovieClip;
      
      private var m_mcTurnOff:MovieClip;
      
      private var m_status:int;
      
      private var m_isTurnning:Boolean;
      
      public function NationDay20140928CardItem(param1:MovieClip)
      {
         super(param1);
         initUI();
      }
      
      public function get status() : int
      {
         return m_status;
      }
      
      public function set status(param1:int) : void
      {
         m_status = param1;
      }
      
      public function get isTurnning() : Boolean
      {
         return m_isTurnning;
      }
      
      private function initUI() : void
      {
         m_mcTurnOn = m_displayObject["fla_mcTurnOn"] as MovieClip;
         m_mcTurnOff = m_displayObject["fla_mcTurnOff"] as MovieClip;
         (m_mcTurnOn["fla_mcHolder"] as MovieClip).stop();
         (m_mcTurnOff["fla_mcHolder"] as MovieClip).stop();
         m_mcTurnOn.visible = false;
         m_mcTurnOff.visible = false;
         m_mcTurnOn.stop();
         m_mcTurnOff.stop();
         m_mcTurnOn.addEventListener("complete",onComplete);
         m_mcTurnOff.addEventListener("complete",onComplete);
      }
      
      private function onComplete(param1:Event) : void
      {
         m_isTurnning = false;
      }
      
      public function flipUp() : void
      {
         if(m_status == 1)
         {
            m_status = 0;
            m_isTurnning = true;
            m_mcTurnOff.visible = false;
            m_mcTurnOn.visible = true;
            m_mcTurnOn.gotoAndPlay(1);
         }
      }
      
      public function flipDown() : void
      {
         if(m_status == 0)
         {
            m_status = 1;
            m_isTurnning = true;
            m_mcTurnOff.visible = true;
            m_mcTurnOn.visible = false;
            m_mcTurnOff.gotoAndPlay(1);
         }
      }
      
      public function changeStatus() : void
      {
         if(m_status == 1)
         {
            flipUp();
         }
         else
         {
            flipDown();
         }
      }
      
      public function set cardValue(param1:int) : void
      {
         (m_mcTurnOn["fla_mcHolder"] as MovieClip).gotoAndStop(param1);
         (m_mcTurnOff["fla_mcHolder"] as MovieClip).gotoAndStop(param1);
      }
   }
}

