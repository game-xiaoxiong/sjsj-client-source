package control.particle
{
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   
   public class EmitterLine extends Sprite implements IEmitterParticle
   {
      
      private static const INTERVAL:int = 1000;
      
      private var m_type:int;
      
      private var m_x:int;
      
      private var m_y:int;
      
      private var m_particleSpeedX:Number = 0;
      
      private var m_particleSpeedY:Number = 0;
      
      private var m_currentTime:int;
      
      private var m_fireInterval:Number;
      
      private var m_particles:Array;
      
      private var m_particlesCicles:Array;
      
      private var m_dataEmitter:DataEmitter;
      
      private var m_lineAngleCos:Number;
      
      private var m_lineAngleSin:Number;
      
      private var m_gravityX:Number;
      
      private var m_gravityY:Number;
      
      private var m_boarderX:int;
      
      private var m_boarderY:int;
      
      private var m_container:DisplayObjectContainer;
      
      public function EmitterLine()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.m_particles = [];
         this.m_particlesCicles = [];
      }
      
      public function destroy() : void
      {
         ParticleFactory.getInstance().recycle(this.m_particles);
         this.m_particles.length = 0;
         this.m_particles = null;
         this.m_particlesCicles.length = 0;
         this.m_particlesCicles = null;
         this.m_dataEmitter = null;
      }
      
      private function caculateParticleSpeed() : void
      {
         this.m_fireInterval = this.m_dataEmitter.rate / INTERVAL;
         var _loc1_:Number = this.m_dataEmitter.direction * Math.PI / 180;
         this.m_particleSpeedX = Math.cos(_loc1_) * this.m_dataEmitter.speed;
         this.m_particleSpeedY = Math.sin(_loc1_) * this.m_dataEmitter.speed;
         var _loc2_:Number = this.m_dataEmitter.gravityDirection * Math.PI / 180;
         this.m_gravityX = Math.cos(_loc2_) * this.m_dataEmitter.gravity;
         this.m_gravityY = Math.sin(_loc2_) * this.m_dataEmitter.gravity;
      }
      
      public function reset(param1:DataEmitter, param2:DisplayObjectContainer, param3:int, param4:int) : void
      {
         this.m_container = param2;
         this.m_boarderX = param3;
         this.m_boarderY = param4;
         this.m_dataEmitter = null;
         this.m_dataEmitter = param1;
         this.caculateParticleSpeed();
         this.drawTempGraphics();
      }
      
      private function drawTempGraphics() : void
      {
         graphics.clear();
         graphics.beginFill(255);
         graphics.drawRect(0,5,this.m_dataEmitter.lineWidth,10);
         graphics.endFill();
         rotation = this.m_dataEmitter.lineAngle;
         this.m_lineAngleCos = Math.cos(this.m_dataEmitter.lineAngle * Math.PI / 180);
         this.m_lineAngleSin = Math.sin(this.m_dataEmitter.lineAngle * Math.PI / 180);
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:IParticle = null;
         this.m_currentTime += param1;
         var _loc3_:int = this.m_currentTime * this.m_fireInterval;
         if(_loc3_ != 0)
         {
            this.m_currentTime -= _loc3_ / this.m_fireInterval;
         }
         var _loc4_:int = int(this.m_particles.length);
         var _loc5_:int = _loc4_ - 1;
         while(_loc5_ >= 0)
         {
            _loc2_ = this.m_particles[_loc5_];
            if(_loc2_.lifeSpan > 0)
            {
               this.moveParticle(this.m_particles[_loc5_],_loc5_,param1);
            }
            else
            {
               _loc2_.visible = false;
            }
            _loc5_--;
         }
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_)
         {
            this.fireParticles();
            _loc6_++;
         }
      }
      
      private function fireParticles() : void
      {
         var _loc1_:IParticle = null;
         if(this.m_particlesCicles.length <= 0)
         {
            _loc1_ = ParticleFactory.getInstance().getParticle(this.m_dataEmitter);
            this.m_particles.push(_loc1_);
         }
         else
         {
            _loc1_ = this.m_particlesCicles.pop();
         }
         var _loc2_:int = this.m_dataEmitter.lineWidth * Math.random();
         _loc1_.x = int(x + _loc2_ * this.m_lineAngleCos);
         _loc1_.y = int(y + _loc2_ * this.m_lineAngleSin);
         _loc1_.lifeSpan = this.m_dataEmitter.lifeSpan * (1 + this.m_dataEmitter.lifeRand * (Math.random() - 1));
         _loc1_.visible = true;
         var _loc3_:Number = Math.random() * this.m_dataEmitter.speedRand + (1 - this.m_dataEmitter.speedRand);
         _loc1_.speedX = this.m_particleSpeedX * _loc3_;
         _loc1_.speedY = this.m_particleSpeedY * _loc3_;
         if(!_loc1_.self.parent)
         {
            this.m_container.addChild(_loc1_.self);
         }
      }
      
      private function moveParticle(param1:IParticle, param2:int, param3:int) : void
      {
         param1.lifeSpan -= param3;
         if(param1.lifeSpan <= 0)
         {
            this.m_particlesCicles.push(param1);
         }
         else
         {
            param1.speedX += this.m_gravityX;
            param1.speedY += this.m_gravityY;
            param1.x += param1.speedX;
            param1.y += param1.speedY;
            if(param1.x > this.m_boarderX || param1.x < 0 || param1.y > this.m_boarderY || param1.y < 0)
            {
               param1.lifeSpan = 0;
               param1.visible = false;
               this.m_particlesCicles.push(param1);
            }
            else
            {
               param1.x = int(param1.x);
               param1.y = int(param1.y);
            }
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

