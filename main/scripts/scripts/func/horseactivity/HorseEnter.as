package func.horseactivity
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class HorseEnter
   {
      
      private var m_mcView:MovieClip;
      
      public function HorseEnter(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initView();
      }
      
      private function initView() : void
      {
         m_mcView.addEventListener("click",onClick);
         m_mcView.buttonMode = true;
         m_mcView["fla_mcHorseRun"].visible = false;
         m_mcView["fla_mcHorseStop"].visible = false;
         m_mcView["fla_mcHorseRun"].stop();
         m_mcView["fla_mcHorseStop"].stop();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
      }
      
      public function refresh() : void
      {
      }
   }
}

