package ui.compete
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import ui.prompt.PromptControl;
   import wx.core.UIComponent;
   
   public class CompeteAnimation extends UIComponent implements ITween
   {
      
      private var m_roundAnimation:MovieClip;
      
      private var m_drawAnimation:MovieClip;
      
      private var m_winAnimation:MovieClip;
      
      private var m_timeOutAnimation:MovieClip;
      
      private var m_perfectAnimation:MovieClip;
      
      private var m_goAnimation:MovieClip;
      
      private var m_finalAnimation:MovieClip;
      
      private var m_mcTurnNum:MovieClip;
      
      private var m_loseAnimation:MovieClip;
      
      private var m_blackBoard:Sprite;
      
      private var m_alphaCount:int;
      
      private var m_isPlayingBlack:Boolean;
      
      private var m_countbackAmimation:MovieClip;
      
      public function CompeteAnimation()
      {
         super();
         this.layer = 9;
         initName();
      }
      
      private function initName() : void
      {
         m_roundAnimation = Global.g_ResourcesManager.getResForDisObj("Fla_CompeteRoundAnimation_mc") as MovieClip;
         if(m_roundAnimation == null)
         {
            return;
         }
         m_mcTurnNum = m_roundAnimation["fla_mcTurnNum"] as MovieClip;
         m_drawAnimation = Global.g_ResourcesManager.getResForDisObj("Fla_CompeteDraw_mc") as MovieClip;
         m_winAnimation = Global.g_ResourcesManager.getResForDisObj("Fla_CompeteWin_mc") as MovieClip;
         m_timeOutAnimation = Global.g_ResourcesManager.getResForDisObj("Fla_CompeteTimeOut_mc") as MovieClip;
         m_perfectAnimation = Global.g_ResourcesManager.getResForDisObj("Fla_CompetePerfect_mc") as MovieClip;
         m_goAnimation = Global.g_ResourcesManager.getResForDisObj("Fla_CompeteGo_mc") as MovieClip;
         m_finalAnimation = Global.g_ResourcesManager.getResForDisObj("Fla_CompeteFinal_mc") as MovieClip;
         m_loseAnimation = Global.g_ResourcesManager.getResForDisObj("Fla_CompeteLose_mc") as MovieClip;
         m_countbackAmimation = Global.g_ResourcesManager.getResForDisObj("Fla_CompeteCountBack_mc") as MovieClip;
         m_blackBoard = new Sprite();
         this.addAll();
         this.hideAll();
         this.stopAll();
      }
      
      private function hideAll() : void
      {
         try
         {
            m_finalAnimation.visible = false;
            m_roundAnimation.visible = false;
            m_perfectAnimation.visible = false;
            m_goAnimation.visible = false;
            m_countbackAmimation.visible = false;
            m_drawAnimation.visible = false;
            m_winAnimation.visible = false;
            m_timeOutAnimation.visible = false;
            this.m_blackBoard.visible = false;
            m_loseAnimation.visible = false;
         }
         catch(error:Error)
         {
            PromptControl.getInstance().debugText("CompeteAnimation.hideAll报错",1);
         }
      }
      
      private function stopAll() : void
      {
         m_finalAnimation.stop();
         m_roundAnimation.stop();
         m_perfectAnimation.stop();
         m_goAnimation.stop();
         m_countbackAmimation.stop();
         m_mcTurnNum.stop();
         m_drawAnimation.stop();
         m_winAnimation.stop();
         m_timeOutAnimation.stop();
         m_loseAnimation.stop();
         TweenControl.getInstance().removeTween(this);
         m_isPlayingBlack = false;
      }
      
      private function addAll() : void
      {
         this.addChild(m_finalAnimation);
         this.addChild(m_roundAnimation);
         this.addChild(m_perfectAnimation);
         this.addChild(m_goAnimation);
         this.addChild(m_countbackAmimation);
         this.addChild(m_drawAnimation);
         this.addChild(m_winAnimation);
         this.addChild(m_timeOutAnimation);
         this.addChild(this.m_blackBoard);
         this.addChild(m_loseAnimation);
         m_blackBoard.graphics.beginFill(0,1);
         m_blackBoard.graphics.drawRect(0,0,1000,560);
         m_blackBoard.graphics.endFill();
         m_roundAnimation.x = 440;
         m_roundAnimation.y = 182;
         m_drawAnimation.x = 313;
         m_drawAnimation.y = 158;
         m_winAnimation.x = 190;
         m_winAnimation.y = 160;
         m_timeOutAnimation.x = 260;
         m_timeOutAnimation.y = 295;
         m_timeOutAnimation.scaleX = 0.58;
         m_timeOutAnimation.scaleY = 0.58;
         m_finalAnimation.x = 464;
         m_finalAnimation.y = 211;
         m_finalAnimation.scaleX = 0.68;
         m_finalAnimation.scaleY = 0.75;
         m_perfectAnimation.x = 194;
         m_perfectAnimation.y = 157;
         m_goAnimation.x = 400;
         m_goAnimation.y = 186;
         m_countbackAmimation.x = 400;
         m_countbackAmimation.y = 180;
         this.m_loseAnimation.x = 190;
         this.m_loseAnimation.y = 160;
      }
      
      public function playRound(param1:int) : void
      {
         this.show();
         this.hideAll();
         this.stopAll();
         this.m_roundAnimation.visible = true;
         this.m_mcTurnNum.gotoAndStop(param1 + 1);
         this.m_roundAnimation.gotoAndPlay(1);
         this.m_roundAnimation.addFrameScript(this.m_roundAnimation.totalFrames - 1,onAnimationEnd);
      }
      
      public function playGo() : void
      {
         this.show();
         this.hideAll();
         this.stopAll();
         this.m_goAnimation.visible = true;
         this.m_goAnimation.gotoAndPlay(1);
         this.m_goAnimation.addFrameScript(this.m_goAnimation.totalFrames - 1,onAnimationEnd);
      }
      
      public function playCountBack() : void
      {
         this.show();
         this.hideAll();
         this.stopAll();
         this.m_countbackAmimation.visible = true;
         this.m_countbackAmimation.gotoAndPlay(1);
         this.m_countbackAmimation.addFrameScript(this.m_countbackAmimation.totalFrames - 1,onAnimationEnd);
      }
      
      public function playRightWin() : void
      {
         this.show();
         this.hideAll();
         this.stopAll();
         this.m_winAnimation.visible = true;
         this.m_winAnimation.x = 590;
         this.m_winAnimation.y = 100;
         this.m_winAnimation.gotoAndPlay(1);
         this.m_winAnimation.addFrameScript(this.m_winAnimation.totalFrames - 1,onAnimationEnd);
      }
      
      public function playLeftWin() : void
      {
         this.show();
         this.hideAll();
         this.stopAll();
         this.m_winAnimation.visible = true;
         this.m_winAnimation.x = -10;
         this.m_winAnimation.y = 100;
         this.m_winAnimation.gotoAndPlay(1);
         this.m_winAnimation.addFrameScript(this.m_winAnimation.totalFrames - 1,onAnimationEnd);
      }
      
      public function playDraw() : void
      {
         this.show();
         this.hideAll();
         this.stopAll();
         this.m_drawAnimation.visible = true;
         this.m_drawAnimation.gotoAndPlay(1);
         this.m_drawAnimation.addFrameScript(this.m_drawAnimation.totalFrames - 1,onAnimationEnd);
      }
      
      public function playTimeout() : void
      {
         this.show();
         this.hideAll();
         this.stopAll();
         this.m_timeOutAnimation.visible = true;
         this.m_timeOutAnimation.gotoAndPlay(1);
         this.m_timeOutAnimation.addFrameScript(this.m_timeOutAnimation.totalFrames - 1,onAnimationEnd);
      }
      
      public function playFinal() : void
      {
         this.show();
         this.hideAll();
         this.stopAll();
         this.m_finalAnimation.visible = true;
         this.m_finalAnimation.gotoAndPlay(1);
         this.m_finalAnimation.addFrameScript(this.m_finalAnimation.totalFrames - 1,onAnimationEnd);
      }
      
      public function onAnimationEnd() : void
      {
         this.hide();
         this.hideAll();
         this.stopAll();
         this.dispatchEvent(new Event("complete"));
      }
      
      public function playWin() : void
      {
         this.show();
         this.hideAll();
         this.stopAll();
         this.m_winAnimation.visible = true;
         this.m_winAnimation.gotoAndPlay(1);
         this.m_winAnimation.addFrameScript(this.m_winAnimation.totalFrames - 1,onAnimationEnd);
      }
      
      public function playLose() : void
      {
         this.show();
         this.hideAll();
         this.stopAll();
         this.m_loseAnimation.visible = true;
         this.m_loseAnimation.gotoAndPlay(1);
         this.m_loseAnimation.addFrameScript(this.m_loseAnimation.totalFrames - 1,onAnimationEnd);
      }
      
      public function playBlack() : void
      {
         this.show();
         this.hideAll();
         this.stopAll();
         this.m_blackBoard.visible = true;
         TweenControl.getInstance().addTween(this);
         m_alphaCount = 0;
         m_isPlayingBlack = true;
         this.m_blackBoard.alpha = 0.5;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         m_alphaCount += param1;
         if(m_alphaCount <= 500)
         {
            this.m_blackBoard.alpha = 0.5 + m_alphaCount / 1000;
         }
         else if(m_alphaCount <= 1700)
         {
            this.m_blackBoard.alpha = 1 - (m_alphaCount - 500) / 1200;
         }
         else
         {
            this.onAnimationEnd();
         }
      }
      
      public function showWin(param1:int = -1) : void
      {
         this.show();
         this.hideAll();
         this.stopAll();
         this.m_winAnimation.visible = true;
         switch(param1 - -1)
         {
            case 0:
               m_winAnimation.x = 190;
               m_winAnimation.y = 160;
               break;
            case 1:
               this.m_winAnimation.x = -140;
               this.m_winAnimation.y = 90;
               break;
            case 2:
               this.m_winAnimation.x = 516;
               this.m_winAnimation.y = 90;
         }
         this.m_winAnimation.gotoAndPlay(1);
         this.m_winAnimation.addFrameScript(this.m_winAnimation.totalFrames - 1,onHoldWin);
      }
      
      public function showLeftWin() : void
      {
         this.show();
         this.hideAll();
         this.stopAll();
         this.m_winAnimation.visible = true;
         this.m_winAnimation.x = -10;
         this.m_winAnimation.y = 100;
         this.m_winAnimation.gotoAndPlay(1);
         this.m_winAnimation.addFrameScript(this.m_winAnimation.totalFrames - 1,onAnimationEnd);
      }
      
      public function showLose() : void
      {
         this.show();
         this.hideAll();
         this.stopAll();
         this.m_loseAnimation.visible = true;
         this.m_loseAnimation.gotoAndPlay(1);
         this.m_loseAnimation.addFrameScript(this.m_loseAnimation.totalFrames - 1,onHoldLose);
      }
      
      public function onHoldLose() : void
      {
         this.m_loseAnimation.addFrameScript(this.m_loseAnimation.totalFrames - 1,null);
         this.m_loseAnimation.gotoAndStop(this.m_loseAnimation.totalFrames - 1);
      }
      
      public function showPerfect() : void
      {
         this.show();
         this.hideAll();
         this.stopAll();
         this.m_perfectAnimation.visible = true;
         this.m_perfectAnimation.gotoAndPlay(1);
         this.m_perfectAnimation.addFrameScript(this.m_perfectAnimation.totalFrames - 1,onHoldPerfect);
      }
      
      private function onHoldPerfect() : void
      {
         this.m_perfectAnimation.addFrameScript(this.m_perfectAnimation.totalFrames - 1,null);
         this.m_perfectAnimation.gotoAndStop(this.m_perfectAnimation.totalFrames - 1);
      }
      
      private function onHoldWin() : void
      {
         this.m_winAnimation.addFrameScript(this.m_winAnimation.totalFrames - 1,null);
         this.m_winAnimation.gotoAndStop(this.m_winAnimation.totalFrames - 1);
      }
      
      public function get isPlayingBlack() : Boolean
      {
         return m_isPlayingBlack;
      }
      
      override public function hide() : void
      {
         this.hideAll();
         this.stopAll();
         super.hide();
      }
   }
}

