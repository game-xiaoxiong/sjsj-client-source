package ui.prompt
{
   public interface IPromptControl
   {
      
      function debugText(param1:Object, param2:int = 0) : void;
      
      function resetAutoTextInitX() : void;
      
      function autoDestroyText(param1:String) : void;
      
      function autoDestroyTextAtMousePosition(param1:String) : void;
      
      function autoDestroyTextAtPosition(param1:String, param2:int, param3:int) : void;
      
      function showGamePrompt(param1:ErrorData, param2:String = "") : void;
      
      function getErrorData(param1:int, param2:int, param3:String) : ErrorData;
      
      function showScenePormpt(param1:int = 1, param2:Array = null) : void;
      
      function promptCenterScreenAndChat(param1:String) : void;
   }
}

