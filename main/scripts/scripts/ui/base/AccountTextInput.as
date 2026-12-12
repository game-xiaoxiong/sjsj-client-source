package ui.base
{
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.system.IME;
   
   public class AccountTextInput extends RegistInput
   {
      
      public static var CHECK_ACCOUNT:String = "CHECK_ACCOUNT";
      
      public function AccountTextInput()
      {
         super();
         tf.addEventListener("change",this.changePos);
      }
      
      override protected function onFocusOut(param1:FocusEvent) : void
      {
         IME.enabled = false;
         dispatchEvent(new Event(CHECK_ACCOUNT));
      }
      
      private function changePos(param1:Event) : void
      {
         dispatchEvent(new Event(CHECK_ACCOUNT));
      }
   }
}

