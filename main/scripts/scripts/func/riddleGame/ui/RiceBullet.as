package func.riddleGame.ui
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import func.riddleGame.RiddleGameControl;
   
   public class RiceBullet implements ITween
   {
      
      private var m_content:MovieClip;
      
      private var m_ox:int;
      
      private var m_oy:int;
      
      private var m_parent:DisplayObjectContainer;
      
      private var m_oStepY:int = -400;
      
      private var m_stepX:int = -300;
      
      private var m_stepY:int;
      
      private var m_subStepY:int = 800;
      
      private var m_mcWater:MovieClip;
      
      private var m_mcBall:MovieClip;
      
      private var m_mcShadow:MovieClip;
      
      private var m_y:int;
      
      private var m_name:String;
      
      private var m_stepOffsetX:int;
      
      private var m_stepOffsetY:int;
      
      private var m_canHit:Boolean = false;
      
      public function RiceBullet(param1:DisplayObjectContainer)
      {
         super();
         if(RiddleGameControl.getInstance().isTooth)
         {
            m_content = Global.g_ResourcesManager.getResForDisObj("Riddle_BulletTooth_Mc") as MovieClip;
         }
         else
         {
            m_content = Global.g_ResourcesManager.getResForDisObj("Riddle_Bullet_Mc") as MovieClip;
         }
         m_mcWater = m_content["fla_mcWater"];
         m_mcShadow = m_content["fla_mcShadow"];
         m_mcBall = m_content["fla_mcBall"];
         m_mcWater.stop();
         m_mcWater.visible = false;
         m_parent = param1;
      }
      
      private function initParam() : void
      {
         m_oStepY = -400;
         m_stepX = -300;
         m_subStepY = 800;
      }
      
      public function get name() : String
      {
         return m_content.name;
      }
      
      public function get y() : int
      {
         return 560;
      }
      
      public function get canHit() : Boolean
      {
         return m_canHit;
      }
      
      public function get mcBall() : MovieClip
      {
         return m_mcBall;
      }
      
      public function get content() : MovieClip
      {
         return m_content;
      }
      
      public function addBullet(param1:int, param2:int, param3:int = 0, param4:int = 0) : void
      {
         initParam();
         m_content.x = param1;
         m_content.y = param2;
         m_ox = param1;
         m_oy = param2;
         m_stepOffsetX = param3;
         m_stepOffsetY = param4;
         m_stepX += m_stepX / Math.abs(m_stepX) * m_stepOffsetX;
         m_oStepY += m_oStepY / Math.abs(m_oStepY) * m_stepOffsetY;
         m_parent.addChild(m_content);
         RiddleGameControl.getInstance().pushFishSprite(this);
         startFly();
      }
      
      private function startFly() : void
      {
         m_stepY = m_oStepY;
         TweenControl.getInstance().addTween(this);
      }
      
      private function onTimeFlyBullet() : void
      {
      }
      
      private function flyEnd() : void
      {
         suicide();
      }
      
      public function suicide() : void
      {
         if(m_parent.contains(m_content))
         {
            m_parent.removeChild(m_content);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc4_:int = param1 / 1000 * m_stepX;
         var _loc2_:Number = param1 / 1000 * m_subStepY;
         m_stepY += _loc2_;
         var _loc3_:Number = param1 / 1000 * m_stepY;
         m_content.x += _loc4_;
         m_content.y += _loc3_;
         m_mcShadow.y -= _loc3_;
         if(Math.abs(m_oy - m_content.y) <= 50)
         {
            m_canHit = true;
         }
         else
         {
            m_canHit = false;
         }
         if(Math.abs(m_stepY) >= Math.abs(m_oStepY))
         {
            hideTheBall();
            m_mcWater.gotoAndPlay(1);
            m_mcWater.addEventListener("enterFrame",onWaterEnd);
            m_mcWater.visible = true;
         }
      }
      
      private function hideTheBall() : void
      {
         m_mcBall.visible = false;
         m_mcShadow.visible = false;
         RiddleGameControl.getInstance().killBulletFromArr(this);
         TweenControl.getInstance().removeTween(this);
      }
      
      protected function onWaterEnd(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            flyEnd();
            m_mcWater.stop();
         }
      }
      
      public function destroy() : void
      {
      }
   }
}

