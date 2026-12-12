package func.halloween2013.animation
{
   import cfg.Global;
   import com.utils.DisplayUtil;
   import control.data.DataSoulAvatarControl;
   import control.load.CenterResetBitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import utils.baseAnimation.animationItem.AbsAnimationItem;
   
   public class OneAnimation extends AbsAnimationItem
   {
      
      private static const McNameArr:Array = ["FrightenAnimation_Little_Mc","FrightenAnimation_Middle_Mc","FrightenAnimation_Much_Mc","FrightenAnimation_Happy_Mc"];
      
      private var m_specialSoulBitmap:Array;
      
      private var m_animation:MovieClip;
      
      private var m_soulBitmap:CenterResetBitmap;
      
      private var m_type:int;
      
      public function OneAnimation(param1:int, param2:DisplayObjectContainer)
      {
         super(param2);
         m_type = param1;
         m_animation = Global.g_ResourcesManager.getResForDisObj(McNameArr[param1]) as MovieClip;
      }
      
      public function playAnimation(param1:int) : void
      {
         DisplayUtil.play(m_animation);
         m_animation.gotoAndPlay(1);
         if(m_type < 3)
         {
            this.setSoul(param1);
         }
         if(m_animation["fla_mcMask"])
         {
            (m_animation["fla_mcMask"] as MovieClip).gotoAndPlay(1);
         }
         m_animation.addEventListener("STOP",onStop);
         m_container.addChild(m_animation);
      }
      
      private function setSoul(param1:int) : void
      {
         if(!m_soulBitmap)
         {
            m_soulBitmap = new CenterResetBitmap("",1,1);
         }
         var _loc2_:String = DataSoulAvatarControl.getInstance().getZhanguiAvatar(param1);
         m_soulBitmap.getBitmapDataByStr(_loc2_);
         m_soulBitmap.x = 0;
         m_soulBitmap.y = 0;
         (m_animation["fla_mcGhost"] as MovieClip).addChild(m_soulBitmap);
      }
      
      override protected function onStop(param1:Event) : void
      {
         this.stopAnimation();
         super.onStop(param1);
      }
      
      public function stopAnimation() : void
      {
         if(m_animation)
         {
            DisplayUtil.stop(m_animation);
            m_animation.removeEventListener("STOP",onStop);
            if(m_animation.parent)
            {
               m_animation.parent.removeChild(m_animation);
            }
         }
      }
      
      override public function destroy() : void
      {
         this.stopAnimation();
         super.destroy();
         this.m_animation = null;
      }
   }
}

