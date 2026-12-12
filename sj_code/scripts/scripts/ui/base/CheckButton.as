package ui.base
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import wx.component.GraphicButton;
   import wx.component.Label;
   
   public class CheckButton extends GraphicButton
   {
      
      private var _label:String;
      
      private var labelChanged:Boolean = false;
      
      private var _value:Object;
      
      private var lb:Label;
      
      private var textRollOverColor:uint;
      
      private var textSelectedColor:uint;
      
      public var tabSelected:Boolean = false;
      
      public function CheckButton()
      {
         super();
         this.lb.fontColor = 16777215;
         this.textRollOverColor = 16777215;
         this.textSelectedColor = 196684;
      }
      
      public function get label() : String
      {
         return this._label;
      }
      
      public function set label(param1:String) : void
      {
         this._label = param1;
         this.labelChanged = true;
         invalidateProperties();
      }
      
      public function get value() : Object
      {
         return this._value;
      }
      
      public function set value(param1:Object) : void
      {
         this._value = param1;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.lb = new Label();
         addChild(this.lb);
         addEventListener(MouseEvent.CLICK,this.graphicBtn_clickHandler);
      }
      
      override protected function commitProperties() : void
      {
         super.commitProperties();
         if(this.labelChanged)
         {
            this.labelChanged = false;
            this.lb.text = this.label;
            invalidateSize();
         }
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(Boolean(m_skinInstance))
         {
            measuredWidth = Math.max(this.lb.textWidth + 4 + m_skinInstance.edgeMetrics.left + m_skinInstance.edgeMetrics.right,DisplayObject(m_skinInstance).width);
            measuredHeight = Math.max(this.lb.textHeight + 4 + m_skinInstance.edgeMetrics.top + m_skinInstance.edgeMetrics.bottom,DisplayObject(m_skinInstance).height);
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         super.updateDisplayList(param1,param2);
         this.lb.setActualSize(this.lb.textWidth + 4,this.lb.textHeight + 4);
         if(selected)
         {
            this.lb.fontColor = this.textSelectedColor;
         }
         else
         {
            this.lb.fontColor = this.textRollOverColor;
         }
         if(Boolean(m_skinInstance))
         {
            _loc3_ = (param1 - this.lb.textWidth - 4) / 2;
            _loc4_ = (param2 - this.lb.textHeight - 4) / 2;
            this.lb.move(_loc3_,_loc4_);
         }
      }
      
      public function get textColor() : uint
      {
         return this.lb.fontColor;
      }
      
      public function set textColor(param1:uint) : void
      {
         this.lb.fontColor = param1;
      }
      
      public function get fontSize() : int
      {
         return this.lb.fontSize;
      }
      
      public function set fontSize(param1:int) : void
      {
         this.lb.fontSize = param1;
      }
      
      private function graphicBtn_clickHandler(param1:MouseEvent) : void
      {
         this.tabSelected = true;
         if(selected)
         {
            this.lb.fontColor = this.textSelectedColor;
         }
         else
         {
            this.lb.fontColor = this.textRollOverColor;
         }
      }
   }
}

