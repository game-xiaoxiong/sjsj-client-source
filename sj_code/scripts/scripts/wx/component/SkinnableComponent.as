package wx.component
{
   import flash.display.DisplayObject;
   import flash.utils.getDefinitionByName;
   import wx.core.ISkin;
   import wx.core.IStatefulSkin;
   import wx.core.IStatelessSkin;
   import wx.core.UIComponent;
   
   public class SkinnableComponent extends UIComponent
   {
      
      private var m_skin:Object;
      
      private var m_skinChanged:Boolean = false;
      
      protected var m_skinInstance:ISkin;
      
      protected var m_stateType:StatelessType;
      
      public function SkinnableComponent()
      {
         super();
      }
      
      public function get skin() : Object
      {
         return this.m_skin;
      }
      
      public function set skin(param1:Object) : void
      {
         if(this.m_skin != param1)
         {
            this.m_skin = param1;
            this.m_skinChanged = true;
            invalidateProperties();
         }
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
      }
      
      override protected function commitProperties() : void
      {
         super.commitProperties();
         if(this.m_skinChanged)
         {
            this.m_skinChanged = false;
            this.createSkin();
         }
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(Boolean(this.m_skinInstance))
         {
            measuredMinWidth = DisplayObject(this.m_skinInstance).width;
            measuredMinHeight = DisplayObject(this.m_skinInstance).height;
            measuredWidth = Math.max(measuredWidth,measuredMinWidth);
            measuredHeight = Math.max(measuredMinHeight,measuredMinHeight);
            invalidateDisplayList();
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         super.updateDisplayList(param1,param2);
         if(Boolean(this.m_skinInstance))
         {
            _loc3_ = this.m_skinInstance.edgeMetrics.left;
            _loc4_ = this.m_skinInstance.edgeMetrics.top;
            _loc5_ = this.m_skinInstance.edgeMetrics.right;
            _loc6_ = this.m_skinInstance.edgeMetrics.bottom;
         }
         layoutRec.x += _loc3_;
         layoutRec.y += _loc4_;
         layoutRec.width -= _loc3_ + _loc5_;
         layoutRec.height -= _loc4_ + _loc6_;
         if(Boolean(this.m_skinInstance))
         {
            if(this.m_skinInstance is IStatelessSkin)
            {
               IStatelessSkin(this.m_skinInstance).updateDisplayList(param1,param2);
            }
            else if(this.m_skinInstance is IStatefulSkin)
            {
               IStatefulSkin(this.m_skinInstance).updateDisplayList(param1,param2,this.m_stateType);
            }
         }
      }
      
      private function createSkin() : void
      {
         var _loc1_:Class = null;
         if(!this.m_skin)
         {
            this.m_skinInstance = null;
            removeChildAt(0);
            invalidateSize();
            invalidateDisplayList();
            return;
         }
         switch(!this.m_skinInstance)
         {
            case this.m_skin is DisplayObject:
               this.m_skinInstance = this.m_skin as ISkin;
               addChildAt(DisplayObject(this.m_skinInstance),0);
               break;
            case this.m_skin is String:
               _loc1_ = getDefinitionByName(String(this.skin)) as Class;
               this.m_skinInstance = new _loc1_();
               addChildAt(DisplayObject(this.m_skinInstance),0);
               break;
            case this.m_skin is Class:
               this.m_skinInstance = new this.m_skin();
               addChildAt(DisplayObject(this.m_skinInstance),0);
         }
         DisplayObject(this.m_skinInstance).cacheAsBitmap = true;
         invalidateSize();
         invalidateDisplayList();
      }
   }
}

