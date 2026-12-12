package func.sports
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import func.nation.UnitedNationsModule;
   import wx.core.UIComponent;
   
   public class SportsScoreControl
   {
      
      private static var m_instance:SportsScoreControl;
      
      private var m_component:UIComponent;
      
      private var m_content:MovieClip;
      
      private var m_delayScore:Array;
      
      private var m_timer:Timer;
      
      private var m_origionX:int;
      
      public function SportsScoreControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : SportsScoreControl
      {
         if(!m_instance)
         {
            m_instance = new SportsScoreControl();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         m_component = new UIComponent();
         m_component.layer = 10;
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_SportsScore_Mc") as MovieClip;
         m_component.addChild(m_content);
         m_content.x = 500;
         m_content.y = 280;
         (m_content["fla_mcMainView"] as MovieClip).gotoAndStop(1);
         m_origionX = (m_content["fla_mcMainView"]["fla_mcAddScore"] as MovieClip).x;
      }
      
      public function showScore(param1:int) : void
      {
         m_delayScore = [param1];
         Global.g_LocalEvents.addEventListener("EVALUATE_PANEL_OPEN",onOpenEvaluatePanel);
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onOpenEvaluatePanel);
      }
      
      private function onOpenEvaluatePanel(param1:Event) : void
      {
         this.showScoreNow();
         Global.g_LocalEvents.removeEventListener("EVALUATE_PANEL_OPEN",onOpenEvaluatePanel);
         Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onOpenEvaluatePanel);
      }
      
      private function setTimer() : void
      {
         if(!m_timer)
         {
            m_timer = new Timer(4000,1);
            m_timer.addEventListener("timerComplete",onTimerComplete);
            m_timer.start();
         }
      }
      
      private function clearTimer() : void
      {
         if(m_timer)
         {
            m_timer.stop();
            m_timer.removeEventListener("timerComplete",onTimerComplete);
            m_timer = null;
         }
      }
      
      public function onTimerComplete(param1:TimerEvent) : void
      {
         this.onPlayEnd();
      }
      
      private function showScoreNow() : void
      {
         if(!m_delayScore)
         {
            return;
         }
         m_component.show();
         m_content.gotoAndPlay(1);
         this.setTimer();
         this.setContentView();
         m_content.addFrameScript(m_content.totalFrames - 1,onPlayEnd);
      }
      
      private function setContentView() : void
      {
         var _loc1_:int = int(UnitedNationsModule.getInstance().priData[1]);
         (m_content["fla_mcMainView"]["fla_mcAddScore"]["fla_mcScore"]["fla_textScore"] as TextField).text = "+" + m_delayScore[0];
      }
      
      private function onPlayEnd() : void
      {
         m_content.gotoAndStop(1);
         this.clearTimer();
         m_component.hide();
      }
   }
}

