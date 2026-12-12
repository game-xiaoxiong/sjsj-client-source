package ui.messageWindow.chat
{
   import cfg.Global;
   import data.DataChatMsg;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import ui.chat.input.TreasureTextInput;
   import wx.component.VScrollBar;
   import wx.events.ScrollEvent;
   
   public class PanelInputTreasureBowlMsg extends TreasureTextInput
   {
      
      private var m_scrollBar:VScrollBar;
      
      public function PanelInputTreasureBowlMsg(param1:int, param2:int, param3:uint = 10040064, param4:uint = 10040064)
      {
         var _loc5_:* = null;
         super(param1,param2);
         m_inputColor = param3;
         m_tipColor = param4;
         m_text.x = 2;
         m_text.y = 3;
         m_maxBit = 100;
         this.m_scrollBar = new VScrollBar();
         this.m_scrollBar.setActualSize(11,param2);
         this.m_scrollBar.move(m_text.x + m_text.width,m_text.y + 1);
         this.m_scrollBar.minimum = param2;
         this.m_scrollBar.maximum = m_text.maxScrollV;
         this.m_scrollBar.visible = false;
         this.m_scrollBar.addEventListener("scroll",this.onScrollHandler);
         addChild(this.m_scrollBar);
         m_text.multiline = true;
         m_text.wordWrap = true;
         m_text.addEventListener("change",this.onChangeHand);
      }
      
      public function setFocus() : void
      {
         Global.g_Stage.focus = m_text;
      }
      
      private function onChangeHand(param1:Event) : void
      {
         var _loc4_:String = null;
         var _loc2_:String = null;
         var _loc3_:Rectangle = this.m_text.getCharBoundaries(this.m_text.text.length - 1);
         if(_loc3_ && _loc3_.x + _loc3_.width > this.m_text.width)
         {
            _loc4_ = this.m_text.text.charAt(this.m_text.text.length - 1);
            _loc2_ = this.m_text.text.substr(0,this.m_text.text.length - 2) + "\n" + _loc4_;
            this.m_text.text = _loc2_;
         }
         this.m_scrollBar.maximum = m_text.maxScrollV + m_text.height;
         this.m_scrollBar.value = this.m_scrollBar.maximum;
         if(m_text.getLineIndexOfChar(m_text.length - 1) > 2)
         {
            this.m_scrollBar.visible = true;
         }
         onCheckMsgLength();
      }
      
      private function onScrollHandler(param1:ScrollEvent) : void
      {
         if(m_text.text == "")
         {
            return;
         }
         var _loc2_:Number = VScrollBar(param1.target).value - VScrollBar(param1.target).height;
         m_text.scrollV = _loc2_;
      }
      
      public function setTextSelection() : void
      {
         m_text.appendText("\n");
         m_text.setSelection(m_text.length,m_text.length + 1);
         m_text.scrollV = m_text.maxScrollV;
      }
      
      public function sendChatMsg() : DataChatMsg
      {
         var _loc1_:DataChatMsg = new DataChatMsg();
         _loc1_.msgStr = m_text.text;
         return _loc1_;
      }
      
      override protected function clearData() : void
      {
         super.clearData();
         this.m_scrollBar.visible = false;
         this.m_scrollBar.minimum = 55;
         this.m_scrollBar.maximum = m_text.maxScrollV;
         Global.g_Stage.focus = m_text;
      }
   }
}

