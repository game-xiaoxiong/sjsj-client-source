package ui.base
{
   import cfg.*;
   import flash.display.*;
   import flash.text.*;
   import wx.component.*;
   import wx.core.*;
   import wx.layout.*;
   
   public class DataGridTitle extends UIComponent
   {
      
      private var group:Group;
      
      private var titleBg:DisplayObject;
      
      private var _labelWidths:Array;
      
      private var labelWidthChange:Boolean = false;
      
      private var _labelNames:Array;
      
      private var labelNamesChange:Boolean = false;
      
      private var createCompleted:Boolean = false;
      
      public function DataGridTitle()
      {
         super();
      }
      
      public function get labelWidths() : Array
      {
         return this._labelWidths;
      }
      
      public function set labelWidths(param1:Array) : void
      {
         this._labelWidths = param1;
         this.labelWidthChange = true;
         invalidateProperties();
      }
      
      public function get labelNames() : Array
      {
         return this._labelNames;
      }
      
      public function set labelNames(param1:Array) : void
      {
         this._labelNames = param1;
         this.labelNamesChange = true;
         invalidateProperties();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.titleBg = GlobalResource.getDisplayObject(GlobalResource.DATAGRID_TITLE);
         this.titleBg.x = 0;
         this.titleBg.y = 0;
         addChild(this.titleBg);
         this.group = new Group();
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         _loc1_.horizontalGap = 0;
         this.group.layout = _loc1_;
         addChild(this.group);
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         super.commitProperties();
         if(this.labelNamesChange && this.labelWidthChange)
         {
            this.labelNamesChange = false;
            this.labelWidthChange = false;
            this.group.removeAllElements();
            if(this._labelNames.length == this._labelWidths.length)
            {
               _loc2_ = 0;
               _loc1_ = int(this._labelWidths.length);
               _loc2_ = 0;
               while(_loc2_ < _loc1_)
               {
                  this.createLabel(this._labelNames[_loc2_],this._labelWidths[_loc2_],20,16777215);
                  _loc2_++;
               }
            }
            this.group.invalidateList();
            this.createCompleted = true;
            invalidateSize();
            invalidateDisplayList();
         }
      }
      
      override protected function measure() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!this.createCompleted)
         {
            return;
         }
         for each(_loc1_ in this._labelWidths)
         {
            _loc2_ += _loc1_;
         }
         measuredWidth = _loc2_;
         measuredHeight = 20;
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         if(!this.createCompleted)
         {
            return;
         }
         super.updateDisplayList(param1,param2);
         this.titleBg.width = param1;
         this.titleBg.height = param2;
         this.group.setActualSize(param1,param2);
         this.group.move(0,0);
      }
      
      private function createLabel(param1:String, param2:int, param3:int, param4:uint) : void
      {
         var _loc5_:Label = new Label();
         _loc5_.autoSize = false;
         _loc5_.setActualSize(param2,param3);
         _loc5_.fontColor = param4;
         _loc5_.textAlign = "center";
         _loc5_.text = param1;
         this.group.addElement(_loc5_);
      }
   }
}

