package render.effect.particle
{
   import control.ITweenControl;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.events.EventDispatcher;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import render.IRenderItem;
   import utils.ColorTool;
   
   public class EmiterBucket extends EventDispatcher implements IEmiter
   {
      
      private static var s_matrix:Matrix = new Matrix();
      
      private var m_source:IRenderItem;
      
      private var m_gravity:Number = 9;
      
      private var m_maxXParticles:int = 4;
      
      private var m_maxYParticles:int = 3;
      
      private var m_container:DisplayObjectContainer;
      
      private var m_particles:Array;
      
      private var m_tweenControl:ITweenControl;
      
      private var m_dir:int;
      
      private var m_whiteDelay:int = 300;
      
      private var m_destoryDelay:int = 600;
      
      private var m_xSpeedParam:int = 45;
      
      private var m_ySpeedParam:int = -80;
      
      private var m_flooYParam:int = 60;
      
      public function EmiterBucket(param1:int, param2:IRenderItem, param3:DisplayObjectContainer, param4:int, param5:int, param6:int, param7:ITweenControl)
      {
         super();
         m_dir = param1;
         m_container = param3;
         m_source = param2;
         m_maxXParticles = param4;
         m_maxYParticles = param5;
         m_tweenControl = param7;
         init();
      }
      
      private function init() : void
      {
         var _loc5_:int = 0;
         var _loc6_:ParticleCanvas = null;
         m_particles = [];
         var _loc3_:int = m_source.self.width / m_maxXParticles;
         var _loc7_:int = m_source.self.height / m_maxYParticles;
         var _loc2_:BitmapData = new BitmapData(m_source.self.width,m_source.self.height,true,0);
         var _loc1_:Rectangle = m_source.self.getBounds(m_source.self);
         s_matrix.identity();
         s_matrix.translate(-_loc1_.x,-_loc1_.y);
         _loc2_.draw(m_source.self,s_matrix);
         var _loc4_:int = 0;
         while(_loc4_ < m_maxYParticles)
         {
            _loc5_ = 0;
            while(_loc5_ < m_maxXParticles)
            {
               _loc6_ = new ParticleCanvas(_loc5_ * _loc3_,_loc4_ * _loc7_,_loc3_,_loc7_,_loc2_);
               _loc6_.x = _loc5_ * _loc3_ + _loc1_.x;
               _loc6_.y = _loc4_ * _loc7_ + _loc1_.y;
               _loc6_.m_xspeed = m_xSpeedParam * Math.random() * m_dir;
               _loc6_.m_yspeed = m_ySpeedParam * Math.random();
               _loc6_.m_floorY = m_flooYParam * (Math.random() - 1);
               m_container.addChild(_loc6_);
               m_particles.push(_loc6_);
               _loc5_++;
            }
            _loc4_++;
         }
         _loc2_.dispose();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:ParticleCanvas = null;
         m_whiteDelay -= param1;
         if(m_whiteDelay >= 0)
         {
            ColorTool.whiteTarget(m_source.self);
            return;
         }
         m_source.self.filters = null;
         for each(_loc2_ in m_particles)
         {
            _loc2_.m_yspeed += m_gravity;
            _loc2_.x += _loc2_.m_xspeed;
            _loc2_.y += _loc2_.m_yspeed;
            if(_loc2_.y >= _loc2_.m_floorY)
            {
               _loc2_.m_xspeed = 0;
               _loc2_.m_yspeed = 0;
               _loc2_.y = _loc2_.m_floorY;
            }
         }
         m_destoryDelay -= param1;
         if(m_destoryDelay <= 0)
         {
            m_source.self.alpha -= 0.02;
            if(m_source.self.alpha <= 0)
            {
               destroy();
            }
         }
      }
      
      public function destroy() : void
      {
         var _loc1_:ParticleCanvas = null;
         if(m_source.self.parent)
         {
            m_source.self.parent.removeChild(m_source.self);
         }
         for each(_loc1_ in m_particles)
         {
            m_container.removeChild(_loc1_);
            _loc1_.destroy();
         }
         m_particles.length = 0;
         m_particles = null;
         m_source = null;
         m_tweenControl.removeTween(this);
      }
   }
}

