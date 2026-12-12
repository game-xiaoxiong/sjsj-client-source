package uiComponent
{
   import cfg.Global;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import module.StaticModule;
   import uiComponent.event.PluginMouseEvent;
   
   public class F_displayPlugin extends EventDispatcher
   {
      
      protected var m_displayObject:DisplayObject;
      
      protected var m_name:String;
      
      protected var m_stage:Stage;
      
      private var m_isPopUp:Boolean;
      
      protected var m_stopDisplayEvent:int;
      
      public function F_displayPlugin(param1:DisplayObject)
      {
         super();
         this.m_displayObject = param1;
         this.initialize();
      }
      
      public function get isPopUp() : Boolean
      {
         return this.m_isPopUp;
      }
      
      public function set isPopUp(param1:Boolean) : void
      {
         this.m_isPopUp = param1;
      }
      
      protected function initialize() : void
      {
         this.m_stage = Global.g_Stage;
      }
      
      private function dispatchMouseEvent(param1:Event) : void
      {
         this.m_stopDisplayEvent = 0;
         if(param1 is MouseEvent)
         {
            dispatchEvent(new PluginMouseEvent(param1.type));
         }
         if(this.m_stopDisplayEvent == 1)
         {
            param1.stopPropagation();
         }
         else if(this.m_stopDisplayEvent == 2)
         {
            param1.stopImmediatePropagation();
         }
         this.m_stopDisplayEvent = 0;
      }
      
      public function stopImmediatePropagation() : void
      {
         this.m_stopDisplayEvent = 2;
      }
      
      public function stopPropagation() : void
      {
         this.m_stopDisplayEvent = 1;
      }
      
      public function set y(param1:Number) : void
      {
         this.m_displayObject.y = param1;
      }
      
      public function get y() : Number
      {
         return this.m_displayObject.y;
      }
      
      public function set x(param1:Number) : void
      {
         this.m_displayObject.x = param1;
      }
      
      public function get x() : Number
      {
         return this.m_displayObject.x;
      }
      
      public function set alpha(param1:Number) : void
      {
         this.m_displayObject.alpha = param1;
      }
      
      public function get alpha() : Number
      {
         return this.m_displayObject.alpha;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_displayObject.visible = param1;
      }
      
      public function get visible() : Boolean
      {
         return this.m_displayObject.visible;
      }
      
      public function get width() : Number
      {
         return this.m_displayObject.width;
      }
      
      public function get height() : Number
      {
         return this.m_displayObject.height;
      }
      
      override public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         super.addEventListener(param1,param2,param3,param4,param5);
         if(this.checkIsMouseEvent(param1) && Boolean(this.m_displayObject))
         {
            this.m_displayObject.addEventListener(param1,this.dispatchMouseEvent,param3,param4,param5);
         }
      }
      
      private function checkIsMouseEvent(param1:String) : Boolean
      {
         if(param1 == MouseEvent.CLICK || param1 == MouseEvent.DOUBLE_CLICK || param1 == MouseEvent.MOUSE_DOWN || param1 == MouseEvent.MOUSE_MOVE || param1 == MouseEvent.MOUSE_OUT || param1 == MouseEvent.MOUSE_OVER || param1 == MouseEvent.MOUSE_UP || param1 == MouseEvent.MOUSE_WHEEL)
         {
            return true;
         }
         return false;
      }
      
      override public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         super.removeEventListener(param1,param2,param3);
         if(Boolean(this.m_displayObject) && this.m_displayObject.hasEventListener(param1))
         {
            this.m_displayObject.removeEventListener(param1,this.dispatchMouseEvent,param3);
         }
      }
      
      public function addDisObjectEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         this.m_displayObject.addEventListener(param1,param2,param3,param4,param5);
      }
      
      public function removeDisObjectEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         this.m_displayObject.removeEventListener(param1,param2,param3);
      }
      
      public function dispatchDisObjectEvent(param1:Event) : Boolean
      {
         return this.m_displayObject.dispatchEvent(param1);
      }
      
      public function set name(param1:String) : void
      {
         this.m_name = param1;
      }
      
      public function get name() : String
      {
         return this.m_name;
      }
      
      public function getSelf() : DisplayObject
      {
         return this.m_displayObject;
      }
      
      public function destroy() : void
      {
         if(Boolean(this.m_displayObject) && Boolean(this.m_displayObject.stage))
         {
            this.m_displayObject.stage.focus = null;
         }
         else
         {
            Global.g_Stage.focus = null;
         }
         this.m_isPopUp = false;
      }
      
      public function startDrag(param1:Boolean, param2:Rectangle) : void
      {
         if(this.m_displayObject is Sprite)
         {
            (this.m_displayObject as Sprite).startDrag(param1,param2);
         }
      }
      
      public function stopDrag() : void
      {
         if(this.m_displayObject is Sprite)
         {
            (this.m_displayObject as Sprite).stopDrag();
         }
         StaticModule.mouseControl.namespace1::backToNormalDrag();
      }
   }
}

namespace namespace1 = "control.mouse:IMouseControl";
