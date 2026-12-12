package ui.tanabata
{
   import cfg.Global;
   import control.TimeManage;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import module.ModuleWithProgressBar;
   import soundPlayer.EffectSound;
   import uiComponent.button.F_button;
   import utils.DisplayTool;
   
   public class TanabataAnimation extends ModuleWithProgressBar
   {
      
      private static var m_instance:TanabataAnimation;
      
      private var m_closeBtn:F_button;
      
      private var m_content:MovieClip;
      
      private var m_mcSendHeartItem:MovieClip;
      
      private var m_btnSend:F_button;
      
      private var m_mcHeartVec:Vector.<MovieClip>;
      
      private var m_mcFireBall:MovieClip;
      
      private var m_sendHeart:int;
      
      private var m_reachHeart:int;
      
      private var m_sound:EffectSound;
      
      public function TanabataAnimation()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : TanabataAnimation
      {
         if(!m_instance)
         {
            m_instance = new TanabataAnimation();
         }
         return m_instance;
      }
      
      override public function openPanel() : void
      {
         super.openPanel();
         if(!m_isLoading)
         {
            init();
         }
         if(!m_isComplete)
         {
            return;
         }
         show();
         if(m_content)
         {
            m_content.gotoAndPlay(1);
            DisplayTool.playMovieClip(m_content);
            TimeManage.getInstance().add(23000,nextMusic);
         }
      }
      
      private function nextMusic() : void
      {
         TimeManage.getInstance().remove(nextMusic);
      }
      
      override public function closePanel() : void
      {
         super.closePanel();
         hide();
      }
      
      override public function init() : void
      {
         super.init();
         m_barType = 2;
         loadSwf("TanabataAnimation");
         m_layer = 9;
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_TanabataAnimation_mc") as MovieClip;
         this.initName();
         m_content.x = 475;
         m_content.y = 430;
         m_content.scaleX = 0.8;
         m_content.scaleY = 0.8;
         m_content.addFrameScript(m_content.totalFrames - 1,onClosePanel);
         m_content.addEventListener("OPEN_SEND",onOpenSend);
         addChild(m_content);
         if(m_isComplete)
         {
            openPanel();
         }
      }
      
      private function onOpenSend(param1:Event) : void
      {
         var _loc2_:int = 0;
         this.m_mcSendHeartItem.mouseEnabled = true;
         this.m_mcSendHeartItem.mouseChildren = true;
         m_sendHeart = 0;
         m_reachHeart = 0;
         this.m_btnSend.addEventListener("click",onClickSend);
         _loc2_ = 0;
         while(_loc2_ < 10)
         {
            this.m_mcHeartVec[_loc2_].gotoAndStop(1);
            this.m_mcHeartVec[_loc2_].addEventListener("STOP",onHeartStop);
            _loc2_++;
         }
         this.m_mcFireBall.gotoAndStop(1);
      }
      
      private function onClickSend(param1:Event) : void
      {
         if(this.m_sendHeart < 10)
         {
            this.m_mcHeartVec[this.m_sendHeart].visible = true;
            this.m_mcHeartVec[this.m_sendHeart].gotoAndPlay(1);
            this.m_sendHeart++;
         }
      }
      
      private function onHeartStop(param1:Event) : void
      {
         var _loc2_:int = 0;
         this.m_reachHeart++;
         if(this.m_reachHeart < 10)
         {
            this.m_mcFireBall.gotoAndStop(this.m_reachHeart * 10);
         }
         else
         {
            this.m_content.play();
            this.m_mcSendHeartItem.mouseEnabled = false;
            this.m_mcSendHeartItem.mouseChildren = false;
            m_sendHeart = 0;
            m_reachHeart = 0;
            _loc2_ = 0;
            while(_loc2_ < 10)
            {
               this.m_mcHeartVec[_loc2_].gotoAndStop(1);
               this.m_mcHeartVec[_loc2_].removeEventListener("STOP",onHeartStop);
               _loc2_++;
            }
            this.m_mcFireBall.gotoAndPlay(1);
         }
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_TanabataAnimation_mc") as MovieClip;
         m_mcSendHeartItem = m_content["fla_mcSendHeartItem"] as MovieClip;
         m_btnSend = new F_button(m_content["fla_mcSendHeartItem"]["fla_btnSend"] as SimpleButton);
         this.m_mcHeartVec = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            this.m_mcHeartVec.push(m_content["fla_mcSendHeartItem"]["fla_mcHeart" + (_loc1_ + 1)] as MovieClip);
            this.m_mcHeartVec[_loc1_].visible = false;
            _loc1_++;
         }
         m_mcFireBall = m_content["fla_mcSendHeartItem"]["fla_mcFireBall"] as MovieClip;
         m_mcSendHeartItem.mouseEnabled = false;
         m_mcSendHeartItem.mouseChildren = false;
         m_closeBtn = new F_button(m_content["fla_btnClose"]);
         m_closeBtn.addEventListener("click",onClosePanel);
      }
      
      public function onClosePanel(param1:MouseEvent = null) : void
      {
         closePanel();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         m_content.gotoAndStop(m_content.totalFrames - 1);
         DisplayTool.stopMovieClip(m_content);
         TimeManage.getInstance().remove(nextMusic);
      }
   }
}

