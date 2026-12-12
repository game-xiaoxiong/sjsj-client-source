package func.signGift.discount
{
   import control.mall.MallData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.signGift.SignGiftControl;
   import func.signGift.SignGiftSend;
   import ui.commonComponent.CommonWindow;
   import ui.properties.TypeSetting;
   
   public class CelebrationAlertPanel extends CommonWindow
   {
      
      private var m_txtDesc:TextField;
      
      private var m_txtDesc1:TextField;
      
      private var m_btnSure:SimpleButton;
      
      private var m_btnSure1:SimpleButton;
      
      private var m_btnCancle:SimpleButton;
      
      private var m_mcTitle:MovieClip;
      
      private var id:int;
      
      private var m_mallData:MallData;
      
      private var m_data:Object;
      
      private var m_state:int;
      
      public function CelebrationAlertPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtDesc = m_mainView["fla_txtDesc"];
         m_txtDesc.htmlText = "";
         m_txtDesc1 = m_mainView["fla_txtDesc1"];
         m_txtDesc1.htmlText = "";
         m_btnSure = m_mainView["fla_btnSure"];
         m_btnSure.addEventListener("click",onSure);
         m_btnSure1 = m_mainView["fla_btnSure1"];
         m_btnSure1.addEventListener("click",onSure1);
         m_btnSure1.visible = false;
         m_btnCancle = m_mainView["fla_btnCancle"];
         m_btnCancle.addEventListener("click",onCancle);
         m_mcTitle = m_mainView["fla_mcTitle"];
         m_mcTitle.gotoAndStop(1);
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         SignGiftSend.requestSignShopBuy(int(m_data["MallId"]));
      }
      
      private function onSure1(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      private function onCancle(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      public function setData(param1:MallData, param2:int) : void
      {
         m_mallData = param1;
         id = param2;
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_state = SignGiftControl.getInstance().m_alertState;
         var _loc1_:Array = SignGiftControl.getInstance().g_signGiftArr;
         m_data = _loc1_[id - 1];
         var _loc3_:String = m_data["Rang"];
         var _loc2_:Array = _loc3_.split(",");
         if(m_state == 0)
         {
            m_mcTitle.gotoAndStop(1);
            m_txtDesc.htmlText = "是否以<font color=\'#FFFF00\'>" + _loc2_[0] + "~" + _loc2_[1] + "</font>折随机折扣购买" + TypeSetting.nameQuality1("[" + m_mallData.prop.name + "]",m_mallData.prop.quality) + "?";
            m_txtDesc1.htmlText = "(折后需支付<font color=\'#FFFF00\'>" + Math.ceil(m_mallData.price * int(_loc2_[0]) / 10) + "~" + Math.ceil(m_mallData.price * int(_loc2_[1]) / 10) + "</font>元宝)";
         }
         else
         {
            m_mcTitle.gotoAndStop(2);
            m_txtDesc.htmlText = "本次购买" + TypeSetting.nameQuality1("[" + m_mallData.prop.name + "]",m_mallData.prop.quality) + "获得了<font color=\'#FFFF00\'>" + SignGiftControl.getInstance().m_discount / 10 + "</font>折折扣";
            m_txtDesc1.htmlText = "花费<font color=\'#FFFF00\'>" + SignGiftControl.getInstance().m_cost + "</font>元宝，节省了<font color=\'#FFFF00\'>" + SignGiftControl.getInstance().m_save + "</font>元宝";
         }
         m_btnSure.visible = m_state == 0;
         m_btnSure1.visible = m_state == 1;
         m_btnCancle.visible = m_state == 0;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SignGiftPanel";
         mainViewClass = "SJ_CelebrationShop_Discount";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
      }
      
      override public function hide() : void
      {
         SignGiftControl.getInstance().m_alertState = 0;
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
   }
}

