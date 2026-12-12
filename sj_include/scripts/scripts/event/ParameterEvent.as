package event
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class ParameterEvent extends MouseEvent
   {
      
      private var parameter:*;
      
      private var overrideParam:*;
      
      public function ParameterEvent(param1:String, param2:* = null, param3:Boolean = false, param4:Boolean = false)
      {
         this.parameter = param2;
         super(param1,param2,param4);
      }
      
      public function get Parameter() : *
      {
         return this.parameter;
      }
      
      public function get OverrideParam() : *
      {
         return this.overrideParam;
      }
      
      public function set OverrideParam(param1:*) : void
      {
         this.overrideParam = param1;
      }
      
      override public function clone() : Event
      {
         return new ParameterEvent(type,this.parameter,bubbles,cancelable);
      }
   }
}

