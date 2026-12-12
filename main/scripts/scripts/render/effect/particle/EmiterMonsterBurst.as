package render.effect.particle
{
   import control.ITweenControl;
   import control.load.IBitmapDataHolder;
   import control.player.RoleMonsterControl;
   import data.IroleData;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.events.EventDispatcher;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import render.IRenderItem;
   import utils.ColorTool;
   
   public class EmiterMonsterBurst extends EventDispatcher implements IEmiter
   {
      
      private static const BASE_BRICKS:int = 5;
      
      private static const RANDOM_BRICKS:int = 5;
      
      private static const GRAVITY:Number = 6.86;
      
      private static const OFFSET_Y:int = 70;
      
      private static var brickImgs:Array;
      
      private static var copyMatrix:Matrix = new Matrix();
      
      private var m_bitmapHolder:IBitmapDataHolder;
      
      private var m_bricks:Array;
      
      private var m_target:IRenderItem;
      
      private var m_whited:Boolean;
      
      private var m_copy:Bitmap;
      
      private var m_tweenControl:ITweenControl;
      
      private var m_roleData:IroleData;
      
      private var m_xSpeedParam:int = 18;
      
      private var m_ySpeedParam:int = 30;
      
      private var m_flooYParam:int = 73;
      
      private var m_brickFlyDelayTime:int = 100;
      
      private var m_brickFlyTime:int = 800;
      
      private var m_brickAlphaTime:int = 200;
      
      private var m_destroyDelayTime:int = 100;
      
      public function EmiterMonsterBurst(param1:IroleData, param2:IBitmapDataHolder, param3:IRenderItem, param4:ITweenControl)
      {
         super();
         m_roleData = param1;
         m_tweenControl = param4;
         m_bitmapHolder = param2;
         m_bricks = [];
         m_target = param3;
         initBrickImgs();
         initCopy();
         initBricks(0,0 - 70,m_target.self);
      }
      
      private function initCopy() : void
      {
         var _loc1_:Rectangle = null;
         m_target.refresh(0);
         m_copy = new Bitmap();
         m_copy.bitmapData = new BitmapData(m_target.self.width,m_target.self.height,true,0);
         _loc1_ = m_target.self.getRect(m_target.self);
         copyMatrix.identity();
         copyMatrix.translate(-_loc1_.x,-_loc1_.y);
         m_copy.bitmapData.draw(m_target.self,copyMatrix);
         m_copy.bitmapData = m_copy.bitmapData;
         m_copy.x = _loc1_.x;
         m_copy.y = _loc1_.y;
         m_target.self.addChild(m_copy);
         m_target.destroy();
      }
      
      private function initBrickImgs() : void
      {
         var _loc1_:int = 0;
         if(brickImgs == null)
         {
            brickImgs = [];
            _loc1_ = 0;
            while(_loc1_ < 10)
            {
               brickImgs.push(m_bitmapHolder.getResForBitmap("empty"));
               _loc1_++;
            }
         }
      }
      
      private function initBricks(param1:int, param2:int, param3:DisplayObjectContainer) : void
      {
         var _loc4_:ParticleBrick = null;
         var _loc5_:int = 5 + 5 * Math.random();
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc4_ = new ParticleBrick();
            _loc4_.bitmapData = brickImgs[int(brickImgs.length * Math.random())];
            _loc4_.x = param1;
            _loc4_.y = param2;
            _loc4_.m_floorY = param2 + m_flooYParam * Math.random();
            if(_loc6_ > _loc5_ * 0.5)
            {
               _loc4_.m_speedX = m_xSpeedParam * Math.random() + 1;
            }
            else
            {
               _loc4_.m_speedX = -(m_xSpeedParam * Math.random() + 1);
            }
            _loc4_.m_speedY = -m_ySpeedParam * Math.random() - m_ySpeedParam;
            param3.addChild(_loc4_);
            m_bricks.push(_loc4_);
            _loc6_++;
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:ParticleBrick = null;
         var _loc3_:int = 0;
         m_brickFlyDelayTime -= param1;
         if(m_brickFlyDelayTime > 0)
         {
            if(m_whited == false)
            {
               m_whited = true;
               ColorTool.whiteTarget(m_copy);
            }
            return;
         }
         m_brickFlyTime -= param1;
         if(m_brickFlyTime > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < m_bricks.length)
            {
               _loc2_ = m_bricks[_loc3_];
               _loc2_.m_speedY += 6.86;
               _loc2_.y += _loc2_.m_speedY;
               _loc2_.x += _loc2_.m_speedX;
               if(_loc2_.y >= _loc2_.m_floorY)
               {
                  _loc2_.y = _loc2_.m_floorY;
                  _loc2_.m_speedX = 0;
                  _loc2_.m_speedY = 0;
                  _loc2_.rotation = 0;
               }
               else
               {
                  _loc2_.rotation += 2;
               }
               _loc3_++;
            }
            m_brickAlphaTime -= param1;
            if(m_brickAlphaTime < 0)
            {
               m_copy.visible = false;
               return;
            }
            return;
         }
         m_destroyDelayTime -= param1;
         if(m_destroyDelayTime > 0)
         {
            return;
         }
         destroy();
      }
      
      public function destroy() : void
      {
         var _loc1_:ParticleBrick = null;
         if(m_bricks == null)
         {
            return;
         }
         var _loc2_:int = 0;
         while(_loc2_ < m_bricks.length)
         {
            _loc1_ = m_bricks[_loc2_];
            if(_loc1_.parent)
            {
               _loc1_.parent.removeChild(_loc1_);
            }
            _loc1_.bitmapData = null;
            _loc2_++;
         }
         m_bricks.length = 0;
         m_bricks = null;
         if(m_copy.parent)
         {
            m_copy.parent.removeChild(m_copy);
            m_copy.bitmapData.dispose();
            m_copy.bitmapData = null;
         }
         m_tweenControl.removeTween(this);
         m_roleData.isRemoveFromStage = true;
         RoleMonsterControl.getInstance().removeMonsterFromDisplayList(m_roleData.id);
         m_roleData = null;
         m_tweenControl = null;
         m_target = null;
      }
   }
}

