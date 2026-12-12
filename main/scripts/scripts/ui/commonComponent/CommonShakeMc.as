package ui.commonComponent
{
   import control.DelayManage;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import utils.CommonUtils;
   
   public class CommonShakeMc
   {
      
      private var m_content:MovieClip;
      
      private var m_mcShake:MovieClip;
      
      private var m_visible:Boolean;
      
      private var m_originPoint:Point;
      
      private var m_isShakeMySelf:Boolean;
      
      private var m_isShaking:Boolean = false;
      
      private var m_strength:int;
      
      private var m_gap:int;
      
      private var m_horizontal:Boolean;
      
      private var m_vertical:Boolean;
      
      public function CommonShakeMc(param1:MovieClip, param2:Boolean = false)
      {
         super();
         m_content = param1;
         m_originPoint = new Point(m_content.x,m_content.y);
         m_isShakeMySelf = param2;
         if(m_isShakeMySelf)
         {
            m_mcShake = m_content;
         }
      }
      
      public function get visible() : Boolean
      {
         return m_mcShake.visible;
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_visible = param1;
         if(m_mcShake)
         {
            m_mcShake.visible = param1;
         }
      }
      
      public function update(param1:Number = 0, param2:Number = 0) : void
      {
         if(m_mcShake && m_mcShake.parent)
         {
            m_mcShake.parent.removeChild(m_mcShake);
         }
         var _loc3_:ColorTransform = new ColorTransform();
         _loc3_.alphaMultiplier = 0.5;
         m_mcShake = new MovieClip();
         m_mcShake.x = m_originPoint.x;
         m_mcShake.y = m_originPoint.y;
         var _loc5_:BitmapData = new BitmapData(m_content.width,m_content.height,true,0);
         var _loc4_:Matrix = new Matrix();
         _loc4_.tx = -param1;
         _loc4_.ty = -param2;
         _loc5_.draw(m_content,_loc4_,_loc3_);
         var _loc6_:Matrix = new Matrix();
         _loc6_.tx = param1;
         _loc6_.ty = param2;
         m_mcShake.graphics.beginBitmapFill(_loc5_,_loc6_);
         m_mcShake.graphics.drawRect(param1,param2,_loc5_.width,_loc5_.height);
         m_mcShake.graphics.endFill();
         m_mcShake.mouseChildren = false;
         m_mcShake.mouseEnabled = false;
         if(m_content.parent)
         {
            m_content.parent.addChild(m_mcShake);
         }
      }
      
      public function startShake(param1:int = 500, param2:Boolean = true, param3:Boolean = true) : void
      {
         var _loc4_:int = 0;
         m_horizontal = param2;
         m_vertical = param3;
         m_isShaking = true;
         m_gap = param1;
         if(m_mcShake == null)
         {
            return;
         }
         m_mcShake.addEventListener("enterFrame",onShake);
         if(m_gap > 300)
         {
            _loc4_ = CommonUtils.getRandomInRange(-500,500) + m_gap;
            DelayManage.getInstance().doDelay(_loc4_,pauseShake);
         }
      }
      
      private function pauseShake() : void
      {
         m_mcShake.removeEventListener("enterFrame",onShake);
         m_mcShake.x = m_originPoint.x;
         m_mcShake.y = m_originPoint.y;
         var _loc1_:int = CommonUtils.getRandomInRange(-200,200) + m_gap * 2;
         DelayManage.getInstance().doDelay(_loc1_,continueShake);
      }
      
      private function continueShake() : void
      {
         var _loc1_:int = 0;
         if(m_isShaking)
         {
            m_mcShake.addEventListener("enterFrame",onShake);
            _loc1_ = CommonUtils.getRandomInRange(-200,200) + m_gap;
            DelayManage.getInstance().doDelay(_loc1_,pauseShake);
         }
      }
      
      public function stopShake() : void
      {
         m_isShaking = false;
         if(m_mcShake == null)
         {
            return;
         }
         m_mcShake.removeEventListener("enterFrame",onShake);
         m_mcShake.x = m_originPoint.x;
         m_mcShake.y = m_originPoint.y;
         if(m_mcShake.parent && m_isShakeMySelf == false)
         {
            m_mcShake.parent.removeChild(m_mcShake);
         }
      }
      
      protected function onShake(param1:Event) : void
      {
         if(m_horizontal)
         {
            m_mcShake.x = m_originPoint.x + getShakeOffset();
         }
         if(m_vertical)
         {
            m_mcShake.y = m_originPoint.y + getShakeOffset();
         }
      }
      
      private function getShakeOffset() : int
      {
         return CommonUtils.getRandomInRange(0,5) - 2;
      }
   }
}

