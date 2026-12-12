package control.particle
{
   import flash.display.*;
   
   public class EmitterPoint extends Sprite implements IEmitterParticle
   {
      
      private static const INTERVAL:int = 1000;
      
      private static const PI:Number = 3.14;
      
      private var _x:int;
      
      private var _y:int;
      
      private var particles:Array;
      
      private var particlesCicles:Array;
      
      private var particleSpeedX:Number = 0;
      
      private var particleSpeedY:Number = 0;
      
      private var currentTime:int;
      
      private var fireInterval:Number;
      
      private var particleSpeedXS:Array = [];
      
      private var particleSpeedYS:Array = [];
      
      private var dataEmitter:DataEmitter;
      
      private var gravityX:Number;
      
      private var gravityY:Number;
      
      private var boarderX:int;
      
      private var boarderY:int;
      
      private var container:DisplayObjectContainer;
      
      public function EmitterPoint()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.particles = [];
         this.particlesCicles = [];
      }
      
      public function destroy() : void
      {
         ParticleFactory.getInstance().recycle(this.particles);
         this.particles.length = 0;
         this.particles = null;
         this.particlesCicles.length = 0;
         this.particlesCicles = null;
         this.dataEmitter = null;
         this.particleSpeedXS.length = 0;
         this.particleSpeedXS = null;
         this.particleSpeedYS.length = 0;
         this.particleSpeedYS = null;
         this.container = null;
      }
      
      public function reset(param1:DataEmitter, param2:DisplayObjectContainer, param3:int, param4:int) : void
      {
         this.dataEmitter = param1;
         this.container = param2;
         this.boarderX = param3;
         this.boarderY = param4;
         this.particleSpeedXS.length = 0;
         this.particleSpeedYS.length = 0;
         this.caculateSpeed();
         this.drawTempGraphics();
      }
      
      private function caculateSpeed() : void
      {
         var _loc1_:Array = null;
         this.fireInterval = this.dataEmitter.rate / INTERVAL;
         var _loc2_:Number = this.dataEmitter.direction * Math.PI / 180;
         var _loc3_:Number = 0;
         if(this.dataEmitter.spread != 0)
         {
            _loc1_ = this.caculateSpeedXYWhenHaveSpreed(this.dataEmitter.spread,_loc2_,this.dataEmitter.speed);
            this.particleSpeedXS = _loc1_[0];
            this.particleSpeedYS = _loc1_[1];
         }
         this.particleSpeedX = Math.cos(_loc2_) * this.dataEmitter.speed;
         this.particleSpeedY = Math.sin(_loc2_) * this.dataEmitter.speed;
         var _loc4_:Number = this.dataEmitter.gravityDirection * Math.PI / 180;
         this.gravityX = Math.cos(_loc4_) * this.dataEmitter.gravity;
         this.gravityY = Math.sin(_loc4_) * this.dataEmitter.gravity;
      }
      
      private function drawTempGraphics() : void
      {
         this.graphics.beginFill(16711935);
         this.graphics.drawCircle(0,0,10);
         this.graphics.endFill();
      }
      
      private function caculateSpeedXYWhenHaveSpreed(param1:int, param2:Number, param3:Number) : Array
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc11_:int = 0;
         _loc4_ = PI * param1 / 180;
         param2 -= _loc4_ * 0.5;
         var _loc7_:Array = [];
         var _loc8_:Array = [];
         var _loc9_:Array = [];
         var _loc10_:Number = Math.random();
         while(_loc11_ < param1)
         {
            _loc10_ = Math.random();
            _loc5_ = Math.cos(param2 + _loc11_ * 0.017) * param3 * _loc10_;
            _loc6_ = Math.sin(param2 + _loc11_ * 0.017) * param3 * _loc10_;
            _loc8_.push(_loc5_);
            _loc9_.push(_loc6_);
            _loc11_++;
         }
         _loc7_.push(_loc8_);
         _loc7_.push(_loc9_);
         return _loc7_;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:IParticle = null;
         var _loc6_:int = 0;
         this.currentTime += param1;
         var _loc3_:int = this.currentTime * this.fireInterval;
         if(_loc3_ != 0)
         {
            this.currentTime -= _loc3_ / this.fireInterval;
         }
         var _loc4_:int = int(this.particles.length);
         var _loc5_:int = _loc4_ - 1;
         while(_loc5_ >= 0)
         {
            _loc2_ = this.particles[_loc5_];
            if(_loc2_.lifeSpan > 0)
            {
               this.moveParticle(this.particles[_loc5_],_loc5_,param1);
            }
            else
            {
               _loc2_.visible = false;
            }
            _loc5_--;
         }
         while(_loc6_ < _loc3_)
         {
            this.fireParticles();
            _loc6_++;
         }
      }
      
      private function moveParticle(param1:IParticle, param2:int, param3:int) : void
      {
         param1.lifeSpan -= param3;
         if(param1.lifeSpan <= 0)
         {
            this.particlesCicles.push(param1);
         }
         else
         {
            param1.speedX += this.gravityX;
            param1.speedY += this.gravityY;
            param1.x += param1.speedX;
            param1.y += param1.speedY;
            if(param1.x > this.boarderX || param1.x < 0 || param1.y > this.boarderY || param1.y < 0)
            {
               param1.lifeSpan = 0;
               param1.visible = false;
               this.particlesCicles.push(param1);
            }
            else
            {
               param1.x = param1.x;
               param1.y = param1.y;
            }
         }
      }
      
      private function fireParticles() : void
      {
         var _loc1_:IParticle = null;
         if(this.particlesCicles.length <= 0)
         {
            _loc1_ = ParticleFactory.getInstance().getParticle(this.dataEmitter);
            this.particles.push(_loc1_);
         }
         else
         {
            _loc1_ = this.particlesCicles.pop();
         }
         _loc1_.visible = true;
         _loc1_.x = int(this.x);
         _loc1_.y = int(this.y);
         var _loc2_:Number = Math.random();
         _loc1_.lifeSpan = this.dataEmitter.lifeSpan * (1 - this.dataEmitter.lifeRand * (_loc2_ - 1));
         var _loc3_:int = this.particleSpeedYS.length * _loc2_;
         var _loc4_:Number = Math.random() * this.dataEmitter.speedRand + (1 - this.dataEmitter.speedRand);
         if(this.dataEmitter.spread != 0)
         {
            _loc1_.speedX = this.particleSpeedXS[_loc3_];
            _loc1_.speedY = this.particleSpeedYS[_loc3_];
         }
         else
         {
            _loc1_.speedX = this.particleSpeedX * _loc4_;
            _loc1_.speedY = this.particleSpeedY * _loc4_;
         }
         this.container.addChild(_loc1_.self);
      }
   }
}

