package wx.component
{
   import ui.skin.DropDownItemRendererSkin;
   import wx.core.IDataRenderer;
   import wx.core.IFactory;
   import wx.core.ILabel;
   import wx.utils.LabelUtil;
   
   public class DropDownItemRenderer extends GraphicButton implements IDataRenderer, IFactory, ILabel
   {
      
      private var lb:Label;
      
      private var itemWidth:int;
      
      private var itemHeight:int;
      
      private var _data:Object;
      
      private var dataChanged:Boolean = false;
      
      private var _labelField:String = "label";
      
      private var _labelFunction:Function;
      
      public function DropDownItemRenderer(param1:int, param2:int)
      {
         this.itemWidth = param1;
         this.itemHeight = param2;
         super();
         skin = DropDownItemRendererSkin;
      }
      
      public function newInstance() : *
      {
         return new DropDownItemRenderer(this.itemWidth,this.itemHeight);
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.lb = new Label();
         this.lb.fontColor = 16777215;
         addChild(this.lb);
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         this.lb.move(7,0);
         this.lb.setActualSize(param1 - 7,param2);
      }
      
      override protected function measure() : void
      {
         measuredWidth = this.itemWidth;
         measuredHeight = this.itemHeight;
      }
      
      override protected function commitProperties() : void
      {
         super.commitProperties();
         if(this.dataChanged)
         {
            this.lb.text = LabelUtil.itemToLabel(this._data,this);
            invalidateSize();
            invalidateDisplayList();
         }
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function set data(param1:Object) : void
      {
         if(param1 == this._data)
         {
            return;
         }
         this._data = param1;
         this.dataChanged = true;
         invalidateProperties();
      }
      
      public function get labelField() : String
      {
         return this._labelField;
      }
      
      public function set labelField(param1:String) : void
      {
         this._labelField = param1;
      }
      
      public function get labelFunction() : Function
      {
         return this._labelFunction;
      }
      
      public function set labelFunction(param1:Function) : void
      {
         this._labelFunction = param1;
      }
      
      public function get label() : String
      {
         return this.lb.text;
      }
   }
}

