package wx.component.supportClasses
{
   import flash.display.DisplayObject;
   import flash.events.TextEvent;
   import flash.text.StyleSheet;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import wx.component.SkinnableComponent;
   import wx.core.EdgeMetrics;
   
   public class TextBase extends SkinnableComponent
   {
      
      private var _styleSheet:StyleSheet;
      
      private var styleSheetChange:Boolean = false;
      
      private var widthNum:int;
      
      private var heightNum:int;
      
      private var _autoSize:Boolean = true;
      
      private var _text:String;
      
      private var textChanged:Boolean = false;
      
      private var _htmlText:String;
      
      private var htmlTextChange:Boolean = false;
      
      private var _selectable:Boolean;
      
      private var _font:String;
      
      private var _fontSize:int;
      
      private var _fontColor:uint;
      
      private var _linkHandler:Function;
      
      protected var tf:TextField;
      
      public function TextBase()
      {
         super();
      }
      
      public function get styleSheet() : StyleSheet
      {
         return this._styleSheet;
      }
      
      public function set styleSheet(param1:StyleSheet) : void
      {
         this._styleSheet = param1;
         this.styleSheetChange = true;
         invalidateProperties();
      }
      
      public function get autoSize() : Boolean
      {
         return this._autoSize;
      }
      
      public function set autoSize(param1:Boolean) : void
      {
         this._autoSize = param1;
         invalidateSize();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.tf = new TextField();
         this.tf.selectable = false;
         addChild(this.tf);
         this.updateTextFormat();
      }
      
      override protected function commitProperties() : void
      {
         super.commitProperties();
         if(this.textChanged)
         {
            this.textChanged = false;
            this.tf.text = Boolean(this._text) ? this._text : "";
            this.updateTextFormat();
         }
         if(this.htmlTextChange)
         {
            this.htmlTextChange = false;
            this.tf.htmlText = Boolean(this._htmlText) ? this._htmlText : "";
         }
         if(this.styleSheetChange)
         {
            this.tf.styleSheet = this.styleSheet;
         }
         if(this.autoSize)
         {
            invalidateSize();
         }
         this.tf.selectable = this._selectable;
         invalidateDisplayList();
      }
      
      override protected function measure() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:int = this.tf.textWidth + 4;
         var _loc2_:int = this.tf.textHeight + 4;
         if(Boolean(m_skinInstance))
         {
            if(this.autoSize)
            {
               _loc3_ = DisplayObject(m_skinInstance).width;
               _loc4_ = DisplayObject(m_skinInstance).height;
               measuredMinWidth = Math.max(_loc1_,_loc3_);
               measuredMinHeight = Math.max(_loc2_,_loc4_);
               measuredWidth = measuredMinWidth + m_skinInstance.edgeMetrics.left + m_skinInstance.edgeMetrics.right;
               measuredHeight = measuredMinHeight + m_skinInstance.edgeMetrics.top + m_skinInstance.edgeMetrics.bottom;
            }
            else
            {
               measuredWidth = this.widthNum;
               measuredHeight = this.heightNum;
            }
         }
         else if(this.autoSize)
         {
            measuredWidth = Math.max(_loc1_,this.widthNum);
            measuredHeight = Math.max(_loc2_,this.heightNum);
         }
         else
         {
            measuredWidth = this.widthNum;
            measuredHeight = this.heightNum;
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc3_:EdgeMetrics = null;
         super.updateDisplayList(param1,param2);
         if(Boolean(m_skinInstance))
         {
            _loc3_ = m_skinInstance.edgeMetrics;
            this.tf.width = param1 - _loc3_.left - _loc3_.right;
            this.tf.height = param2 - _loc3_.top - _loc3_.bottom;
            this.tf.x = _loc3_.left;
            this.tf.y = _loc3_.top;
         }
         else
         {
            this.tf.width = param1;
            this.tf.height = param2;
            this.tf.x = 0;
            this.tf.y = 0;
         }
      }
      
      private function updateTextFormat() : void
      {
         var _loc1_:TextFormat = null;
         if(!Boolean(this._htmlText))
         {
            _loc1_ = this.tf.getTextFormat();
            if(Boolean(this._font))
            {
               _loc1_.font = this._font;
            }
            if(Boolean(this._fontSize))
            {
               _loc1_.size = this._fontSize;
            }
            if(Boolean(this._fontColor))
            {
               _loc1_.color = this._fontColor;
            }
            this.tf.setTextFormat(_loc1_);
            this.tf.defaultTextFormat = _loc1_;
         }
      }
      
      public function get textField() : TextField
      {
         return this.tf;
      }
      
      public function get text() : String
      {
         return this.tf.text;
      }
      
      public function set text(param1:String) : void
      {
         this._text = param1;
         this.textChanged = true;
         invalidateProperties();
      }
      
      public function get htmlText() : String
      {
         return this._htmlText;
      }
      
      public function set htmlText(param1:String) : void
      {
         this._htmlText = param1;
         this.htmlTextChange = true;
         invalidateProperties();
      }
      
      public function set indent(param1:Object) : void
      {
         var _loc2_:TextFormat = this.tf.defaultTextFormat;
         _loc2_.indent = param1;
         this.tf.setTextFormat(_loc2_);
         this.tf.defaultTextFormat = _loc2_;
      }
      
      public function get selectable() : Boolean
      {
         return this._selectable;
      }
      
      public function set selectable(param1:Boolean) : void
      {
         this._selectable = param1;
         invalidateProperties();
      }
      
      public function get font() : String
      {
         return this._font;
      }
      
      public function set font(param1:String) : void
      {
         this._font = param1;
         this.updateTextFormat();
      }
      
      public function get fontSize() : int
      {
         return this._fontSize;
      }
      
      public function set fontSize(param1:int) : void
      {
         this._fontSize = param1;
         this.updateTextFormat();
      }
      
      public function get fontColor() : uint
      {
         return this._fontColor;
      }
      
      public function set fontColor(param1:uint) : void
      {
         this._fontColor = param1;
         this.updateTextFormat();
      }
      
      override public function setActualSize(param1:Number, param2:Number) : void
      {
         this.widthNum = param1;
         this.heightNum = param2;
         super.setActualSize(param1,param2);
      }
      
      public function get linkHandler() : Function
      {
         return this._linkHandler;
      }
      
      public function set linkHandler(param1:Function) : void
      {
         this._linkHandler = param1;
         if(this._linkHandler == null)
         {
            this.tf.removeEventListener(TextEvent.LINK,this._linkHandler);
            mouseEnabled = false;
            mouseChildren = false;
         }
         else
         {
            this.tf.addEventListener(TextEvent.LINK,this._linkHandler);
            mouseEnabled = true;
            mouseChildren = true;
         }
      }
   }
}

