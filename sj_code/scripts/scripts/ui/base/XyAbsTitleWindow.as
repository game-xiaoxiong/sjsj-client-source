package ui.base
{
   import cfg.Global;
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveDownUp;
   import data.AbsIconData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.events.MouseEvent;
   import signal.SignalManager;
   import wx.component.TitleWindow;
   
   public class XyAbsTitleWindow extends TitleWindow implements IMIMoveDownUp
   {
      
      private var m_moveable:Boolean = true;
      
      private var m_enabled:Boolean = true;
      
      protected var m_windowId:int = -1;
      
      public function XyAbsTitleWindow()
      {
         super();
      }
      
      override protected function titleBar_mouseDownHandler(param1:MouseEvent) : void
      {
         SignalManager.siOptionsHideList.dispatch();
         SignalManager.siMouseDown.dispatch(this);
      }
      
      public function get windowId() : int
      {
         return this.m_windowId;
      }
      
      override protected function titleBar_mouseUpHandler(param1:MouseEvent) : void
      {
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

