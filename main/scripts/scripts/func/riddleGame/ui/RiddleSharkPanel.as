package func.riddleGame.ui
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.riddleGame.RiddleGameControl;
   import utils.easing.TweenUtil;
   
   public class RiddleSharkPanel
   {
      
      private var m_mainView:MovieClip;
      
      private var m_mcTooth:MovieClip;
      
      public function RiddleSharkPanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         m_mcTooth = m_mainView["fla_mcTooth"];
         m_mcTooth.buttonMode = true;
         m_mcTooth.addEventListener("click",onToothClick);
         m_mainView.x = 2;
         m_mainView.y = 403;
      }
      
      private function onToothClick(param1:MouseEvent) : void
      {
         m_mainView.visible = false;
         TweenUtil.tweenTo(m_mainView,0.5,{"autoAlpha":0});
         RiddleGameControl.getInstance().addFish(3);
         m_mcTooth.removeEventListener("click",onToothClick);
      }
   }
}

