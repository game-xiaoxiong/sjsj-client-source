package control
{
   import render.IRenderItem;
   
   public interface IRenderControl
   {
      
      function addItem(param1:IRenderItem) : void;
      
      function removeItem(param1:IRenderItem) : void;
      
      function clear() : void;
   }
}

