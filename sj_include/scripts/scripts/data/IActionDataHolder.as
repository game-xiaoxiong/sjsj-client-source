package data
{
   public interface IActionDataHolder
   {
      
      function getAllPlayerActionData(param1:String, param2:int, param3:int, param4:int) : Array;
      
      function getAllMonsterActionData(param1:String, param2:int, param3:int) : Array;
      
      function getPlayerActionData(param1:String, param2:int, param3:int, param4:int) : ActionData;
      
      function getMonsterActionData(param1:String, param2:int, param3:int) : ActionData;
      
      function getActionData(param1:String, param2:int, param3:int) : ActionData;
      
      function translateXMLtoActionData(param1:Object, param2:int, param3:int) : ActionData;
      
      function getSceneItemActionData(param1:int) : ActionData;
      
      function getSceneDropItemActionData(param1:int) : ActionData;
   }
}

