package uiComponent.button
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import flash.text.TextField;
   import uiComponent.F_displayPlugin;
   
   public class F_button extends F_displayPlugin
   {
      
      public static const FILTER_GREY_COLOR:Array = [new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0])];
      
      private static const STATE_ARR:Array = new Array([1,2,3],[3,3,3],[1,1,1]);
      
      protected var m_button:SimpleButton;
      
      protected var m_overState:DisplayObject;
      
      protected var m_upState:DisplayObject;
      
      protected var m_downState:DisplayObject;
      
      private var m_selected:Boolean;
      
      private var m_index:int;
      
      private var m_label:String;
      
      private var _m_isGrey:Boolean = false;
      
      private var m_addListenerOver:Boolean = true;
      
      private var m_nowState:int;
      
      private var m_isWaitingMouseOver:Boolean;
      
      public function F_button(param1:SimpleButton)
      {
         super(param1);
         if(!param1)
         {
            throw Error("SimpleButton不能为空");
         }
         this.m_button = param1;
         this.initButton();
      }
      
      public function get addListenerOver() : Boolean
      {
         return this.m_addListenerOver;
      }
      
      public function set addListenerOver(param1:Boolean) : void
      {
         this.m_addListenerOver = param1;
      }
      
      public function get m_isGrey() : Boolean
      {
         return this._m_isGrey;
      }
      
      public function set m_isGrey(param1:Boolean) : void
      {
         this._m_isGrey = param1;
         if(param1)
         {
            this.m_button.filters = FILTER_GREY_COLOR;
            this.m_button.enabled = false;
         }
         else
         {
            this.m_button.filters = [];
            this.m_button.enabled = true;
         }
      }
      
      public function initButton() : void
      {
         this.m_overState = this.m_button.overState;
         this.m_upState = this.m_button.upState;
         this.m_downState = this.m_button.downState;
         this.m_button.tabEnabled = false;
         this.m_nowState = 0;
         this.m_button.addEventListener(Event.REMOVED_FROM_STAGE,this.onRemovedFromStage);
      }
      
      private function onRemovedFromStage(param1:Event) : void
      {
         this.showUpState();
      }
      
      public function get index() : int
      {
         return this.m_index;
      }
      
      public function set index(param1:int) : void
      {
         this.m_index = param1;
      }
      
      public function set label(param1:String) : void
      {
         var _loc2_:int = 0;
         var _loc3_:DisplayObjectContainer = null;
         var _loc4_:TextField = null;
         this.m_label = param1;
         _loc3_ = this.m_overState as DisplayObjectContainer;
         _loc2_ = 0;
         while(_loc2_ < _loc3_.numChildren)
         {
            if(_loc3_.getChildAt(_loc2_) is TextField)
            {
               _loc4_ = _loc3_.getChildAt(_loc2_) as TextField;
               _loc4_.text = this.m_label;
               _loc4_.mouseEnabled = false;
            }
            _loc2_++;
         }
         _loc3_ = this.m_upState as DisplayObjectContainer;
         _loc2_ = 0;
         while(_loc2_ < _loc3_.numChildren)
         {
            if(_loc3_.getChildAt(_loc2_) is TextField)
            {
               _loc4_ = _loc3_.getChildAt(_loc2_) as TextField;
               _loc4_.text = this.m_label;
               _loc4_.mouseEnabled = false;
            }
            _loc2_++;
         }
         _loc3_ = this.m_downState as DisplayObjectContainer;
         _loc2_ = 0;
         while(_loc2_ < _loc3_.numChildren)
         {
            if(_loc3_.getChildAt(_loc2_) is TextField)
            {
               _loc4_ = _loc3_.getChildAt(_loc2_) as TextField;
               _loc4_.text = this.m_label;
               _loc4_.mouseEnabled = false;
            }
            _loc2_++;
         }
         this.changeState(this.reGetState());
      }
      
      public function get button() : SimpleButton
      {
         return this.m_button;
      }
      
      override public function getSelf() : DisplayObject
      {
         return this.m_button;
      }
      
      public function get selected() : Boolean
      {
         return this.m_selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         if(this.m_selected == param1)
         {
            return;
         }
         this.m_selected = param1;
         this.changeState(this.reGetState());
      }
      
      public function set enabled(param1:Boolean) : void
      {
         if(this.m_button.enabled == param1)
         {
            return;
         }
         this.m_button.enabled = param1;
         if(param1 == false)
         {
            this.m_button.filters = FILTER_GREY_COLOR;
            this.m_button.mouseEnabled = false;
         }
         else
         {
            this.m_button.filters = null;
            this.m_button.mouseEnabled = true;
         }
         this.changeState(this.reGetState());
      }
      
      public function get enabled() : Boolean
      {
         return this.m_button.enabled;
      }
      
      public function keepOneState(param1:int = -1) : void
      {
         if(param1 == -1)
         {
            this.m_button.upState = this.getDisplayObj(this.m_nowState,0);
            this.m_button.overState = this.getDisplayObj(this.m_nowState,1);
            this.m_button.downState = this.getDisplayObj(this.m_nowState,2);
         }
         else
         {
            this.m_button.upState = this.getDisplayObj(this.m_nowState,param1);
            this.m_button.overState = this.getDisplayObj(this.m_nowState,param1);
            this.m_button.downState = this.getDisplayObj(this.m_nowState,param1);
         }
      }
      
      public function showUpState() : void
      {
         if(this.m_addListenerOver)
         {
            this.m_button.addEventListener(MouseEvent.MOUSE_OVER,this.onWaitingMouseOver);
         }
         this.m_isWaitingMouseOver = true;
         this.resetState();
      }
      
      private function onWaitingMouseOver(param1:MouseEvent) : void
      {
         this.m_button.removeEventListener(MouseEvent.MOUSE_OVER,this.onWaitingMouseOver);
         this.m_isWaitingMouseOver = false;
         this.resetState();
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      private function changeState(param1:int) : void
      {
         if(this.m_nowState == param1)
         {
            return;
         }
         this.m_nowState = param1;
         this.resetState();
      }
      
      private function resetState() : void
      {
         if(this.m_isWaitingMouseOver)
         {
            this.m_button.upState = this.getDisplayObj(this.m_nowState,0);
            this.m_button.overState = this.getDisplayObj(this.m_nowState,0);
            this.m_button.downState = this.getDisplayObj(this.m_nowState,0);
         }
         else
         {
            this.m_button.upState = this.getDisplayObj(this.m_nowState,0);
            this.m_button.overState = this.getDisplayObj(this.m_nowState,1);
            this.m_button.downState = this.getDisplayObj(this.m_nowState,2);
         }
      }
      
      private function getDisplayObj(param1:int, param2:int) : DisplayObject
      {
         var _loc3_:DisplayObject = null;
         switch(STATE_ARR[param1][param2])
         {
            case 1:
               _loc3_ = this.m_upState;
               break;
            case 2:
               _loc3_ = this.m_overState;
               break;
            case 3:
               _loc3_ = this.m_downState;
         }
         return _loc3_;
      }
      
      private function reGetState() : int
      {
         if(!this.enabled)
         {
            return 2;
         }
         if(this.selected)
         {
            return 1;
         }
         return 0;
      }
      
      public function appGrey(param1:Boolean, param2:Boolean = true) : void
      {
         this._m_isGrey = param1;
         if(param1)
         {
            this.m_button.filters = FILTER_GREY_COLOR;
         }
         else
         {
            this.m_button.filters = [];
         }
         if(param2)
         {
            if(param1)
            {
               this.m_button.mouseEnabled = false;
            }
            else
            {
               this.m_button.mouseEnabled = true;
            }
         }
      }
      
      public function addGrey(param1:Boolean) : void
      {
         if(param1)
         {
            this.m_button.filters = FILTER_GREY_COLOR;
         }
         else
         {
            this.m_button.filters = [];
         }
      }
   }
}

