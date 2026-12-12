package ui.messageWindow.chat
{
   import control.*;
   import flash.display.*;
   import flash.events.*;
   import flash.utils.*;
   import render.*;
   
   public class FriendRenderControl implements IRenderItem
   {
      
      public static const MSG_NUM:int = 50;
      
      private static var m_instance:FriendRenderControl;
      
      private var m_tfList:Array = [];
      
      private var m_renderItems:Dictionary;
      
      private var m_isUpdata:Boolean;
      
      private var m_delay:int;
      
      private var m_y:int;
      
      public function FriendRenderControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例出错");
         }
         this.init();
      }
      
      public static function getInstance() : FriendRenderControl
      {
         if(m_instance == null)
         {
            m_instance = new FriendRenderControl();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         this.m_renderItems = new Dictionary(true);
      }
      
      public function setDelay(param1:int) : void
      {
         this.m_y = param1;
         this.m_isUpdata = true;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:IRenderItem = null;
         for each(_loc2_ in this.m_renderItems)
         {
            _loc2_.refresh(param1);
         }
         if(this.m_isUpdata)
         {
            this.m_isUpdata = false;
            this.updataStopRender();
         }
      }
      
      private function updataStopRender() : void
      {
         var _loc1_:Array = null;
         var _loc2_:FriendMsgItem = null;
         this.m_renderItems = new Dictionary(true);
         for each(_loc1_ in this.m_tfList)
         {
            for each(_loc2_ in _loc1_)
            {
               if(_loc2_.isRenderFace)
               {
                  this.m_renderItems[_loc2_] = _loc2_;
               }
            }
         }
      }
      
      private function isChatRect(param1:FriendMsgItem) : Boolean
      {
         if(param1.y + param1.height + this.m_y > 0)
         {
            if(param1.y + this.m_y < 160)
            {
               return true;
            }
         }
         return false;
      }
      
      public function friendMsgItem(param1:String, param2:int) : FriendMsgItem
      {
         if(m_tfList[param1] == null)
         {
            m_tfList[param1] = [];
         }
         if(m_tfList[param1][param2] == null)
         {
            m_tfList[param1][param2] = new FriendMsgItem();
         }
         return this.m_tfList[param1][param2];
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
         this.m_renderItems = new Dictionary(true);
         RenderControl.getInstance().removeItem(this);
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
      
      public function closetfList(param1:String) : void
      {
         var _loc2_:FriendMsgItem = null;
         var _loc3_:int = 0;
         if(m_tfList[param1] != null)
         {
            _loc3_ = 0;
            while(_loc3_ < 50)
            {
               _loc2_ = m_tfList[param1][_loc3_];
               if(_loc2_)
               {
                  _loc2_.destroy();
               }
               _loc3_++;
            }
            m_tfList.splice();
         }
         updataStopRender();
      }
   }
}

