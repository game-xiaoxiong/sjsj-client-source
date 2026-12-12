package func.tiangou
{
   import animation.ITween;
   import animation.motion.behavior.WanderBehavior;
   import cfg.Global;
   import com.utils.DisplayUtil;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import utils.CommonUtils;
   import utils.baseAnimation.event.AnimationEvent;
   
   public class FlyYujiItem extends Sprite implements ITween
   {
      
      private static const SPEED_FROM:int = 50;
      
      private static const SPEED_TO:int = 90;
      
      private static const RANGE:int = 10;
      
      private var m_fly:MovieClip;
      
      private var m_drop:MovieClip;
      
      private var m_index:int;
      
      private var m_speed:int;
      
      private var m_flyTime:int;
      
      private var m_randSpeed:Number;
      
      private var m_isFly:int = -1;
      
      private var m_range:int;
      
      private var m_origionPoint:Point;
      
      private var m_destPoint:Point;
      
      private var kBehaviour:WanderBehavior = new WanderBehavior();
      
      public function FlyYujiItem(param1:int)
      {
         super();
         m_fly = Global.g_ResourcesManager.getResForDisObj("Fla_YujiFly_Mc") as MovieClip;
         m_drop = Global.g_ResourcesManager.getResForDisObj("Fla_YujiDrop_Mc") as MovieClip;
         if(m_index == 0)
         {
            m_speed = 50 + (90 - 50) * Math.random() + 40;
         }
         else
         {
            m_speed = 50 + (90 - 50) * Math.random();
         }
         m_flyTime = 3.141592653589793 * 1000 * Math.random();
         m_range = 10 / 2 + 10 * Math.random();
         m_randSpeed = 300 + 300 * Math.random();
         m_index = param1;
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function get state() : int
      {
         return m_isFly;
      }
      
      public function startFlyAnyWhere() : void
      {
         this.m_origionPoint = new Point(this.x,this.y);
         var _loc2_:int = CommonUtils.getRandomInRange(200,800);
         var _loc1_:int = CommonUtils.getRandomInRange(100,460);
         this.m_destPoint = new Point(_loc2_,_loc1_);
         this.addChild(m_fly);
         if(m_drop && m_drop.parent)
         {
            DisplayUtil.stop(m_drop);
            this.removeChild(m_drop);
         }
         m_isFly = 3;
         this.refresh(0);
      }
      
      public function startFly(param1:Point, param2:Point) : void
      {
         this.m_origionPoint = param1;
         this.m_destPoint = param2;
         this.addChild(m_fly);
         if(m_drop && m_drop.parent)
         {
            DisplayUtil.stop(m_drop);
            this.removeChild(m_drop);
         }
         m_isFly = 0;
         this.refresh(0);
      }
      
      private function startDrop() : void
      {
         if(m_isFly == 0)
         {
            this.m_isFly = 1;
            this.addChild(m_drop);
            m_drop.gotoAndPlay(1);
            m_drop.addEventListener("STOP",onStop);
            if(m_fly && m_fly.parent)
            {
               DisplayUtil.stop(m_fly);
               this.removeChild(m_fly);
            }
         }
      }
      
      private function onStop(param1:Event) : void
      {
         this.destroy();
      }
      
      public function checkHit(param1:Point) : Boolean
      {
         var _loc3_:Point = new Point(this.x + 28,this.y + 50);
         var _loc2_:Point = param1.subtract(_loc3_);
         if(_loc2_.length < 40 && m_isFly == 0)
         {
            this.startDrop();
            return true;
         }
         return false;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      private function doWhenFly(param1:int) : void
      {
         var _loc2_:Point = this.m_destPoint.subtract(this.m_origionPoint);
         var _loc3_:Number = param1 * this.m_speed / 1000;
         if(_loc3_ > _loc2_.length)
         {
            m_origionPoint = this.m_destPoint;
            this.dispatchEvent(new AnimationEvent("STOP"));
         }
         else
         {
            _loc2_.normalize(_loc3_);
            m_origionPoint = this.m_origionPoint.add(_loc2_);
         }
         this.y = m_origionPoint.y + m_range * Math.sin(m_flyTime / m_randSpeed);
         this.x = m_origionPoint.x;
      }
      
      private function doWhenFlyAnyWhere(param1:int) : void
      {
         var _loc2_:Point = this.m_destPoint.subtract(this.m_origionPoint);
         var _loc3_:Number = param1 * this.m_speed / 1000;
         if(_loc3_ > _loc2_.length)
         {
            m_origionPoint = this.m_destPoint;
            startFlyAnyWhere();
         }
         else
         {
            _loc2_.normalize(_loc3_);
            m_origionPoint = this.m_origionPoint.add(_loc2_);
            this.y = m_origionPoint.y + m_range * Math.sin(m_flyTime / m_randSpeed);
            this.x = m_origionPoint.x;
         }
      }
      
      public function refresh(param1:int) : void
      {
         m_flyTime += param1;
         if(m_isFly == 0)
         {
            doWhenFly(param1);
         }
         else if(m_isFly == 3)
         {
            doWhenFlyAnyWhere(param1);
         }
      }
      
      public function destroy() : void
      {
         this.m_isFly = 2;
         if(m_drop && m_drop.parent)
         {
            DisplayUtil.stop(m_drop);
            this.removeChild(m_drop);
         }
         if(m_fly && m_fly.parent)
         {
            DisplayUtil.stop(m_fly);
            this.removeChild(m_fly);
         }
         this.dispatchEvent(new AnimationEvent("STOP"));
      }
   }
}

