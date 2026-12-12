package func.kingdom.killGhost
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.Event;
   import uiComponent.window.ResetUIComponent;
   import utils.DisplayTool;
   
   public class RunningAnimation extends ResetUIComponent
   {
      
      public static var g_runningAnimation:RunningAnimation;
      
      private static var m_callBack:Function;
      
      private var m_animation:MovieClip;
      
      public function RunningAnimation()
      {
         super();
         this.layer = 9;
      }
      
      public static function start(param1:Function) : void
      {
         if(!g_runningAnimation)
         {
            g_runningAnimation = new RunningAnimation();
         }
         m_callBack = param1;
         g_runningAnimation.show();
      }
      
      override public function show() : void
      {
         super.show();
         this.startPlay();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 1;
         m_resourceList = ["Kingdom"];
      }
      
      override protected function createChildren() : void
      {
         m_animation = Global.g_ResourcesManager.getResForDisObj("Kingdom_Loading_Mc") as MovieClip;
         this.addChild(m_animation);
         m_animation.stop();
         this.startPlay();
      }
      
      private function startPlay() : void
      {
         if(!this.m_loadCompleted)
         {
            return;
         }
         DisplayTool.playMovieClip(m_animation);
         m_animation.gotoAndPlay(1);
         m_animation.addEventListener("STOP",onLoadingComplete);
      }
      
      private function onLoadingComplete(param1:Event) : void
      {
         DisplayTool.stopMovieClip(m_animation);
         if(m_callBack != null)
         {
            m_callBack();
         }
         this.hide();
      }
   }
}

