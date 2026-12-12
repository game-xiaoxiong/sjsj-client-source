package ui.loading
{
   public interface IFightLoading
   {
      
      function pusRes(param1:String) : void;
      
      function pushBitmapRes(param1:String) : void;
      
      function pushBodyRes(param1:int) : void;
      
      function start(param1:Function, param2:Boolean = false) : void;
      
      function closeMe() : void;
   }
}

