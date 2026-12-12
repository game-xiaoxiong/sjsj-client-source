package func.halloween2013.animation
{
   import cfg.Global;
   import com.utils.DisplayUtil;
   import flash.display.MovieClip;
   import uiComponent.window.ResetUIComponent;
   import utils.baseAnimation.event.AnimationEvent;
   
   public class FrightenAnimationPanel extends ResetUIComponent
   {
      
      private var m_backGround:MovieClip;
      
      private var m_animationArr:Array = [];
      
      private var m_type:int;
      
      private var m_soulId:int;
      
      private var m_callback:Function;
      
      public function FrightenAnimationPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         this.layer = 9;
         m_barType = 2;
         m_resourceList = ["FrightenAnimation"];
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.startAnimation();
      }
      
      public function showAnimation(param1:int, param2:int, param3:Function = null) : void
      {
         m_callback = param3;
         if(param1 > 3 || param1 < 0)
         {
            return;
         }
         m_type = param1;
         m_soulId = param2;
         this.show();
         if(m_loadCompleted)
         {
            this.startAnimation();
         }
      }
      
      private function startAnimation() : void
      {
         this.addBackGround();
         if(!m_animationArr[m_type])
         {
            m_animationArr[m_type] = new OneAnimation(m_type,this);
         }
         var _loc1_:OneAnimation = m_animationArr[m_type];
         _loc1_.addEventListener("STOP",onStop);
         _loc1_.playAnimation(this.m_soulId);
      }
      
      private function addBackGround() : void
      {
         if(this.m_type < 3)
         {
            if(!m_backGround)
            {
               m_backGround = Global.g_ResourcesManager.getResForDisObj("FrightenAnimation_Bg_Mc") as MovieClip;
            }
            this.addChild(m_backGround);
            DisplayUtil.play(m_backGround);
         }
      }
      
      private function onStop(param1:AnimationEvent) : void
      {
         if(m_backGround && m_backGround.parent)
         {
            DisplayUtil.stop(m_backGround);
            this.removeChild(m_backGround);
         }
         if(m_callback != null)
         {
            m_callback();
         }
         this.hide();
      }
   }
}

