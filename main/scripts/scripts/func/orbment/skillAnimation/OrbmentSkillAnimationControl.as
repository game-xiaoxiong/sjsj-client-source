package func.orbment.skillAnimation
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.compete.CompeteModule;
   import data.GameData;
   import data.PlayerData;
   import data.skill.SkillData;
   import flash.display.MovieClip;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   
   public class OrbmentSkillAnimationControl
   {
      
      private static var g_instance:OrbmentSkillAnimationControl;
      
      private var m_leftAnimation:OrbmentSkillAnimation;
      
      private var m_rightAnimation:OrbmentSkillAnimation;
      
      public function OrbmentSkillAnimationControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("OrbmentSkillAnimationControl是单例");
         }
      }
      
      public static function getInstance() : OrbmentSkillAnimationControl
      {
         if(g_instance == null)
         {
            g_instance = new OrbmentSkillAnimationControl();
         }
         return g_instance;
      }
      
      public function showAnimation(param1:PlayerData, param2:SkillData) : void
      {
         if(staticCFG.currentFightArea == 0)
         {
            trace("普通场景不播放");
            return;
         }
         if(staticCFG.isPkMode)
         {
            if(param1.id != GameData.g_id && param1.currentOrbmentSkill != param2.id)
            {
               param1.currentOrbmentSkill = param2.id;
               CompeteModule.getInstance().hasShowOrbmentSkill = true;
               RoleInfoManager.updateOtherOrbmentInfo(param1);
            }
            if(CompeteModule.getInstance().checkPosition() == 0)
            {
               if(param1.id == GameData.g_id)
               {
                  this.showLeft(param1,param2.name);
               }
               else
               {
                  this.showRight(param1,param2.name);
               }
            }
            else if(CompeteModule.getInstance().checkPosition() == 1)
            {
               if(param1.id == GameData.g_id)
               {
                  this.showRight(param1,param2.name);
               }
               else
               {
                  this.showLeft(param1,param2.name);
               }
            }
            else if(CompeteModule.getInstance().checkPosition() == 2)
            {
               if(param1.social <= 1)
               {
                  this.showLeft(param1,param2.name);
               }
               else
               {
                  this.showRight(param1,param2.name);
               }
            }
         }
         else if(param2.boxid == 10)
         {
            this.showLeft(param1,param2.name,param2);
         }
         else
         {
            this.showLeft(param1,param2.name);
         }
      }
      
      public function showSummonAnimation(param1:PlayerData, param2:String) : void
      {
         this.showLeft(param1,param2);
      }
      
      private function showLeft(param1:PlayerData, param2:String, param3:SkillData = null) : void
      {
         var _loc4_:MovieClip = null;
         trace("左侧播放星魂技能动画");
         if(!m_leftAnimation)
         {
            _loc4_ = Global.g_ResourcesManager.getResForDisObj("Fla_OrbmentSKillAnimation_Mc") as MovieClip;
            if(!_loc4_)
            {
               PromptControl.getInstance().debugText("Fla_OrbmentSKillAnimation_Mc资源没有加载好");
               return;
            }
            m_leftAnimation = new OrbmentSkillAnimation(_loc4_,1);
         }
         m_leftAnimation.showAnimation(param1,param2,param3);
      }
      
      private function showRight(param1:PlayerData, param2:String) : void
      {
         var _loc3_:MovieClip = null;
         trace("右侧播放星魂技能动画");
         if(!m_rightAnimation)
         {
            _loc3_ = Global.g_ResourcesManager.getResForDisObj("Fla_OrbmentSKillAnimationRight_Mc") as MovieClip;
            if(!_loc3_)
            {
               PromptControl.getInstance().debugText("Fla_OrbmentSKillAnimationRight_Mc资源没有加载好");
               return;
            }
            m_rightAnimation = new OrbmentSkillAnimation(_loc3_,1);
         }
         m_rightAnimation.showAnimation(param1,param2);
      }
   }
}

