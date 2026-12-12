package ui.log
{
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import ui.base.XyTextButton;
   import ui.base.XyTitleWindow;
   import wx.component.TextArea;
   import wx.component.VScrollBar;
   
   public class LogPanel extends XyTitleWindow
   {
      
      private var vsb:VScrollBar;
      
      private var m_tf:TextArea;
      
      private var m_clearButton:XyTextButton;
      
      public function LogPanel()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.m_clearButton = new XyTextButton();
         this.m_clearButton.labelText = "清空";
         this.vsb = new VScrollBar();
         this.vsb.viewport = this.contentBox;
         this.addElement(this.m_clearButton);
         this.m_tf = new TextArea();
         this.m_tf.fontColor = 16711680;
         this.addElement(this.m_tf);
         this.m_clearButton.addEventListener("click",this.clearHandler);
         this.vsb.addEventListener("scroll",this.onScrollHandler);
         this.addElement(this.vsb);
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         this.m_tf.setActualSize(270,330);
         this.m_tf.move(10,10);
         this.m_clearButton.setActualSize(45,23);
         this.m_clearButton.move(220,335);
         this.vsb.setActualSize(this.vsb.width,this.contentBox.height);
         if(this.contentBox.contentHeight <= this.contentBox.height)
         {
            this.contentBox.setActualSize(layoutRec.width,layoutRec.height);
            this.vsb.visible = false;
         }
         else
         {
            this.contentBox.setActualSize(layoutRec.width - this.vsb.width,layoutRec.height);
            this.vsb.visible = true;
         }
      }
      
      override protected function measure() : void
      {
         super.measure();
      }
      
      public function traceStr(param1:String) : void
      {
         this.m_tf.htmlText = param1;
         invalidateDisplayList();
      }
      
      private function onScrollHandler(param1:MouseEvent) : void
      {
         this.reSetScroll();
      }
      
      private function reSetScroll() : void
      {
         var _loc1_:Rectangle = null;
         if(this.vsb.visible)
         {
            _loc1_ = this.contentBox.scrollRect;
            _loc1_.y = this.vsb.value - this.vsb.height;
            this.contentBox.scrollRect = _loc1_;
         }
      }
      
      private function clearHandler(param1:MouseEvent) : void
      {
         this.m_tf.htmlText = "";
         LogManager.arrClear();
      }
   }
}

