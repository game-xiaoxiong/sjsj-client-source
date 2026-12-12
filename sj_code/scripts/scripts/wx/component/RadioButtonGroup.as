package wx.component
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   
   public class RadioButtonGroup extends EventDispatcher
   {
      
      private var buttons:Array;
      
      private var _selectedRadioButton:RadioButton;
      
      public function RadioButtonGroup()
      {
         super();
         this.buttons = [];
      }
      
      public function get selectedRadioButton() : RadioButton
      {
         return this._selectedRadioButton;
      }
      
      public function set selectedRadioButton(param1:RadioButton) : void
      {
         this._selectedRadioButton = param1;
         this.resetSelected();
      }
      
      public function get selectedValue() : Object
      {
         return Boolean(this._selectedRadioButton) ? this._selectedRadioButton.value : null;
      }
      
      public function set selectedValue(param1:Object) : void
      {
         var _loc2_:RadioButton = null;
         if(!param1)
         {
            return;
         }
         for each(_loc2_ in this.buttons)
         {
            if(_loc2_.value === param1)
            {
               _loc2_.selected = true;
               this._selectedRadioButton = _loc2_;
               return;
            }
         }
         this.selectedRadioButton = null;
      }
      
      public function get selectedLable() : String
      {
         return Boolean(this._selectedRadioButton) ? this._selectedRadioButton.label : "";
      }
      
      public function addRadioButton(param1:RadioButton) : void
      {
         this.buttons.push(param1);
         param1.addEventListener(MouseEvent.CLICK,this.graphicBtn_clickHandler);
      }
      
      private function graphicBtn_clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:RadioButton = RadioButton(param1.currentTarget);
         if(this._selectedRadioButton != _loc2_)
         {
            this._selectedRadioButton = _loc2_;
            this.resetSelected();
            dispatchEvent(new Event(Event.CHANGE));
         }
      }
      
      private function resetSelected() : void
      {
         var _loc1_:RadioButton = null;
         for each(_loc1_ in this.buttons)
         {
            _loc1_.selected = _loc1_ == this._selectedRadioButton ? true : false;
         }
      }
   }
}

