package uiComponent.myInterface
{
   import flash.display.DisplayObjectContainer;
   import wx.core.UIComponent;
   
   public class AbsChildFunction implements IChildFunction
   {
      
      public function AbsChildFunction()
      {
         super();
      }
      
      public function get resourceArr() : Array
      {
         return null;
      }
      
      public function update(param1:Object) : void
      {
      }
      
      public function createChildren(param1:DisplayObjectContainer) : void
      {
      }
      
      public function pushMovingObject(param1:UIComponent) : void
      {
      }
   }
}

