package func.nation.invest
{
   import common.php_interface.PayJs;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.nation.Send;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class NationInvestMonthly
   {
      
      private var m_content:MovieClip;
      
      private var m_tip:NationInvestChargeTip;
      
      private var m_btnGet:SimpleButton;
      
      private var m_btnBack:SimpleButton;
      
      private var m_btnCharge:SimpleButton;
      
      private var m_txtGoldToGet:F_label;
      
      private var m_mcProgressBar:MovieClip;
      
      private var m_textGetTime:F_label;
      
      public function NationInvestMonthly(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_tip = new NationInvestChargeTip(m_content["fla_mcTip"] as MovieClip);
         m_btnGet = m_content["fla_btnGet"] as SimpleButton;
         m_btnGet.addEventListener("click",onGet);
         m_btnBack = m_content["fla_btnBack"] as SimpleButton;
         m_btnBack.addEventListener("click",onBack);
         m_btnCharge = m_content["fla_btnCharge"] as SimpleButton;
         m_btnCharge.addEventListener("click",onCharge);
         m_txtGoldToGet = new F_label(m_content["fla_txtNum"] as TextField);
         m_textGetTime = new F_label(m_content["fla_textGetTime"] as TextField);
         m_mcProgressBar = m_content["fla_mcProgressBar"] as MovieClip;
         m_mcProgressBar.gotoAndStop(1);
      }
      
      private function onCharge(param1:MouseEvent) : void
      {
         PayJs.ShowPayView();
      }
      
      private function onBack(param1:MouseEvent) : void
      {
         NationInvestControl.getInstance().switchTab(1);
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         var _loc3_:NationInvestDataControl = NationInvestDataControl.getInstance();
         if(_loc3_.total_output == 0)
         {
            PromptControl.getInstance().autoDestroyText("T_T没有元宝可以领");
            return;
         }
         var _loc2_:Date = DateManage.getInstance().getCheckedTime();
         if(_loc2_.dayUTC != 0 && _loc2_.dayUTC != 6)
         {
            PromptControl.getInstance().autoDestroyText("亲，奖励只有周六、周日可以领取，记得来哦～");
            return;
         }
         Send.requestChargeInvestGet();
      }
      
      public function refresh() : void
      {
         var _loc3_:NationInvestDataControl = NationInvestDataControl.getInstance();
         m_tip.num = _loc3_.total_charge;
         var _loc2_:int = _loc3_.total_charge * 100 / 2000;
         if(_loc2_ > 100)
         {
            _loc2_ = 100;
         }
         this.m_mcProgressBar.gotoAndStop(_loc2_);
         m_txtGoldToGet.text = _loc3_.total_output.toString();
         var _loc1_:Date = DateManage.getInstance().getCheckedTime();
         if(_loc3_.total_output != 0 && (_loc1_.dayUTC == 0 || _loc1_.dayUTC == 6))
         {
            this.m_textGetTime.text = "0";
         }
         else if(_loc1_.dayUTC != 6)
         {
            this.m_textGetTime.text = (6 - _loc1_.dayUTC).toString();
         }
         else
         {
            this.m_textGetTime.text = "7";
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

