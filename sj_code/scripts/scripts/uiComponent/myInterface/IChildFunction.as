package uiComponent.myInterface
{
   import flash.display.DisplayObjectContainer;
   import wx.core.UIComponent;
   
   public interface IChildFunction
   {
      
      function get resourceArr() : Array;
      
      function update(param1:Object) : void;
      
      function createChildren(param1:DisplayObjectContainer) : void;
      
      function pushMovingObject(param1:UIComponent) : void;
   }
}

