package wx.core
{
   import cfg.*;
   import control.AbsSceneManager;
   import flash.display.*;
   import flash.events.Event;
   import flash.geom.*;
   import flash.utils.getTimer;
   import ui.PopUpControl;
   import utils.DisplayTool;
   import wx.*;
   import wx.events.*;
   
   public class UIComponent extends Sprite
   {
      
      public static const SHOW:String = "SHOW";
      
      public static const HIDE:String = "HIDE";
      
      public static const EXCLUSIVE_NORMAL:int = 0;
      
      public static const EXCLUSIVE_FULLSCREEN:int = 1;
      
      public static const EXCLUSIVE_NEEDMAIN:int = 2;
      
      public static const EXCLUSIVE_MAIN:int = 3;
      
      public static const EXCLUSIVE_AFTERPASS:int = 4;
      
      protected var layoutRec:Rectangle;
      
      protected var app:Stage;
      
      public var paddingLeft:int = 0;
      
      public var paddingTop:int = 0;
      
      public var paddingRight:int = 0;
      
      public var paddingBottom:int = 0;
      
      protected var measuredWidth:Number = 0;
      
      protected var measuredHeight:Number = 0;
      
      protected var measuredMinWidth:Number = 0;
      
      protected var measuredMinHeight:Number = 0;
      
      protected var measuredMaxWidth:Number = 0;
      
      protected var measuredMaxHeight:Number = 0;
      
      private var m_invalidatePropertiesFlag:Boolean = false;
      
      private var m_invalidateSizeFlag:Boolean = false;
      
      private var m_invalidateDisplayListFlag:Boolean = false;
      
      private var m_x:int;
      
      private var m_y:int;
      
      private var m_width:Number;
      
      private var m_height:Number;
      
      private var m_initialized:Boolean = false;
      
      private var m_isPopUp:Boolean = false;
      
      private var m_includeInLayout:Boolean = true;
      
      private var m_owner:DisplayObjectContainer;
      
      protected var m_isSideBar:Boolean = false;
      
      protected var m_layer:int;
      
      private var m_closeByEsc:Boolean = true;
      
      private var m_hasMask:Boolean = false;
      
      private var m_isExclusive:Boolean = false;
      
      private var m_exclusiveType:int = 0;
      
      private var m_isScaleEff:Boolean = false;
      
      protected var m_mcVector:Vector.<Object>;
      
      public function UIComponent()
      {
         super();
         this.initialize();
         this.app = Global.g_Stage;
      }
      
      public function get isSideBar() : Boolean
      {
         return this.m_isSideBar;
      }
      
      public function set isSideBar(param1:Boolean) : void
      {
         this.m_isSideBar = param1;
      }
      
      public function get exclusiveType() : int
      {
         return this.m_exclusiveType;
      }
      
      public function set exclusiveType(param1:int) : void
      {
         this.m_exclusiveType = param1;
      }
      
      public function pushMovingObject(param1:Object) : void
      {
         if(!this.m_mcVector)
         {
            this.m_mcVector = new Vector.<Object>();
         }
         if(param1 is MovieClip || param1 is SimpleButton)
         {
            this.m_mcVector.push(param1);
         }
      }
      
      public function stopAllMovieClips2() : void
      {
         var _loc2_:Object = null;
         var _loc3_:Number = NaN;
         var _loc1_:Number = getTimer();
         for each(_loc2_ in this.m_mcVector)
         {
            DisplayTool.stopMovieClip(_loc2_);
         }
         _loc3_ = getTimer();
      }
      
      public function playAllMovieClips() : void
      {
         var _loc1_:Object = null;
         for each(_loc1_ in this.m_mcVector)
         {
            DisplayTool.playMovieClip(_loc1_);
         }
      }
      
      public function get isScaleEff() : Boolean
      {
         return this.m_isScaleEff;
      }
      
      public function set isScaleEff(param1:Boolean) : void
      {
         this.m_isScaleEff = param1;
      }
      
      public function get isExclusive() : Boolean
      {
         return this.m_isExclusive;
      }
      
      public function set isExclusive(param1:Boolean) : void
      {
         this.m_isExclusive = param1;
      }
      
      public function get closeByEsc() : Boolean
      {
         return this.m_closeByEsc;
      }
      
      public function set closeByEsc(param1:Boolean) : void
      {
         this.m_closeByEsc = param1;
      }
      
      public function get hasMask() : Boolean
      {
         return this.m_hasMask;
      }
      
      public function set hasMask(param1:Boolean) : void
      {
         if(this.isPopUp)
         {
            throw new Error("不能改变已经popUp的框的hasMask属性！");
         }
         this.m_hasMask = param1;
      }
      
      public function get layer() : int
      {
         return this.m_layer;
      }
      
      public function set layer(param1:int) : void
      {
         if(this.isPopUp)
         {
            throw new Error("popUp中的元件不能改变其layer");
         }
         this.m_layer = param1;
      }
      
      protected function initialize() : void
      {
         if(this.initialized)
         {
            return;
         }
         this.m_layer = AbsSceneManager.LAYER_UI;
         this.createChildren();
         this.childrenCreated();
         this.initializationComplete();
         tabEnabled = false;
      }
      
      protected function pushAllMovingObjects() : void
      {
      }
      
      protected function createChildren() : void
      {
      }
      
      protected function childrenCreated() : void
      {
         this.invalidateProperties();
         this.invalidateSize();
         this.invalidateDisplayList();
      }
      
      protected function initializationComplete() : void
      {
      }
      
      protected function invalidateProperties() : void
      {
         if(!this.m_invalidatePropertiesFlag)
         {
            this.m_invalidatePropertiesFlag = true;
            this.validateProperties();
         }
      }
      
      protected function invalidateSize() : void
      {
         if(!this.m_invalidateSizeFlag)
         {
            this.m_invalidateSizeFlag = true;
            this.validateSize();
         }
      }
      
      protected function invalidateDisplayList() : void
      {
         if(!this.m_invalidateDisplayListFlag)
         {
            this.m_invalidateDisplayListFlag = true;
            this.validateDisplayList();
         }
      }
      
      protected function validateProperties() : void
      {
         if(this.m_invalidatePropertiesFlag)
         {
            this.commitProperties();
            this.m_invalidatePropertiesFlag = false;
         }
      }
      
      protected function validateSize(param1:Boolean = false) : void
      {
         if(this.m_invalidateSizeFlag)
         {
            this.measure();
            this.m_invalidateSizeFlag = false;
         }
      }
      
      protected function commitProperties() : void
      {
      }
      
      protected function measure() : void
      {
         this.measuredWidth = 0;
         this.measuredHeight = 0;
      }
      
      protected function validateDisplayList() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(this.m_invalidateDisplayListFlag)
         {
            _loc1_ = this.measuredWidth;
            _loc2_ = this.measuredHeight;
            _loc1_ = Math.max(this.measuredWidth,this.measuredMinWidth);
            _loc2_ = Math.max(this.measuredHeight,this.measuredMinHeight);
            if(this.measuredMaxWidth > this.measuredMinWidth)
            {
               _loc1_ = Math.min(_loc1_,this.measuredMaxWidth);
            }
            if(this.measuredMaxWidth > this.measuredMinWidth)
            {
               _loc2_ = Math.min(_loc2_,this.measuredMaxWidth);
            }
            this.updateDisplayList(_loc1_,_loc2_);
            this.m_invalidateDisplayListFlag = false;
         }
      }
      
      protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         if(!this.layoutRec)
         {
            this.layoutRec = new Rectangle();
         }
         this.layoutRec.x = this.paddingLeft;
         this.layoutRec.y = this.paddingTop;
         this.layoutRec.width = param1 - this.paddingLeft - this.paddingRight;
         this.layoutRec.height = param2 - this.paddingTop - this.paddingBottom;
      }
      
      protected function validateNow() : void
      {
      }
      
      public function get initialized() : Boolean
      {
         return this.m_initialized;
      }
      
      public function set initialized(param1:Boolean) : void
      {
         this.m_initialized = param1;
         if(this.m_initialized)
         {
            dispatchEvent(new WxEvent(WxEvent.CREATION_COMPLETE));
         }
      }
      
      public function get isPopUp() : Boolean
      {
         return this.m_isPopUp;
      }
      
      public function set isPopUp(param1:Boolean) : void
      {
         this.m_isPopUp = param1;
      }
      
      public function get includeInLayout() : Boolean
      {
         return this.m_includeInLayout;
      }
      
      public function set includeInLayout(param1:Boolean) : void
      {
         this.m_includeInLayout = param1;
      }
      
      public function get owner() : DisplayObjectContainer
      {
         return this.m_owner;
      }
      
      public function set owner(param1:DisplayObjectContainer) : void
      {
         this.m_owner = param1;
      }
      
      public function setFocus(param1:Boolean) : void
      {
         if(param1)
         {
            if(Boolean(stage))
            {
               stage.focus = this;
            }
            else
            {
               this.app.focus = this;
            }
         }
         else if(Boolean(stage))
         {
            stage.focus = null;
         }
         else
         {
            this.app.focus = null;
         }
      }
      
      public function drawBackground(param1:uint, param2:Number = 1) : void
      {
         graphics.clear();
         graphics.beginFill(param1,param2);
         graphics.drawRect(0,0,this.measuredWidth,this.measuredHeight);
         graphics.endFill();
      }
      
      override public function get width() : Number
      {
         return this.measuredWidth;
      }
      
      override public function set width(param1:Number) : void
      {
         throw new Error("不能设置高度，使用 setActualSize(width:int,height:int)方法");
      }
      
      override public function get height() : Number
      {
         return this.measuredHeight;
      }
      
      override public function set height(param1:Number) : void
      {
         throw new Error("不能设置高度，使用 setActualSize(width:int,height:int)方法");
      }
      
      override public function get x() : Number
      {
         return super.x;
      }
      
      override public function set x(param1:Number) : void
      {
         this.move(param1,this.m_y);
      }
      
      override public function get y() : Number
      {
         return super.y;
      }
      
      override public function set y(param1:Number) : void
      {
         this.move(this.m_x,param1);
      }
      
      public function getExplicitOrMeasuredHeight() : int
      {
         return this.measuredHeight;
      }
      
      public function getExplicitOrMeasuredWidth() : int
      {
         return this.measuredWidth;
      }
      
      public function setActualSize(param1:Number, param2:Number) : void
      {
         var _loc3_:Boolean = false;
         if(this.m_width != param1)
         {
            this.m_width = param1;
            _loc3_ = true;
         }
         if(this.m_height != param2)
         {
            this.m_height = param2;
            _loc3_ = true;
         }
         if(_loc3_)
         {
            this.measuredWidth = this.m_width;
            this.measuredHeight = this.m_height;
            this.invalidateDisplayList();
            dispatchEvent(new ResizeEvent(ResizeEvent.RESIZE));
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         dispatchEvent(new WxEvent(param1 ? WxEvent.SHOW : WxEvent.HIDE));
         this.invalidateDisplayList();
      }
      
      public function move(param1:int, param2:int) : void
      {
         var _loc3_:Boolean = false;
         if(param1 != this.m_x)
         {
            this.m_x = param1;
            super.x = this.m_x;
            _loc3_ = true;
         }
         if(param2 != this.m_y)
         {
            this.m_y = param2;
            super.y = this.m_y;
            _loc3_ = true;
         }
         if(_loc3_)
         {
         }
      }
      
      protected function dispatchPropertyChangeEvent(param1:String, param2:Object, param3:Object) : void
      {
         if(hasEventListener(PropertyChangeEvent.PROPERTY_CHANGE))
         {
            dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,param1,param2,param3));
         }
      }
      
      public function addElement(param1:DisplayObject) : DisplayObject
      {
         return addChild(param1);
      }
      
      public function addElementAt(param1:DisplayObject, param2:int) : DisplayObject
      {
         return addChildAt(param1,param2);
      }
      
      public function removeAllElements() : void
      {
         var _loc1_:int = numChildren - 1;
         while(_loc1_ >= 0)
         {
            removeChildAt(_loc1_);
            _loc1_--;
         }
      }
      
      public function removeElement(param1:DisplayObject) : DisplayObject
      {
         return removeChild(param1);
      }
      
      public function removeElementAt(param1:int) : DisplayObject
      {
         return removeChildAt(param1);
      }
      
      public function setElementIndex(param1:DisplayObject, param2:int) : void
      {
         setChildIndex(param1,param2);
      }
      
      public function swapElements(param1:DisplayObject, param2:DisplayObject) : void
      {
         swapChildren(param1,param2);
      }
      
      public function swapElementsAt(param1:int, param2:int) : void
      {
         swapChildrenAt(param1,param2);
      }
      
      public function get numElements() : int
      {
         return numChildren;
      }
      
      public function getElementAt(param1:int) : DisplayObject
      {
         return getChildAt(param1);
      }
      
      public function getElementIndex(param1:DisplayObject) : int
      {
         return getChildIndex(param1);
      }
      
      public function destroy() : void
      {
         if(Boolean(stage))
         {
            stage.focus = null;
         }
         else
         {
            Global.g_Stage.focus = null;
         }
      }
      
      public function get minHeight() : Number
      {
         return this.measuredMinHeight;
      }
      
      public function show() : void
      {
         if(!this.isPopUp)
         {
            PopUpControl.addPopUp(this,null,this.m_hasMask);
            this.dispatchEvent(new Event(SHOW));
         }
      }
      
      public function hide() : void
      {
         if(this.isPopUp)
         {
            PopUpControl.removePopUp(this);
            this.dispatchEvent(new Event(HIDE));
         }
      }
   }
}

