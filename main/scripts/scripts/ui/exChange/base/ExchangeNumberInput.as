package ui.exChange.base
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.text.F_limitLengthInput;
   
   public class ExchangeNumberInput extends F_displayPlugin
   {
      
      private var m_input:F_limitLengthInput;
      
      private var m_btnAdd:F_button;
      
      private var m_btnMinus:F_button;
      
      private var m_maxValue:int;
      
      private var m_curValue:int;
      
      public function ExchangeNumberInput(param1:DisplayObject)
      {
         super(param1);
         initUI();
      }
      
      private function initUI() : void
      {
         m_input = new F_limitLengthInput(m_displayObject["fla_textItemNum"]);
         m_input.limitLength = 4;
         m_input.restrict = "0-9";
         m_input.addEventListener("change",onKeyDown);
         m_input.textField.addEventListener("focusOut",onFocusOut);
         m_input.textField.addEventListener("focusIn",onFocusIn);
         m_btnMinus = new F_button(m_displayObject["fla_btnMinus"]);
         m_btnAdd = new F_button(m_displayObject["fla_btnAdd"]);
         m_btnMinus.addEventListener("click",onMinus);
         m_btnAdd.addEventListener("click",onAdd);
      }
      
      private function onFocusOut(param1:Event) : void
      {
         this.curValue = int(m_input.text);
      }
      
      private function onFocusIn(param1:Event) : void
      {
         m_input.text = "";
      }
      
      private function onKeyDown(param1:Event) : void
      {
         m_curValue = int(m_input.text);
         this.dispatchEvent(new Event("change"));
      }
      
      private function onMinus(param1:MouseEvent) : void
      {
         if(m_curValue > 0)
         {
            this.curValue = m_curValue - 1;
         }
      }
      
      private function onAdd(param1:MouseEvent) : void
      {
         if(m_curValue < m_maxValue)
         {
            this.curValue = m_curValue + 1;
         }
      }
      
      public function set curValue(param1:int) : void
      {
         if(param1 > m_maxValue)
         {
            param1 = m_maxValue;
         }
         if(m_curValue != param1)
         {
            m_curValue = param1;
            m_input.text = m_curValue + "/" + m_maxValue;
            this.dispatchEvent(new Event("change"));
         }
      }
      
      public function setValueWithoutEvent(param1:int) : void
      {
         m_curValue = param1;
         m_input.text = m_curValue.toString();
      }
      
      public function get curValue() : int
      {
         return m_curValue;
      }
      
      public function set maxValue(param1:int) : void
      {
         m_maxValue = param1;
         this.setValueWithoutEvent(param1);
         this.dispatchEvent(new Event("change"));
      }
   }
}

