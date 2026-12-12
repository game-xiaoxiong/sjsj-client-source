package ui.tanabata.base
{
   import cfg.Global;
   import control.TweenControl;
   import flash.display.MovieClip;
   
   public class MagpieKing extends Magpie
   {
      
      private var m_mcMagpieKingFly:MovieClip;
      
      private var m_mcHoldThings:MovieClip;
      
      private var m_mcDropThings:MovieClip;
      
      private var m_mcThingsDropping:MovieClip;
      
      public function MagpieKing(param1:int)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         var _loc1_:MovieClip = null;
         super.init();
         m_deadMC.addFrameScript(m_deadMC.totalFrames - 1,this.onPrepared);
         if(m_style > 7)
         {
            this.m_mcHoldThings = m_flyMC["fla_mcMagpieKingFly"]["fla_mcHoldThings"] as MovieClip;
            _loc1_ = Global.g_ResourcesManager.getResForDisObj("SJ_Tanabata_DropThings" + m_style) as MovieClip;
            this.m_mcHoldThings.addChild(_loc1_);
            this.m_mcThingsDropping = m_deadMC["fla_mcThingsDropping"] as MovieClip;
            this.m_mcThingsDropping.stop();
            this.m_mcDropThings = m_deadMC["fla_mcThingsDropping"]["fla_mcDropThings"] as MovieClip;
            _loc1_ = Global.g_ResourcesManager.getResForDisObj("SJ_Tanabata_DropThings" + m_style) as MovieClip;
            this.m_mcDropThings.addChild(_loc1_);
         }
      }
      
      override public function fall() : void
      {
         if(x > 1)
         {
            return;
         }
         m_delayStart = 0;
         y = 80 + 200 * Math.random();
         m_currentTime = -m_delayStart;
         this.setFlyState(true);
         this.refresh(0);
         TweenControl.getInstance().addTween(this);
      }
      
      override public function refresh(param1:int) : void
      {
         m_currentTime += param1;
         x = 1000 - m_currentTime * 0.1;
         if(x < 300)
         {
            this.setFlyState(false);
         }
      }
      
      override public function setFlyState(param1:Boolean) : void
      {
         if(m_isFly == param1)
         {
            return;
         }
         super.setFlyState(param1);
         if(this.m_mcThingsDropping)
         {
            if(m_isFly)
            {
               this.m_mcThingsDropping.gotoAndStop(1);
            }
            else
            {
               this.m_mcThingsDropping.gotoAndPlay(1);
            }
         }
      }
      
      override public function startFly(param1:int = 0) : void
      {
         x = -200;
         this.setFlyState(true);
      }
      
      public function onPrepared() : void
      {
         x = -200;
         this.setFlyState(true);
         TweenControl.getInstance().removeTween(this);
      }
      
      override public function destroy() : void
      {
         if(this.m_mcThingsDropping)
         {
            this.m_mcThingsDropping.stop();
         }
         super.destroy();
      }
   }
}

