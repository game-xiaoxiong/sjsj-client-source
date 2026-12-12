package func.repeatEffect
{
   import cfg.Global;
   import flash.display.MovieClip;
   import utils.DisplayTool;
   
   public class RepeatEffectSpring extends BaseRepeatEffect
   {
      
      private var m_mcEffect:MovieClip;
      
      public function RepeatEffectSpring()
      {
         super();
         this.loadSwf("KingdomEffectSpring");
      }
      
      override protected function initAfterLoaded() : void
      {
         m_mcEffect = Global.g_ResourcesManager.getResForDisObj("Fla_Spring_Background_Mc") as MovieClip;
         m_mcEffect.mouseEnabled = false;
         m_mcEffect.mouseChildren = false;
         this.addChild(m_mcEffect);
      }
      
      override public function start() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         DisplayTool.playMovieClip(m_mcEffect);
      }
      
      override public function stop() : void
      {
         DisplayTool.stopMovieClip(m_mcEffect);
      }
   }
}

