package control.mouse
{
   import cfg.Global;
   import control.mouse.state.StateMouseNormal;
   import control.mouse.state.StateMouseSell;
   import control.mouse.state.StateMouseSplit;
   import control.mouse.state.StateMouseStratch;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.ui.Mouse;
   import signal.SignalManager;
   
   public final class MouseControl implements IMouseControl
   {
      
      private static var g_instance:MouseControl;
      
      private var m_container:Sprite;
      
      private var m_stateCurrent:IStateMouse;
      
      private var m_stateNext:IStateMouse;
      
      public var m_stateNormal:IStateMouse;
      
      public var m_stateSplit:IStateMouse;
      
      public var m_stateUse:IStateMouse;
      
      public var m_stateDrop:IStateMouse;
      
      public var m_stateRepair:IStateMouse;
      
      public var m_stateSell:IStateMouse;
      
      public var m_stateChuoChuoGun:IStateMouse;
      
      private var m_stateStratch:IStateMouse;
      
      private var m_stateHugeStratch:IStateMouse;
      
      private var currentCursor:DisplayObject;
      
      public function MouseControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : MouseControl
      {
         if(g_instance == null)
         {
            g_instance = new MouseControl();
         }
         return g_instance;
      }
      
      public function get stateStrach() : IStateMouse
      {
         if(!m_stateStratch)
         {
            m_stateStratch = new StateMouseStratch(m_container,"Fla_Lottery_Eraser");
         }
         return m_stateStratch;
      }
      
      public function get stateHugeStratcher() : IStateMouse
      {
         if(!m_stateHugeStratch)
         {
            m_stateHugeStratch = new StateMouseStratch(m_container,"Fla_Lottery_Stratcher_Huge");
         }
         return m_stateHugeStratch;
      }
      
      private function init() : void
      {
         this.initContainer();
         this.initState();
         this.initEvent();
      }
      
      private function initEvent() : void
      {
         Global.g_Stage.addEventListener("mouseUp",this.onStageMouseUp);
         Global.g_Stage.addEventListener("click",this.onStageMouseClick);
         SignalManager.siMouseControl.add(siIsDrag);
         SignalManager.siMouseDown.add(onMouseDown);
      }
      
      private function siIsDrag(param1:IMInteractive) : void
      {
         if(MouseControl.getInstance().getCurrentDragThing() === param1)
         {
            MouseControl.getInstance().forceToClearDragingThing();
         }
      }
      
      public function switchState(param1:IStateMouse) : void
      {
         if(this.m_stateCurrent)
         {
            this.m_stateCurrent.exit();
         }
         this.backToNormalDrag();
         this.m_stateCurrent = param1;
         this.m_stateCurrent.enter();
      }
      
      public function switchCursor(param1:DisplayObject, param2:DisplayObject) : void
      {
         if(param1 && param2)
         {
            currentCursor = param2;
            param1.addEventListener("mouseOver",onZoomOver);
         }
      }
      
      public function resetMcCursor(param1:DisplayObject, param2:DisplayObject) : void
      {
         if(param1 && param2)
         {
            currentCursor = param2;
            param1.removeEventListener("mouseOut",onZoomOut);
            if((param1 as MovieClip).contains(param2))
            {
               (param1 as MovieClip).removeChild(param2);
            }
         }
      }
      
      protected function onZoomOut(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = currentCursor as MovieClip;
         var _loc3_:MovieClip = param1.currentTarget as MovieClip;
         Mouse.show();
         try
         {
            _loc3_.removeChild(_loc2_);
            _loc3_.removeEventListener("mouseMove",onZoomMove);
         }
         catch(err:Error)
         {
            trace(err.toString() + ",请在关闭面板的时候调用resetMouseCursor");
         }
      }
      
      protected function onZoomOver(param1:MouseEvent) : void
      {
         Mouse.hide();
         var _loc2_:MovieClip = currentCursor as MovieClip;
         var _loc3_:MovieClip = param1.currentTarget as MovieClip;
         _loc2_.x = param1.localX;
         _loc2_.y = param1.localY;
         _loc3_.addChild(_loc2_);
         _loc3_.addEventListener("mouseMove",onZoomMove);
         _loc3_.addEventListener("mouseOut",onZoomOut);
      }
      
      protected function onZoomMove(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = currentCursor as MovieClip;
         _loc2_.x = param1.localX;
         _loc2_.y = param1.localY;
      }
      
      public function enterOrExitState(param1:IStateMouse) : void
      {
         if(this.m_stateCurrent == param1)
         {
            this.m_stateNext = m_stateNormal;
         }
         else
         {
            this.m_stateNext = param1;
         }
         switchState(this.m_stateNext);
      }
      
      private function onStateComplete(param1:Event) : void
      {
         param1.target.removeEventListener("complete",this.onStateComplete);
         this.m_stateCurrent = this.m_stateNext;
         this.m_stateNext = null;
         this.m_stateCurrent.enter();
      }
      
      private function initState() : void
      {
         m_stateNormal = new StateMouseNormal(m_container);
         m_stateSplit = new StateMouseSplit(m_container);
         m_stateSell = new StateMouseSell(m_container);
         m_stateCurrent = m_stateNormal;
      }
      
      private function onStageMouseUp(param1:MouseEvent) : void
      {
         this.m_stateCurrent.onMouseUp(null);
      }
      
      private function onStageMouseClick(param1:MouseEvent) : void
      {
         this.m_stateCurrent.onMouseClick(null);
      }
      
      public function onMouseDown(param1:IMInteractive) : void
      {
         this.m_stateCurrent.onMouseDown(param1);
      }
      
      public function onMouseMove(param1:IMInteractive) : void
      {
         this.m_stateCurrent.onMouseMove(null);
      }
      
      public function onClick(param1:IMInteractive) : void
      {
         this.m_stateCurrent.onMouseClick(param1);
      }
      
      public function onMouseUp(param1:IMInteractive) : void
      {
         this.m_stateCurrent.onMouseUp(param1);
      }
      
      public function onMouseDoubleClick(param1:IMInteractive) : void
      {
         this.m_stateCurrent.onMouseDoubleClick(param1);
      }
      
      public function isMouseDragingSomeThing() : Boolean
      {
         return this.m_stateCurrent.isDragingSomeThing();
      }
      
      public function getCurrentDragThing() : IMInteractive
      {
         return this.m_stateCurrent.getDragingTing();
      }
      
      public function forceToClearDragingThing() : void
      {
         this.m_stateCurrent.onMouseUp(null);
      }
      
      public function backToNormalDrag() : void
      {
         this.m_container.x = Global.g_Stage.mouseX;
         this.m_container.y = Global.g_Stage.mouseY;
         this.m_container.startDrag();
      }
      
      private function initContainer() : void
      {
         this.m_container = new Sprite();
         this.m_container.mouseChildren = false;
         this.m_container.mouseEnabled = false;
         this.backToNormalDrag();
         Global.g_Stage.addChild(this.m_container);
      }
   }
}

