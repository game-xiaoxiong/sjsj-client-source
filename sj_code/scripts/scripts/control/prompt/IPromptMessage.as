package control.prompt
{
   import data.propData.PropBaseData;
   import flash.events.TextEvent;
   
   public interface IPromptMessage
   {
      
      function get isModal() : Boolean;
      
      function set isModal(param1:Boolean) : void;
      
      function get isSingle() : Boolean;
      
      function get layer() : int;
      
      function get title() : String;
      
      function get content() : String;
      
      function set content(param1:String) : void;
      
      function get tipContent() : String;
      
      function get type() : int;
      
      function get yesLabel() : String;
      
      function get noLabel() : String;
      
      function get okLabel() : String;
      
      function get checkLabel() : String;
      
      function get cancelLabel() : String;
      
      function get propList() : Array;
      
      function get width() : int;
      
      function pustProp(param1:PropBaseData, param2:Boolean = true) : void;
      
      function onYes(param1:Object = null) : void;
      
      function onNo() : void;
      
      function onOk(param1:Object = null) : void;
      
      function onCancel() : void;
      
      function onClose() : void;
      
      function onCheckBox(param1:Boolean) : void;
      
      function linkHandler(param1:TextEvent) : void;
      
      function isSwitchClose() : Boolean;
      
      function get x() : Number;
      
      function get y() : Number;
   }
}

