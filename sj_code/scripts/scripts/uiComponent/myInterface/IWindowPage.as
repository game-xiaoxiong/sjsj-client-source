package uiComponent.myInterface
{
   public interface IWindowPage
   {
      
      function get index() : int;
      
      function refresh(param1:int) : void;
      
      function set visible(param1:Boolean) : void;
      
      function addInit() : void;
      
      function removeInit() : void;
      
      function playAllMovieClips() : void;
      
      function stopAllMovieClips() : void;
      
      function switchToPage() : void;
   }
}

