package func.orbment.skillAnimation
{
   import Loading.LoadingConf;
   import cfg.Global;
   import cfg.staticCFG;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.PlayerData;
   import data.SoulAvatarData;
   import data.skill.SkillData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class OrbmentSkillAnimation extends UIComponent
   {
      
      private var m_id:int;
      
      private var m_isPlayingAnimation:Boolean;
      
      private var m_playerId:int;
      
      private var m_animationMc:MovieClip;
      
      private var m_skillName:F_label;
      
      private var m_resetBitmap:ResetBitmap;
      
      private var m_waitArr:Array;
      
      private var m_mcSoulWord:MovieClip;
      
      public function OrbmentSkillAnimation(param1:MovieClip, param2:int)
      {
         super();
         m_animationMc = param1;
         m_id = param2;
         m_waitArr = [];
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
      
      public function showAnimation(param1:PlayerData, param2:String, param3:SkillData = null) : void
      {
         var _loc4_:SoulAvatarData = null;
         if(!m_isPlayingAnimation || this.m_playerId != GameData.g_id)
         {
            if(staticCFG.currentFightArea == 0)
            {
               trace("普通场景不播放");
               this.m_waitArr = [];
               return;
            }
            this.show();
            this.m_isPlayingAnimation = true;
            this.m_animationMc.gotoAndPlay(1);
            if(m_animationMc["fla_mcSoulHolder"])
            {
               (this.m_animationMc["fla_mcSoulHolder"] as MovieClip).addChild(m_resetBitmap);
            }
            if(param3)
            {
               m_resetBitmap.getBitmapDataByStr("avatar_touxiang_bsx_" + param3.id);
               m_resetBitmap.x = 0;
               m_resetBitmap.y = 0;
               m_resetBitmap.scaleX = 1;
            }
            else
            {
               _loc4_ = DataSoulAvatarControl.getInstance().getSoulAvata(param1.soulID);
               if(param1.skinItem > 0)
               {
                  m_resetBitmap.getBitmapDataByStr(_loc4_.gaineName + "_" + param1.skinItem);
               }
               else
               {
                  m_resetBitmap.getBitmapDataByStr(_loc4_.gaineName);
               }
               m_resetBitmap.x = _loc4_.orbmentSkillX;
               m_resetBitmap.y = _loc4_.orbmentSkillY;
               if(_loc4_.orbmentSkillDir == -1)
               {
                  m_resetBitmap.scaleX = -1;
               }
               else
               {
                  m_resetBitmap.scaleX = 1;
               }
            }
            this.m_skillName.text = param2;
            this.m_animationMc.addEventListener("STOP",onAnimationStop);
         }
         else
         {
            m_waitArr.push([param1,param2]);
         }
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
      }
      
      private function onAnimationStop(param1:Event) : void
      {
         trace("星魂技能动画结束");
         this.m_isPlayingAnimation = false;
         var _loc2_:Array = m_waitArr.shift();
         if(_loc2_)
         {
            this.showAnimation(_loc2_[0],_loc2_[1]);
         }
         else
         {
            this.hide();
         }
      }
      
      private function stopAnimation() : void
      {
         this.hide();
         this.m_animationMc.stop();
         this.m_isPlayingAnimation = false;
         Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
         m_waitArr = [];
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         this.stopAnimation();
      }
   }
}

