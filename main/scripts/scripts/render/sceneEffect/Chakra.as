package render.sceneEffect
{
   import animation.ITween;
   import cfg.Global;
   import control.particle.ChakraFactory;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import render.IRenderItem;
   
   public class Chakra extends Sprite implements ITween
   {
      
      private static var m_bgImgArr:Array = ["SJ_NewChakra_Green","SJ_NewChakra_Red","SJ_NewChakra_Yellow"];
      
      private var m_complete:Boolean;
      
      private var m_target:IRenderItem;
      
      private var m_curve:Array;
      
      private var m_curIndex:int;
      
      private var m_bgImg:MovieClip;
      
      private var m_speedX:Number;
      
      private var m_speedY:Number;
      
      public function Chakra(param1:IRenderItem, param2:IRenderItem)
      {
         super();
         init();
      }
      
      private function init() : void
      {
         var _loc1_:int = Math.random() * m_bgImgArr.length;
         m_bgImg = Global.g_ResourcesManager.getResForDisObj(m_bgImgArr[_loc1_]) as MovieClip;
         m_bgImg.stop();
         addChild(m_bgImg);
      }
      
      public function reset(param1:Array, param2:IRenderItem) : void
      {
         m_curve = param1;
         m_curIndex = 0;
         m_target = param2;
         x = m_curve[m_curIndex].x;
         y = m_curve[m_curIndex].y;
         m_speedX = 0.3;
         m_speedY = 0.3;
         visible = true;
         m_bgImg.play();
         m_complete = false;
      }
      
      private function get targetX() : int
      {
         return m_target.x;
      }
      
      private function get targetY() : int
      {
         return m_target.y - m_target.self.height / 3;
      }
      
      public function get complete() : Boolean
      {
         return m_complete;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc4_:Boolean = false;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(m_complete)
         {
            ChakraFactory.getInstance().recycle(this);
            m_bgImg.stop();
            return;
         }
         if(m_curIndex < m_curve.length)
         {
            x = m_curve[m_curIndex].x;
            y = m_curve[m_curIndex].y;
            m_curIndex = m_curIndex + 1;
         }
         else
         {
            _loc4_ = true;
            _loc3_ = targetX - x > 0 ? 1 : -1;
            _loc2_ = targetY - y > 0 ? 1 : -1;
            if(Math.abs(x - targetX) < 20)
            {
               x = targetX;
            }
            else
            {
               x += m_speedX * param1 * _loc3_;
               _loc4_ = false;
            }
            if(Math.abs(y - targetY) < 10)
            {
               y = targetY;
            }
            else
            {
               y += m_speedY * param1 * _loc2_;
               _loc4_ = false;
            }
            if(_loc4_)
            {
               m_complete = true;
            }
         }
      }
      
      public function destroy() : void
      {
         m_bgImg = null;
         m_curve = null;
         m_target = null;
         m_complete = false;
         m_bgImg.stop();
      }
   }
}

