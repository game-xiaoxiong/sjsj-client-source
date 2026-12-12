package control
{
   import animation.ITween;
   import cfg.Global;
   import control.render.RenderContainerConfig;
   import debug.DebugTime;
   import event.LocalEvent;
   import flash.utils.Dictionary;
   import render.effect.AddUpDownEffect;
   import utils.easing.TweenUtil;
   
   public class TweenControl implements ITweenControl
   {
      
      private static var g_instance:ITweenControl;
      
      private var m_removeList:Dictionary;
      
      private var m_isStop:Boolean;
      
      private var m_isSlowDown:Boolean;
      
      private var m_listBefore:Dictionary;
      
      private var m_list:Dictionary;
      
      private var m_slowDownEffect:AddUpDownEffect;
      
      private var m_movePlayerTween:ITween;
      
      public function TweenControl()
      {
         super();
         if(Boolean(g_instance))
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : ITweenControl
      {
         if(g_instance == null)
         {
            g_instance = new TweenControl();
         }
         return g_instance;
      }
      
      public function init() : void
      {
         this.m_list = new Dictionary(true);
         this.m_listBefore = new Dictionary(true);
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
         if(Boolean(this.m_slowDownEffect))
         {
            this.m_slowDownEffect.destroy();
         }
      }
      
      public function speedUp() : void
      {
      }
      
      public function addTween(param1:ITween) : void
      {
         this.removeTweenFromTweenList(param1);
         if(!Global.g_RenderContainerControl.addTween(param1,RenderContainerConfig.TWEEN))
         {
            this.m_list[param1] = param1;
         }
      }
      
      public function addTweenBefore(param1:ITween) : void
      {
         if(!Global.g_RenderContainerControl.addTween(param1,RenderContainerConfig.TWEEN_BEFORE))
         {
            this.m_listBefore[param1] = param1;
         }
      }
      
      public function set movePlayerTween(param1:ITween) : void
      {
         this.m_movePlayerTween = param1;
      }
      
      public function removeTween(param1:ITween) : void
      {
         Global.g_RenderContainerControl.removeTween(param1);
         this.removeTweenFromTweenList(param1);
         this.removeTweenFromBeforeList(param1);
      }
      
      private function removeTweenFromTweenList(param1:ITween) : void
      {
         if(Boolean(param1))
         {
            this.m_list[param1] = null;
            delete this.m_list[param1];
         }
      }
      
      private function removeTweenFromBeforeList(param1:ITween) : void
      {
         if(Boolean(param1))
         {
            this.m_listBefore[param1] = null;
            delete this.m_listBefore[param1];
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:ITween = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(this.m_isStop)
         {
            return;
         }
         if(this.m_isSlowDown)
         {
            this.m_slowDownEffect.refresh(param1);
            _loc3_ = this.m_slowDownEffect.currentValue();
            if(param1 < _loc3_)
            {
               _loc3_ = param1;
            }
            param1 = _loc3_;
            if(this.m_slowDownEffect.complete)
            {
               this.normalSpeed();
               Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.TWEEN_SLOW_DOWN_OVER));
            }
         }
         if(Boolean(this.m_movePlayerTween))
         {
            this.m_movePlayerTween.refresh(param1);
         }
         for each(_loc2_ in this.m_listBefore)
         {
            _loc2_.refresh(param1);
         }
         Global.g_RenderContainerControl.refreshTween(param1,RenderContainerConfig.TWEEN_BEFORE);
         for each(_loc2_ in this.m_list)
         {
            DebugTime.getInstance().startTest("oneTween");
            _loc2_.refresh(param1);
            _loc4_ = int(DebugTime.getInstance().showTime("oneTween"));
            if(_loc4_ > 5)
            {
            }
         }
         Global.g_RenderContainerControl.refreshTween(param1,RenderContainerConfig.TWEEN);
         TweenUtil.UpdateTween(Number(param1 / 1000));
      }
      
      public function clear() : void
      {
         var _loc1_:ITween = null;
         for each(_loc1_ in this.m_list)
         {
            _loc1_.destroy();
         }
         for each(_loc1_ in this.m_listBefore)
         {
            _loc1_.destroy();
         }
         this.m_list = new Dictionary(true);
         this.m_listBefore = new Dictionary(true);
      }
   }
}

