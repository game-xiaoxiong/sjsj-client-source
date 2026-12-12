package ui.prompt
{
   import data.HintTextData;
   import data.propData.PropBaseData;
   
   public interface IHintTextControl
   {
      
      function showMsgById(param1:int, param2:Function = null) : void;
      
      function showMsgByIdArg(param1:int, param2:Array, param3:Function = null) : void;
      
      function showMsgByIdArgWithProp(param1:int, param2:Array, param3:PropBaseData = null, param4:Function = null) : void;
      
      function converMsgByArr(param1:String, param2:Array) : String;
      
      function getHintTextById(param1:int) : HintTextData;
   }
}

