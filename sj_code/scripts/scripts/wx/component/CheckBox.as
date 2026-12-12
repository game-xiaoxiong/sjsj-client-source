package wx.component
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class CheckBox extends GraphicButton
   {
      
      private var _label:String;
      
      private var labelChanged:Boolean = false;
      
      private var _value:Object;
      
      private var lb:Label;
      
      private var textRollOverColor:uint;
      
      private var textSelectedColor:uint;
      
      public function CheckBox()
      {
         super();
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
         this.lb.selectable = false;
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
            measuredWidth = this.lb.textWidth + 4 + DisplayObject(m_skinInstance).width;
            measuredHeight = Math.max(this.lb.textHeight + 4,DisplayObject(m_skinInstance).height);
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         this.lb.setActualSize(this.lb.textWidth + 4,this.lb.textHeight + 4);
         if(Boolean(m_skinInstance))
         {
            this.lb.move(DisplayObject(m_skinInstance).width + 2,(DisplayObject(m_skinInstance).height - this.lb.height) / 2);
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
         selected = !selected;
      }
   }
}

