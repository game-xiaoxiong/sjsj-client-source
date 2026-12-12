package ui.roleFind.lists
{
   import flash.display.*;
   import flash.utils.*;
   import ui.base.*;
   import wx.component.*;
   import wx.core.*;
   
   public final class RoleFindItemrenderer extends UIComponent implements IFactory, IDataRenderer
   {
      
      private var m_labName:Label;
      
      private var m_labSex:Label;
      
      private var m_selected:Boolean;
      
      private var _data:Object;
      
      private var dataChanged:Boolean;
      
      public function RoleFindItemrenderer()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.m_labName = this.getLab();
         addChild(this.m_labName);
         this.m_labSex = this.getLab();
         addChild(this.m_labSex);
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         this.m_labName.setActualSize(70,20);
         this.m_labName.move(7,5);
         this.m_labSex.setActualSize(70,20);
         this.m_labSex.move(7,25);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:* = null;
         super.commitProperties();
         if(this.dataChanged == true)
         {
            this.dataChanged = false;
            if(this._data.id < 0)
            {
               return;
            }
            this.m_labName.text = this._data.name;
            if(this._data.sex == 1)
            {
               this.m_labSex.text = "性别：男";
            }
            else
            {
               this.m_labSex.text = "性别：女";
            }
         }
      }
      
      override protected function measure() : void
      {
         super.measure();
         measuredWidth = 245;
         measuredHeight = 50;
      }
      
      public function newInstance() : *
      {
         var _loc2_:String = getQualifiedClassName(this);
         var _loc1_:Class = getDefinitionByName(_loc2_) as Class;
         return new _loc1_();
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function set data(param1:Object) : void
      {
         if(this._data == param1)
         {
            return;
         }
         this._data = param1;
         this.dataChanged = true;
         invalidateProperties();
      }
      
      private function getLab() : Label
      {
         var _loc1_:Label = new Label();
         _loc1_.fontColor = 16776960;
         _loc1_.fontSize = 12;
         _loc1_.textAlign = "left";
         return _loc1_;
      }
   }
}

