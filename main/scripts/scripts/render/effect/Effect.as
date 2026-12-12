package render.effect
{
   import cfg.Global;
   import control.IRenderControl;
   import control.ObjectManager;
   import control.effect.HitEffectControl;
   import data.ActionData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.display.Sprite;
   import render.IRenderItem;
   import render.cell.CellGraphicsWrapper;
   
   public class Effect extends Sprite implements IRenderItem
   {
      
      public var blockX:int;
      
      public var blockY:int;
      
      public var timeAddToScene:int;
      
      protected var m_data:ActionData;
      
      protected var m_currTime:int;
      
      protected var m_prevTime:int;
      
      protected var m_renderControl:IRenderControl;
      
      protected var m_cell:CellGraphicsWrapper;
      
      protected var m_shape:Shape;
      
      protected var m_lifeTime:int;
      
      public function Effect(param1:IRenderControl)
      {
         super();
         mouseChildren = false;
         mouseEnabled = false;
         m_renderControl = param1;
         m_shape = new Shape();
         addChild(m_shape);
         m_cell = new CellGraphicsWrapper(Global.g_ResourcesManager,m_shape.graphics,12);
      }
      
      public function setRandomData(param1:ActionData) : void
      {
         m_data = param1;
         m_cell.reset(m_data);
         m_lifeTime = 0;
         m_currTime = 0;
         var _loc3_:int = 0;
         var _loc4_:int = Math.random() * 25;
         var _loc2_:int = _loc4_ + 5;
         trace("_start = " + _loc4_);
         _loc3_ = 0;
         while(_loc3_ < m_data.m_dIval.length)
         {
            if(_loc3_ >= _loc4_ && _loc3_ < _loc2_)
            {
               m_lifeTime += m_data.m_dIval[_loc3_];
            }
            else
            {
               m_data.m_dIval[_loc3_] = 0;
            }
            _loc3_++;
         }
         m_data.m_fNum = _loc3_;
      }
      
      public function resetData(param1:ActionData) : void
      {
         var _loc2_:int = 0;
         m_data = param1;
         m_cell.reset(m_data);
         m_lifeTime = 0;
         m_currTime = 0;
         _loc2_ = 0;
         while(_loc2_ < m_data.m_dIval.length)
         {
            m_lifeTime += m_data.m_dIval[_loc2_];
            _loc2_++;
         }
         m_data.m_fNum = _loc2_;
      }
      
      public function set h(param1:Number) : void
      {
      }
      
      public function get h() : Number
      {
         return 0;
      }
      
      public function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void
      {
      }
      
      public function removeEffect(param1:int) : void
      {
      }
      
      public function refresh(param1:int) : void
      {
         m_currTime += param1;
         m_shape.graphics.clear();
         m_cell.render(param1);
         if(m_currTime >= m_lifeTime)
         {
            destroy();
            return;
         }
      }
      
      public function destroy() : void
      {
         m_renderControl.removeItem(this);
         m_data = null;
         m_shape.graphics.clear();
         if(parent)
         {
            parent.removeChild(this);
         }
         HitEffectControl.recycleEffect(this);
         recycle();
      }
      
      protected function recycle() : void
      {
         ObjectManager.getInstance().recycleEffect(this);
      }
      
      public function get self() : DisplayObjectContainer
      {
         return this;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

