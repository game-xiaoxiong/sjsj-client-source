package ui.chat.output
{
   import control.*;
   import control.ui.ChatControl;
   import flash.display.*;
   import flash.events.*;
   import flash.utils.*;
   import render.*;
   
   public final class OutputRenderControl implements IRenderItem
   {
      
      public static const COUNT_NUM:int = 30;
      
      private static var m_instance:OutputRenderControl;
      
      private var m_TfList:Array = [[],[],[],[],[]];
      
      private var m_delay:int;
      
      private var m_isUpdata:Boolean;
      
      private var m_renderItems:Dictionary;
      
      private var m_y:Array = [];
      
      private var m_chanID:int = 0;
      
      public function OutputRenderControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单列");
         }
         this.init();
      }
      
      public static function getInstance() : OutputRenderControl
      {
         if(m_instance == null)
         {
            m_instance = new OutputRenderControl();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         this.initTFList();
         this.m_renderItems = new Dictionary();
         RenderControl.getInstance().addItem(this);
      }
      
      private function initTFList() : void
      {
         var _loc1_:ChatMsgItem = null;
         var _loc4_:int = 0;
         this.m_chanID = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         for each(_loc4_ in ChatControl.ALL_CHANNEL)
         {
            this.m_TfList[_loc4_] = [];
            while(_loc3_ < 30)
            {
               _loc1_ = new ChatMsgItem();
               this.m_TfList[_loc4_][_loc3_] = _loc1_;
               _loc3_++;
            }
            _loc3_ = 0;
         }
      }
      
      private function updataStopRender() : void
      {
         var _loc1_:ChatMsgItem = null;
         this.clear();
         for each(_loc1_ in this.m_TfList[this.m_chanID])
         {
            if(_loc1_.isRenderFace && this.isChatRect(_loc1_))
            {
               this.m_renderItems[_loc1_] = _loc1_;
            }
         }
      }
      
      private function isChatRect(param1:ChatMsgItem) : Boolean
      {
         if(param1.y + param1.height + this.m_y[this.m_chanID] > 0)
         {
            if(param1.y + this.m_y[this.m_chanID] < 98)
            {
               return true;
            }
         }
         return false;
      }
      
      public function setDelay(param1:int, param2:int) : void
      {
         this.m_y[this.m_chanID] = param1;
         this.m_delay = param2;
         this.m_isUpdata = true;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:IRenderItem = null;
         for each(_loc2_ in this.m_renderItems)
         {
            _loc2_.refresh(param1);
         }
         this.m_delay -= param1;
         if(this.m_delay > 0)
         {
            return;
         }
         if(this.m_isUpdata)
         {
            this.m_isUpdata = false;
            this.updataStopRender();
         }
      }
      
      public function clear() : void
      {
         this.m_renderItems = new Dictionary();
      }
      
      public function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void
      {
      }
      
      public function removeEffect(param1:int) : void
      {
      }
      
      public function get x() : Number
      {
         return 0;
      }
      
      public function get y() : Number
      {
         return 0;
      }
      
      public function get h() : Number
      {
         return 0;
      }
      
      public function get self() : DisplayObjectContainer
      {
         return null;
      }
      
      public function set x(param1:Number) : void
      {
      }
      
      public function set y(param1:Number) : void
      {
      }
      
      public function set h(param1:Number) : void
      {
      }
      
      public function destroy() : void
      {
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         return false;
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return false;
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         return false;
      }
      
      public function getMsgItemList(param1:int) : Array
      {
         this.m_chanID = param1;
         return this.m_TfList[param1];
      }
      
      public function getMsgItem(param1:int, param2:int) : ChatMsgItem
      {
         this.m_chanID = param1;
         return this.m_TfList[param1][param2];
      }
   }
}

