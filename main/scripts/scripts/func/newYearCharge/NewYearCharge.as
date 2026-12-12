package func.newYearCharge
{
   import common.php_interface.PayJs;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.tip.F_itemTip;
   import utils.CommonUtils;
   import utils.DateManage;
   
   public class NewYearCharge extends CommonWindow
   {
      
      private var m_ItemVec:Vector.<ChargeItem>;
      
      private var m_btnCharge:SimpleButton;
      
      private var m_txtLeftTime:TextField;
      
      private var m_txtTotalCharge:TextField;
      
      private var m_tip:F_itemTip;
      
      public function NewYearCharge()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_ItemVec = new Vector.<ChargeItem>();
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            m_ItemVec.push(new ChargeItem(m_mainView["fla_mcCharge" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_btnCharge = m_mainView["fla_btnCharge"];
         m_btnCharge.addEventListener("click",onCharge);
         m_txtLeftTime = m_mainView["fla_txtLeftTime"];
         m_txtLeftTime.text = "";
         m_tip = new F_itemTip(m_mainView["fla_btnTips"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>活动说明：</font>\n<font color=\'#00FF00\'>1.</font>需累计充值达998及以上元宝才可解锁活动奖励。\n<font color=\'#00FF00\'>2.</font>充值解锁活动奖励后开始计时登录天数。\n<font color=\'#00FF00\'>3.</font>若充值解锁活动奖励时剩余时间不足10日，则活动倒计时延长至10日。";
         m_txtTotalCharge = m_mainView["fla_txtTotalCharge"];
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < 7)
         {
            m_ItemVec[_loc3_].update();
            _loc3_++;
         }
         var _loc4_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc1_:int = NewYearChargeControl.getInstance().m_endTime - _loc4_;
         var _loc2_:int = _loc1_ < 86400 ? 3 : 2;
         m_txtLeftTime.text = "剩余时间:" + CommonUtils.getChangeTimeFormat(_loc1_,2,_loc2_);
         m_txtTotalCharge.text = "已充值:      " + NewYearChargeControl.getInstance().m_totalCharge;
      }
      
      private function onCharge(param1:MouseEvent) : void
      {
         PayJs.ShowPayView();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "NewYearCharge";
         mainViewClass = "SJ_NewYearCharge_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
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

