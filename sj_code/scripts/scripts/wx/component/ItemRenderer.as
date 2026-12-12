package wx.component
{
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   import wx.core.IDataRenderer;
   import wx.core.IFactory;
   import wx.core.UIComponent;
   
   public class ItemRenderer extends UIComponent implements IDataRenderer, IFactory
   {
      
      public function ItemRenderer()
      {
         super();
         mouseChildren = false;
      }
      
      public function newInstance() : *
      {
         var _loc1_:String = getQualifiedClassName(this);
         var _loc2_:Class = getDefinitionByName(_loc1_) as Class;
         return new _loc2_();
      }
      
      public function get data() : Object
      {
         return null;
      }
      
      public function set data(param1:Object) : void
      {
      }
   }
}

