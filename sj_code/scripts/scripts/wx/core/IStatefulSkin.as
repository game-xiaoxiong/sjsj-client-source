package wx.core
{
   import wx.component.StatelessType;
   
   public interface IStatefulSkin extends ISkin
   {
      
      function updateDisplayList(param1:int, param2:int, param3:StatelessType) : void;
   }
}

