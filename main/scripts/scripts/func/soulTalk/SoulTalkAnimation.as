package func.soulTalk
{
   import Loading.LoadingConf;
   import cfg.Global;
   import cfg.staticCFG;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.SoulAvatarData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class SoulTalkAnimation extends UIComponent
   {
      
      private var m_isPlayingAnimation:Boolean;
      
      private var m_playerId:int;
      
      private var m_animationMc:MovieClip;
      
      private var m_skillName:F_label;
      
      private var m_resetBitmap:ResetBitmap;
      
      private var m_mcSoulWord:MovieClip;
      
      public function SoulTalkAnimation(param1:MovieClip)
      {
         super();
         m_animationMc = param1;
         initName();
         if(LoadingConf.g_isMobile)
         {
            this.layer = 7;
         }
      }
      
      public function initName() : void
      {
         this.addChild(this.m_animationMc);
         m_resetBitmap = new ResetBitmap();
         (this.m_animationMc["fla_mcSoulHolder"] as MovieClip).addChild(m_resetBitmap);
         m_mcSoulWord = this.m_animationMc["fla_mcSoulWord"] as MovieClip;
         this.m_animationMc.stop();
         m_skillName = new F_label(m_mcSoulWord["fla_txtSoulWordText"]);
      }
      
      public function showAnimation(param1:int, param2:String) : void
      {
         var _loc3_:SoulAvatarData = null;
         if(staticCFG.currentFightArea == 0)
         {
            trace("普通场景不播放");
            return;
         }
         this.show();
         this.m_isPlayingAnimation = true;
         this.m_animationMc.gotoAndPlay(1);
         if(m_animationMc["fla_mcSoulHolder"])
         {
            (this.m_animationMc["fla_mcSoulHolder"] as MovieClip).addChild(m_resetBitmap);
         }
         _loc3_ = DataSoulAvatarControl.getInstance().getSoulAvata(param1);
         m_resetBitmap.getBitmapDataByStr(_loc3_.gaineName);
         m_resetBitmap.x = _loc3_.orbmentSkillX;
         m_resetBitmap.y = _loc3_.orbmentSkillY;
         if(_loc3_.orbmentSkillDir == -1)
         {
            m_resetBitmap.scaleX = -1;
         }
         else
         {
            m_resetBitmap.scaleX = 1;
         }
         this.m_skillName.text = param2;
         this.m_animationMc.addEventListener("STOP",onAnimationStop);
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
      }
      
      private function onAnimationStop(param1:Event) : void
      {
         trace("星魂技能动画结束");
         this.m_isPlayingAnimation = false;
         this.hide();
      }
      
      private function stopAnimation() : void
      {
         this.hide();
         this.m_animationMc.stop();
         this.m_isPlayingAnimation = false;
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         this.stopAnimation();
      }
   }
}

