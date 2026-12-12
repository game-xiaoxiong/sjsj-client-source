package control.tip
{
   import data.AbsIconData;
   
   public interface ITipControl
   {
      
      function showTip(param1:ITipable) : void;
      
      function hideTip() : void;
      
      function updateTip(param1:ITipable) : void;
      
      function showDoubleTip(param1:ITipable, param2:AbsIconData) : void;
   }
}

