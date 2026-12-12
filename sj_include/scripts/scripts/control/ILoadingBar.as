package control
{
   public interface ILoadingBar
   {
      
      function set target(param1:Object) : void;
      
      function onComplete(param1:Object) : void;
      
      function onProgress(param1:Number, param2:Object) : void;
   }
}

