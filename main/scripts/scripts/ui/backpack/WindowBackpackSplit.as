package ui.backpack
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.goods.Send;
   import uiComponent.button.F_button;
   import uiComponent.text.F_limitNumberInput;
   import uiComponent.window.F_window;
   
   public final class WindowBackpackSplit extends F_window
   {
      
      private const WIDHT:int = 273;
      
      private const HEIGHT:int = 200;
      
      private var m_input:F_limitNumberInput;
      
      private var m_addOneButton:F_button;
      
      private var m_minusOneButton:F_button;
      
      private var m_okButton:F_button;
      
      private var m_cancelButton:F_button;
      
      private var m_target:PropBaseData;
      
      public function WindowBackpackSplit()
      {
         super();
         hasMask = true;
      }
      
      public function popInit() : void
      {
         this.setFocus(true);
         this.m_addOneButton.addEventListener("click",this.onNumberButtonClick);
         this.m_minusOneButton.addEventListener("click",this.onNumberButtonClick);
         this.m_okButton.addEventListener("click",this.onButtonClickHandler);
         this.m_cancelButton.addEventListener("click",this.onButtonClickHandler);
      }
      
      public function removeInit() : void
      {
         this.setFocus(false);
         this.m_addOneButton.removeEventListener("click",this.onNumberButtonClick);
         this.m_minusOneButton.removeEventListener("click",this.onNumberButtonClick);
         this.m_okButton.removeEventListener("click",this.onButtonClickHandler);
         this.m_cancelButton.removeEventListener("click",this.onButtonClickHandler);
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Backpack_Split") as MovieClip;
         m_input = new F_limitNumberInput(m_mainView["fla_textInput"]);
         m_addOneButton = new F_button(m_mainView["fla_btnAdd"]);
         m_minusOneButton = new F_button(m_mainView["fla_btnMinus"]);
         m_okButton = new F_button(m_mainView["fla_btnOK"]);
         m_cancelButton = new F_button(m_mainView["fla_btnCancel"]);
         super.createChildren();
      }
      
      override protected function measure() : void
      {
         measuredWidth = 273;
         measuredHeight = 200;
      }
      
      private function onNumberButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.m_input.text);
         switch(param1.target)
         {
            case this.m_addOneButton:
               _loc2_ += 1;
               break;
            case this.m_minusOneButton:
               _loc2_--;
         }
         if(_loc2_ <= 0)
         {
            _loc2_ = 1;
         }
         this.m_input.setTextWithDispatch(String(_loc2_));
      }
      
      private function onButtonClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:* = null;
         var _loc3_:int = 0;
         if(param1.target == this.m_okButton)
         {
            if(int(this.m_input.text) > 0 && DataBackpackControl.getInstance().validateCanSplitAfter(this.m_target.index,int(this.m_input.text)))
            {
               Send.splitProp(1,this.m_target.index,int(this.m_input.text));
            }
         }
         BackpackControl.getInstance().closeWindowSplit(false);
      }
      
      public function updateSplitProp(param1:int, param2:int) : void
      {
         this.m_target = DataBackpackControl.getInstance().getProp(param1);
         this.m_input.text = "1";
         this.m_input.limitMaxNum = m_target.curHeapNum - 1;
         m_target.move = false;
         BackpackControl.getInstance().getBackpack().updateBackpack();
      }
      
      override public function setFocus(param1:Boolean) : void
      {
         super.setFocus(param1);
         this.m_input.sem_textocus(param1);
         this.m_input.setSelection(this.m_input.text.length,this.m_input.text.length);
      }
      
      override public function windowClose() : void
      {
         this.m_cancelButton.dispatchEvent(new MouseEvent("click"));
      }
      
      public function resetMoveable() : void
      {
      }
      
      override public function destroy() : void
      {
         super.destroy();
         m_target.move = true;
         m_target = null;
         BackpackControl.getInstance().getBackpack().updateBackpack();
      }
   }
}

