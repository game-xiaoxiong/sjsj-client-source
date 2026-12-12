package soulCatch
{
   import cfg.Global;
   import control.MoneyControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import define.GameText;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import module.StaticModule;
   import net.LearnSkillSend;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class WindowNoWine extends F_window
   {
      
      private var m_price:F_label;
      
      private var m_wine:F_label;
      
      private var m_okButton:F_button;
      
      private var m_cancelButton:F_button;
      
      private var m_closeButton:F_button;
      
      private var m_number:int;
      
      private var m_type:int;
      
      private var m_wineId:int;
      
      private var m_target:PropBaseData;
      
      public function WindowNoWine()
      {
         super();
      }
      
      public function updateData(param1:int, param2:int, param3:int) : void
      {
         this.m_number = param1;
         this.m_type = param2;
         this.m_wineId = param3;
         this.m_wine.text = GameData.g_propList.getProp(this.m_wineId).name;
         if(this.m_type == 2)
         {
            this.m_price.text = param1.toString() + "铜币";
         }
         else
         {
            this.m_price.text = param1.toString() + "元宝";
         }
         this.openInit();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_No_Wine") as MovieClip;
         this.m_okButton = new F_button(m_mainView["fla_btnOK"]);
         this.m_closeButton = new F_button(m_mainView["fla_btnClose"]);
         this.m_cancelButton = new F_button(m_mainView["fla_btnCancel"]);
         this.m_wine = new F_label(m_mainView["fla_textWine"]);
         this.m_price = new F_label(m_mainView["fla_textMoney"]);
         super.createChildren();
      }
      
      override protected function measure() : void
      {
         measuredHeight = 215;
         measuredWidth = 276;
      }
      
      private function openInit() : void
      {
         this.m_okButton.addEventListener(MouseEvent.CLICK,this.onOkBtnClick);
         this.m_cancelButton.addEventListener(MouseEvent.CLICK,this.onCancelBtnClick);
         this.m_closeButton.addEventListener(MouseEvent.CLICK,this.onCancelBtnClick);
      }
      
      private function onOkBtnClick(param1:MouseEvent) : void
      {
         if(this.m_type != 2 && MoneyControl.getInstance().gold < this.m_number)
         {
            StaticModule.hintTextControl.namespace1::showMsgById(GameText.TID_MALL_INSUFFICIENT_MONEY);
            return;
         }
         LearnSkillSend.sendBuyWine(this.m_wineId,1);
         CatchControl.getInstance().closeWindowNoWine();
         CatchControl.getInstance().removeEvents();
      }
      
      private function onCancelBtnClick(param1:MouseEvent) : void
      {
         this.windowClose();
      }
      
      override public function windowClose() : void
      {
         CatchControl.getInstance().closeWindowNoWine();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.m_okButton.removeEventListener(MouseEvent.CLICK,this.onOkBtnClick);
         this.m_cancelButton.removeEventListener(MouseEvent.CLICK,this.onCancelBtnClick);
         this.m_closeButton.removeEventListener(MouseEvent.CLICK,this.onCancelBtnClick);
      }
   }
}

namespace namespace1 = "ui.prompt:IHintTextControl";
