package ui.shop
{
   import cfg.Global;
   import control.MoneyControl;
   import control.mall.MallData;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import module.StaticModule;
   import net.protocol.mall.MallSend;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class WindowBuyUse extends F_window
   {
      
      private var m_price:F_label;
      
      private var m_wine:F_label;
      
      private var m_okButton:F_button;
      
      private var m_cancelButton:F_button;
      
      private var m_closeButton:F_button;
      
      private var m_number:int;
      
      private var m_type:int;
      
      private var m_wineId:int;
      
      private var m_mall:MallData;
      
      private var m_target:PropBaseData;
      
      private var m_callback:Function;
      
      public function WindowBuyUse()
      {
         super();
      }
      
      public function updateData(param1:int, param2:MallData, param3:Function) : void
      {
         m_number = param1;
         m_mall = param2;
         m_callback = param3;
         m_type = param2.sellState;
         m_wineId = param2.prop.itemId;
         m_wine.text = GameData.g_propList.getProp(m_wineId).name + "x" + m_number;
         if(m_type == 2)
         {
            m_price.text = param2.price * m_number + "铜币";
         }
         else if(m_type == 3)
         {
            m_price.text = param2.price * m_number + "元宝";
         }
         else if(m_type == 4)
         {
            m_price.text = param2.price * m_number + "点卷";
         }
         else if(m_type == 9)
         {
            m_price.text = param2.price * m_number + "猫币";
         }
         else if(m_type == 10)
         {
            m_price.text = param2.price * m_number + "银两";
         }
         openInit();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("NewInterface_BuyAndUse_mc") as MovieClip;
         m_okButton = new F_button(m_mainView["fla_btnOK"]);
         m_closeButton = new F_button(m_mainView["fla_btnClose"]);
         m_cancelButton = new F_button(m_mainView["fla_btnCancel"]);
         m_wine = new F_label(m_mainView["fla_textTip"]);
         m_price = new F_label(m_mainView["fla_textMoney"]);
         super.createChildren();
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
         m_closeButton.addEventListener("click",onCancelBtnClick);
      }
      
      private function onOkBtnClick(param1:MouseEvent) : void
      {
         windowClose();
         if(m_type == 2 && MoneyControl.getInstance().gold < m_number)
         {
            StaticModule.hintTextControl.showMsgById(903);
            return;
         }
         ShopControl.getInstance().afterBuyCallback = m_callback;
         MallSend.buyItem(0,m_mall.index,m_number);
      }
      
      private function onCancelBtnClick(param1:MouseEvent) : void
      {
         windowClose();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         m_okButton.removeEventListener("click",onOkBtnClick);
         m_cancelButton.removeEventListener("click",onCancelBtnClick);
         m_closeButton.removeEventListener("click",onCancelBtnClick);
      }
   }
}

