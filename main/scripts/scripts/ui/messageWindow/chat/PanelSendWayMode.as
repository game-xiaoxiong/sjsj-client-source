package ui.messageWindow.chat
{
   import cfg.GlobalResource;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import ui.base.XyCheckBox;
   import wx.component.RadioButtonGroup;
   
   public class PanelSendWayMode extends Sprite
   {
      
      public static const SEND_BYENTER:int = 1;
      
      public static const SEND_BYCTRLANDENTER:int = 2;
      
      private var m_sendByEnter:XyCheckBox;
      
      private var m_sendWithCtrl:XyCheckBox;
      
      private var m_group:RadioButtonGroup;
      
      private var _value:int = PanelMessage.sendMode;
      
      public function PanelSendWayMode()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         var _loc1_:DisplayObject = GlobalResource.getDisplayObject(GlobalResource.CHAT_BG_LEFT);
         if(_loc1_)
         {
            _loc1_.width = 130;
            _loc1_.height = 75;
            addChild(_loc1_);
         }
         this.m_sendByEnter = new XyCheckBox();
         this.m_sendByEnter.label = "按Enter发送";
         this.m_sendByEnter.selected = true;
         this.m_sendByEnter.setActualSize(110,22);
         this.m_sendByEnter.move(10,10);
         this.m_sendByEnter.addEventListener("mouseDown",this.onMouseDownHandler);
         addChild(this.m_sendByEnter);
         this.m_sendWithCtrl = new XyCheckBox();
         this.m_sendWithCtrl.label = "按Ctrl+Enter发送";
         this.m_sendWithCtrl.setActualSize(110,22);
         this.m_sendWithCtrl.move(this.m_sendByEnter.x,this.m_sendByEnter.y + this.m_sendByEnter.height + 5);
         this.m_sendWithCtrl.addEventListener("mouseDown",this.onMouseDownHandler);
         addChild(this.m_sendWithCtrl);
      }
      
      private function onMouseDownHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         if(param1.target == this.m_sendByEnter)
         {
            this._value = 1;
            this.m_sendByEnter.selected = true;
            this.m_sendWithCtrl.selected = false;
         }
         else
         {
            this._value = 2;
            this.m_sendWithCtrl.selected = true;
            this.m_sendByEnter.selected = false;
         }
         if(parent)
         {
            parent.removeChild(this);
         }
      }
      
      public function get value() : int
      {
         return this._value;
      }
   }
}

