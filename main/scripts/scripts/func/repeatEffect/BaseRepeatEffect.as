package func.repeatEffect
{
   import animation.ITween;
   import control.TweenControl;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import module.ModuleWithProgressBar;
   
   public class BaseRepeatEffect extends ModuleWithProgressBar implements ITween
   {
      
      protected var m_topLayer:Shape;
      
      protected var m_drawLayer:Shape;
      
      protected var m_bottomLayer:Shape;
      
      protected var m_showList:Array;
      
      protected var m_recicleList:Array;
      
      protected var m_createTime:int = 1000;
      
      protected var m_bitmapData:BitmapData;
      
      protected var m_bitmapArr:Array;
      
      protected var m_timeCount:int;
      
      public function BaseRepeatEffect()
      {
         super();
         this.mouseEnabled = false;
         this.m_barType = 3;
         m_bottomLayer = new Shape();
         m_drawLayer = new Shape();
         m_topLayer = new Shape();
         this.addChild(m_bottomLayer);
         this.addChild(m_drawLayer);
         this.addChild(m_topLayer);
         m_showList = [];
         m_recicleList = [];
         m_bitmapArr = [];
      }
      
      protected function initAfterLoaded() : void
      {
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         initAfterLoaded();
         this.start();
      }
      
      public function start() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         TweenControl.getInstance().addTween(this);
      }
      
      public function stop() : void
      {
         TweenControl.getInstance().removeTween(this);
      }
      
      protected function getEffectRender() : RepeatEffectRender
      {
         if(m_recicleList.length > 0)
         {
            return m_recicleList.pop();
         }
         var _loc1_:int = Math.random() * m_bitmapArr.length;
         return new RepeatEffectRender(m_bitmapArr[_loc1_],_loc1_ + 1,m_drawLayer.graphics);
      }
      
      protected function resetRender(param1:RepeatEffectRender) : void
      {
      }
      
      protected function createEffect() : void
      {
         var _loc1_:RepeatEffectRender = getEffectRender();
         resetRender(_loc1_);
         m_showList.push(_loc1_);
      }
      
      protected function renderEffect(param1:int) : void
      {
         for each(var _loc2_:RepeatEffectRender in m_showList)
         {
            _loc2_.render(param1);
         }
      }
      
      protected function recicleEffect() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_showList.length)
         {
            if(m_showList[_loc1_].shouldRecicle())
            {
               m_recicleList.push(m_showList[_loc1_]);
               m_showList.splice(_loc1_,1);
               _loc1_--;
            }
            _loc1_++;
         }
      }
      
      public function refresh(param1:int) : void
      {
         m_timeCount += param1;
         while(m_timeCount > m_createTime)
         {
            createEffect();
            m_timeCount -= m_createTime;
         }
         m_drawLayer.graphics.clear();
         renderEffect(param1);
         recicleEffect();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

