package ui.tanabata.base
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class Magpie extends Sprite implements ITween
   {
      
      protected var m_flyMC:MovieClip;
      
      protected var m_deadMC:MovieClip;
      
      protected var m_style:int;
      
      protected var m_currentTime:int;
      
      protected var m_delayStart:int;
      
      protected var m_isFly:Boolean;
      
      public function Magpie(param1:int)
      {
         super();
         this.m_style = param1;
         this.init();
      }
      
      protected function init() : void
      {
         var _loc1_:int = this.m_style > 7 ? 8 : this.m_style;
         this.m_flyMC = Global.g_ResourcesManager.getResForDisObj("SJ_Tanabata_Magpie" + _loc1_ + "_Fly") as MovieClip;
         this.m_deadMC = Global.g_ResourcesManager.getResForDisObj("SJ_Tanabata_Magpie" + _loc1_ + "_Dead") as MovieClip;
         this.m_flyMC.stop();
         this.m_deadMC.stop();
         this.m_flyMC.visible = false;
         this.m_deadMC.visible = false;
         addChild(this.m_deadMC);
         addChild(this.m_flyMC);
      }
      
      public function setFlyState(param1:Boolean) : void
      {
         if(this.m_isFly == param1)
         {
            return;
         }
         this.m_isFly = param1;
         if(this.m_isFly)
         {
            this.m_flyMC.gotoAndPlay(1);
            this.m_flyMC.visible = true;
            this.m_deadMC.gotoAndStop(1);
            this.m_deadMC.visible = false;
         }
         else
         {
            this.m_flyMC.gotoAndStop(1);
            this.m_flyMC.visible = false;
            this.m_deadMC.gotoAndPlay(1);
            this.m_deadMC.visible = true;
         }
      }
      
      public function get style() : int
      {
         return this.m_style;
      }
      
      public function isFly() : Boolean
      {
         return this.m_isFly;
      }
      
      public function startFly(param1:int = 0) : void
      {
         this.m_delayStart = param1;
         y = 80 + 200 * Math.random();
         this.m_currentTime = -this.m_delayStart;
         this.setFlyState(true);
         this.refresh(0);
         TweenControl.getInstance().addTween(this);
      }
      
      public function fall() : void
      {
         this.setFlyState(false);
         this.m_deadMC.addFrameScript(this.m_deadMC.totalFrames - 1,this.onFallDownOver);
      }
      
      public function refresh(param1:int) : void
      {
         this.m_currentTime += param1;
         x = 1000 - this.m_currentTime * 0.1;
         if(x < 0)
         {
            this.onCompleted();
         }
      }
      
      private function onFallDownOver() : void
      {
         this.startFly();
      }
      
      private function onCompleted() : void
      {
         this.startFly();
      }
      
      public function destroy() : void
      {
         TweenControl.getInstance().removeTween(this);
         this.m_flyMC.gotoAndStop(1);
         this.m_flyMC.visible = false;
         this.m_deadMC.gotoAndStop(1);
         this.m_deadMC.visible = false;
         this.m_isFly = false;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

