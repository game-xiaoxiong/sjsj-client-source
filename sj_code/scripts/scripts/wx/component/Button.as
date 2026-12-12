package wx.component
{
   import flash.display.DisplayObject;
   import flash.filters.GlowFilter;
   
   public class Button extends GraphicButton
   {
      
      protected var m_label:Label;
      
      protected var m_labelText:String;
      
      private var m_labelChanged:Boolean = false;
      
      public var textColor:uint;
      
      public var textRollOverColor:uint;
      
      public var textSelectedColor:uint;
      
      public function Button()
      {
         super();
         mouseChildren = false;
         buttonMode = true;
         this.textColor = 16776960;
         this.textSelectedColor = 16776960;
         this.textRollOverColor = 16776960;
      }
      
      public function get labelText() : String
      {
         return this.m_labelText;
      }
      
      public function set labelText(param1:String) : void
      {
         this.m_labelText = param1;
         this.m_labelChanged = true;
         invalidateProperties();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.m_label = new Label();
         this.m_label.filters = [new GlowFilter(8140812,1,2,2,5)];
         addChild(this.m_label);
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(Boolean(m_skinInstance))
         {
            measuredWidth = Math.max(this.m_label.textWidth + 6 + m_skinInstance.edgeMetrics.left + m_skinInstance.edgeMetrics.right,DisplayObject(m_skinInstance).width);
            measuredHeight = Math.max(this.m_label.textHeight + 6 + m_skinInstance.edgeMetrics.top + m_skinInstance.edgeMetrics.bottom,DisplayObject(m_skinInstance).height);
         }
      }
      
      override protected function commitProperties() : void
      {
         super.commitProperties();
         if(this.m_labelChanged)
         {
            this.m_labelChanged = false;
            this.m_label.text = this.labelText;
            this.m_label.fontColor = this.textColor;
            invalidateSize();
            invalidateDisplayList();
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         super.updateDisplayList(param1,param2);
         this.m_label.setActualSize(this.m_label.textWidth + 4,this.m_label.textHeight + 4);
         if(Boolean(m_skinInstance))
         {
            _loc3_ = (param1 - this.m_label.textWidth - 4) / 2;
            _loc4_ = (param2 - this.m_label.textHeight - 4) / 2;
            this.m_label.move(_loc3_,_loc4_);
         }
         switch(m_stateType)
         {
            case StatelessType.UP:
               this.m_label.fontColor = this.textColor;
               break;
            case StatelessType.OVER:
               this.m_label.fontColor = this.textRollOverColor;
               break;
            case StatelessType.DOWN:
               this.m_label.fontColor = this.textSelectedColor;
               break;
            case StatelessType.DISABLED:
               this.m_label.fontColor = 8947848;
               break;
            case StatelessType.SELECTED_DOWN:
               this.m_label.fontColor = this.textSelectedColor;
               break;
            case StatelessType.SELECTED_OVER:
               this.m_label.fontColor = this.textSelectedColor;
               break;
            case StatelessType.SELECTED_UP:
               this.m_label.fontColor = this.textSelectedColor;
               break;
            case StatelessType.SELECTED_DISABLED:
               this.m_label.fontColor = 8947848;
               break;
            default:
               this.m_label.fontColor = this.textColor;
         }
      }
      
      public function get fontSize() : int
      {
         return this.m_label.fontSize;
      }
      
      public function set fontSize(param1:int) : void
      {
         this.m_label.fontSize = param1;
      }
   }
}

