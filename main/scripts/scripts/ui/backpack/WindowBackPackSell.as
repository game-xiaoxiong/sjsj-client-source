package ui.backpack
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.goods.Send;
   import ui.properties.TypeSetting;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_GridPack;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class WindowBackPackSell extends F_window
   {
      
      private var m_propName:F_label;
      
      private var m_propNumber:F_label;
      
      private var m_totalPrice:F_label;
      
      private var m_iconSlot:F_GridPack;
      
      private var m_okButton:F_button;
      
      private var m_cancelButton:F_button;
      
      private var m_target:PropBaseData;
      
      public function WindowBackPackSell()
      {
         super();
         hasMask = true;
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Backpack_Sell") as MovieClip;
         m_okButton = new F_button(m_mainView["fla_btnOK"]);
         m_cancelButton = new F_button(m_mainView["fla_btnCancel"]);
         m_iconSlot = new F_GridPack(1,m_mainView["fla_mcItemSlot"]);
         m_iconSlot.lock = false;
         m_propName = new F_label(m_mainView["fla_texItemName"]);
         m_propNumber = new F_label(m_mainView["fla_textCurHeapNum"]);
         m_totalPrice = new F_label(m_mainView["fla_textMoney"]);
         super.createChildren();
      }
      
      public function updateSellProp(param1:int) : void
      {
         m_target = DataBackpackControl.getInstance().getProp(param1);
         if(!m_target)
         {
            return;
         }
         m_iconSlot.addOrUpdateIcon(m_target);
         m_propName.htmlText = TypeSetting.nameQuality(m_target.name,m_target.quality);
         m_propNumber.text = m_target.curHeapNum.toString();
         m_totalPrice.text = getPrice();
         m_target.move = false;
         BackpackControl.getInstance().getBackpack().updateBackpack();
         openInit();
      }
      
      override protected function measure() : void
      {
         measuredHeight = 215;
         measuredWidth = 276;
      }
      
      private function openInit() : void
      {
         m_okButton.addEventListener("click",onOkBtnClick);
         m_cancelButton.addEventListener("click",onCancelBtnClick);
      }
      
      private function onOkBtnClick(param1:MouseEvent) : void
      {
         Send.sendSell(0,m_target.index,m_target.curHeapNum);
         windowClose();
      }
      
      private function onCancelBtnClick(param1:MouseEvent) : void
      {
         windowClose();
      }
      
      override public function windowClose() : void
      {
         BackpackControl.getInstance().closeWindowSell();
      }
      
      private function getPrice() : String
      {
         return (m_target.buyBack * m_target.curHeapNum).toString() + "铜币";
      }
      
      override public function destroy() : void
      {
         super.destroy();
         m_target.move = true;
         m_target = null;
         BackpackControl.getInstance().getBackpack().updateBackpack();
         m_okButton.removeEventListener("click",onOkBtnClick);
         m_cancelButton.removeEventListener("click",onCancelBtnClick);
         BackpackControl.getInstance().updateTidyButtonEnabled();
      }
   }
}

