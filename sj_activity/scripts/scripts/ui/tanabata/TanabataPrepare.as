package ui.tanabata
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import module.ActivityState;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class TanabataPrepare extends F_window implements ITween
   {
      
      private var m_countDown:F_label;
      
      private var m_enterBtn:F_button;
      
      private var m_state:ActivityState;
      
      public function TanabataPrepare()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_resourceList = ["TanabataDrums"];
         hasMask = true;
         m_barType = 2;
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Tanabata_Prepare") as MovieClip;
         this.m_countDown = new F_label(m_mainView["fla_textCountDown"]);
         this.m_enterBtn = new F_button(m_mainView["fla_btnEnter"]);
         this.m_enterBtn.addEventListener(MouseEvent.CLICK,this.onEnterClick);
         super.createChildren();
      }
      
      private function onEnterClick(param1:MouseEvent) : void
      {
         TanabataControl.getInstance().openDrums();
         hide();
      }
      
      override public function show() : void
      {
         super.show();
         move(200,80);
         this.m_state = TanabataControl.getInstance().state;
         TweenControl.getInstance().addTween(this);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(!this.m_state)
         {
            return;
         }
         if(!this.m_countDown)
         {
            return;
         }
         if(this.m_state.state != ActivityState.statePrepare)
         {
            this.m_countDown.text = "0";
            return;
         }
         this.m_countDown.text = int(this.m_state.countDownNum / 1000).toString();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         TweenControl.getInstance().removeTween(this);
      }
   }
}

