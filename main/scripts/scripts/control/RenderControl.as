package control
{
   import control.effect.HitEffectControl;
   import control.render.RenderContainerControl;
   import flash.utils.*;
   import render.*;
   import render.effect.*;
   
   public class RenderControl implements IRenderControl
   {
      
      private static var m_instance:RenderControl;
      
      private var m_renderItems:Dictionary;
      
      private var m_renderContainers:Dictionary;
      
      private var m_renderTimer:Timer;
      
      private var m_lastTime:int;
      
      private var m_intervalID:uint;
      
      private var m_isStop:Boolean;
      
      private var m_isSlowDown:Boolean;
      
      private var m_slowDownEffect:AddUpDownEffect;
      
      public function RenderControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单列");
         }
         this.init();
      }
      
      public static function getInstance() : RenderControl
      {
         if(m_instance == null)
         {
            m_instance = new RenderControl();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         this.m_renderItems = new Dictionary();
      }
      
      public function stop() : void
      {
         this.m_isStop = true;
      }
      
      public function resume() : void
      {
         this.m_isStop = false;
      }
      
      public function slowDown() : void
      {
         this.slowDownAs(5,3000,10);
      }
      
      public function slowDownAs(param1:int, param2:int, param3:int) : void
      {
         this.m_isSlowDown = true;
         this.m_slowDownEffect = new AddUpDownEffect(param1,param2,param3);
      }
      
      public function normalSpeed() : void
      {
         this.m_isSlowDown = false;
         if(this.m_slowDownEffect)
         {
            this.m_slowDownEffect.destroy();
         }
      }
      
      public function addItem(param1:IRenderItem) : void
      {
         if(!RenderContainerControl.getInstance().addTween(param1,0))
         {
            this.m_renderItems[param1] = param1;
         }
      }
      
      public function removeItem(param1:IRenderItem) : void
      {
         RenderContainerControl.getInstance().removeTween(param1);
         this.removeItemFromRenderList(param1);
      }
      
      private function removeItemFromRenderList(param1:IRenderItem) : void
      {
         if(m_renderItems[param1])
         {
            this.m_renderItems[param1] = null;
            delete this.m_renderItems[param1];
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc4_:IRenderItem = null;
         var _loc2_:int = 0;
         if(this.m_isStop)
         {
            return;
         }
         if(this.m_isSlowDown)
         {
            this.m_slowDownEffect.refresh(param1);
            _loc2_ = int(this.m_slowDownEffect.currentValue());
            if(param1 < _loc2_)
            {
               _loc2_ = param1;
            }
            param1 = _loc2_;
            if(this.m_slowDownEffect.complete)
            {
               this.normalSpeed();
            }
         }
         var _loc3_:int = 0;
         for each(_loc4_ in this.m_renderItems)
         {
            _loc4_.refresh(param1);
         }
         RenderContainerControl.getInstance().refreshTween(param1,0);
      }
      
      public function clear() : void
      {
         var _loc1_:IRenderItem = null;
         for each(_loc1_ in this.m_renderItems)
         {
            _loc1_.destroy();
         }
         this.m_renderItems = new Dictionary();
         HitEffectControl.clear();
      }
   }
}

