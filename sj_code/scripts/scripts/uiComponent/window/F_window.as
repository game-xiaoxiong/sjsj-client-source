package uiComponent.window
{
   import cfg.Global;
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveDownUp;
   import data.AbsIconData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.getQualifiedClassName;
   import module.StaticModule;
   import ui.PopUpControl;
   import uiComponent.button.F_button;
   import uiComponent.myInterface.IChildFunction;
   
   public class F_window extends ResetUIComponent implements IMIMoveDownUp
   {
      
      protected var m_mainView:MovieClip;
      
      protected var m_container:DisplayObjectContainer;
      
      protected var m_closeBtn:F_button;
      
      protected var titleBar:Sprite;
      
      protected var titleHeight:int = 52;
      
      protected var m_showCloseButton:Boolean = true;
      
      protected var m_showTitleBar:Boolean = true;
      
      protected var m_title:String;
      
      protected var titleChanged:Boolean = false;
      
      private var m_moveable:Boolean = true;
      
      private var m_enabled:Boolean = true;
      
      protected var m_windowId:int = -1;
      
      protected var m_childFuncVec:Vector.<IChildFunction>;
      
      public function F_window(param1:MovieClip = null)
      {
         if(this.m_mainView == null && param1 != null)
         {
            this.m_mainView = param1;
         }
         super();
         isScaleEff = true;
      }
      
      override protected function initialize() : void
      {
         var _loc1_:IChildFunction = null;
         var _loc2_:Array = null;
         if(initialized)
         {
            return;
         }
         super.initialize();
         if(Boolean(this.m_childFuncVec))
         {
            for each(_loc1_ in this.m_childFuncVec)
            {
               _loc2_ = _loc1_.resourceArr;
               this.addResourceArr(_loc2_);
            }
         }
      }
      
      public function set closeBtn(param1:SimpleButton) : void
      {
         this.m_closeBtn = new F_button(param1);
         if(Boolean(this.m_closeBtn))
         {
            this.m_closeBtn.addEventListener(MouseEvent.CLICK,this.closeBtn_clickHandler);
         }
      }
      
      public function get showCloseButton() : Boolean
      {
         return this.m_showCloseButton;
      }
      
      public function set showCloseButton(param1:Boolean) : void
      {
         this.m_showCloseButton = param1;
         invalidateProperties();
      }
      
      public function get showTitleBar() : Boolean
      {
         return this.m_showTitleBar;
      }
      
      public function set showTitleBar(param1:Boolean) : void
      {
         this.m_showTitleBar = param1;
         invalidateProperties();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.titleBar = new Sprite();
         this.m_mainView.addChildAt(this.titleBar,1);
         this.titleBar.addEventListener(MouseEvent.MOUSE_UP,this.titleBar_mouseUpHandler);
         this.titleBar.addEventListener(MouseEvent.MOUSE_DOWN,this.titleBar_mouseDownHandler);
         this.showAfterChildren();
      }
      
      private function onDebugClick(param1:MouseEvent) : void
      {
         if(Boolean(Global.g_commandModule) && Boolean(Global.g_commandModule.checkIsDebugModeOpen()))
         {
            Global.g_promptControl.namespace1::debugText("点击的界面类为" + getQualifiedClassName(this));
         }
      }
      
      protected function showAfterChildren() : void
      {
         addEventListener(MouseEvent.MOUSE_DOWN,this.windown_mouseDownHandler);
         if(!this.m_mainView)
         {
            return;
         }
         addChild(this.m_mainView);
         if(Boolean(this.m_mainView["fla_btnClose"]) && this.m_mainView["fla_btnClose"] is SimpleButton)
         {
            this.closeBtn = this.m_mainView["fla_btnClose"];
         }
         if(Boolean(this.m_mainView["fla_mcContainer"]))
         {
            this.m_container = this.m_mainView["fla_mcContainer"] as DisplayObjectContainer;
         }
         this.createChildFuncChildren();
      }
      
      protected function createChildFuncChildren() : void
      {
         var _loc1_:IChildFunction = null;
         if(Boolean(this.m_childFuncVec))
         {
            for each(_loc1_ in this.m_childFuncVec)
            {
               _loc1_.createChildren(this.m_mainView);
               _loc1_.pushMovingObject(this);
            }
         }
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!this.m_mainView)
         {
            return;
         }
         measuredHeight = this.m_mainView.height;
         measuredWidth = this.m_mainView.width;
      }
      
      override protected function commitProperties() : void
      {
         super.commitProperties();
         if(Boolean(this.m_closeBtn))
         {
            this.m_closeBtn.visible = this.m_showCloseButton;
         }
         if(Boolean(this.titleBar))
         {
            this.titleBar.visible = this.m_showTitleBar;
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         this.titleBar.graphics.clear();
         this.titleBar.graphics.beginFill(16711935,0);
         this.titleBar.graphics.drawRect(0,0,param1,this.titleHeight);
         this.titleBar.graphics.endFill();
      }
      
      public function get windowId() : int
      {
         return this.m_windowId;
      }
      
      protected function titleBar_mouseDownHandler(param1:MouseEvent) : void
      {
         StaticModule.mouseControl.onMouseDown(this);
      }
      
      protected function windown_mouseDownHandler(param1:MouseEvent) : void
      {
         PopUpControl.switchWindowToTop(this);
      }
      
      protected function titleBar_mouseUpHandler(param1:MouseEvent) : void
      {
      }
      
      protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.windowClose();
      }
      
      public function windowClose() : void
      {
         hide();
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      public function set enabled(param1:Boolean) : void
      {
         this.m_enabled = param1;
      }
      
      public function get enabled() : Boolean
      {
         return this.m_enabled;
      }
      
      public function set moveable(param1:Boolean) : void
      {
         this.m_moveable = param1;
      }
      
      public function get moveable() : Boolean
      {
         return this.m_moveable;
      }
      
      public function set offsetX(param1:int) : void
      {
      }
      
      public function get offsetX() : int
      {
         return -mouseX;
      }
      
      public function set offsetY(param1:int) : void
      {
      }
      
      public function get offsetY() : int
      {
         return -mouseY;
      }
      
      public function set orgParent(param1:DisplayObjectContainer) : void
      {
      }
      
      public function get orgParent() : DisplayObjectContainer
      {
         return Global.g_SceneManager.getLayer(this.layer);
      }
      
      public function get moveProxy() : DisplayObject
      {
         return this;
      }
      
      public function get self() : DisplayObject
      {
         return this;
      }
      
      public function get absIconData() : AbsIconData
      {
         return null;
      }
      
      public function set parentMoveAccept(param1:IMIMoveAccept) : void
      {
      }
      
      public function get parentMoveAccept() : IMIMoveAccept
      {
         return null;
      }
      
      public function set toIndex(param1:int) : void
      {
      }
      
      public function get toIndex() : int
      {
         return -1;
      }
      
      public function set orgIndex(param1:int) : void
      {
      }
      
      public function get orgIndex() : int
      {
         return -1;
      }
   }
}

namespace namespace1 = "ui.prompt:IPromptControl";
