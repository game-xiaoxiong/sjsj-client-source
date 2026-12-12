package newFunc.signalCharge
{
   import common.php_interface.PayJs;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import uiComponent.tip.F_itemTip;
   
   public class SignalChargePanel extends CommonWindow
   {
      
      private static var COUNT:int = 6;
      
      private var m_btnCharge:SimpleButton;
      
      private var m_btnTip:F_itemTip;
      
      private var exchArr:Vector.<SignalChargeItem>;
      
      public var _alert:Boolean = false;
      
      private var _prompt:PromptMsgCanCallBack;
      
      public function SignalChargePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         exchArr = new Vector.<SignalChargeItem>();
         _loc1_ = 0;
         while(_loc1_ < COUNT)
         {
            exchArr.push(new SignalChargeItem(m_mainView["fla_exchangeItem" + _loc1_] as MovieClip,_loc1_ + 1));
            _loc1_++;
         }
         m_btnCharge = m_mainView["fla_btnCharge"];
         m_btnCharge.addEventListener("click",onClick);
         m_btnTip = new F_itemTip(m_mainView["fla_btnTip"]);
         m_btnTip.tipWidth = 460;
         m_btnTip.tipContent = "<font color=\'#00FF00\'>说明：\n  1）每次只能领取单次充值元宝金额能达到的最高一档奖励\n  2）若最高一档奖励兑换次数已达上限，则只能领取能达到的第二高档奖励，若第二高档奖励兑换次数已达上限，以此类推逐级向下</font>\n\n单次充值<font color=\'#FFFF00\'>100-479</font>元宝，可以领取一次【单笔充值100】的奖励\n单次充值<font color=\'#FFFF00\'>480-979</font>元宝，可以领取一次【单笔充值480】的奖励\n单次充值<font color=\'#FFFF00\'>980-1979</font>元宝，可以领取一次【单笔充值980】的奖励\n单次充值<font color=\'#FFFF00\'>1980-4979</font>元宝，可以领取一次【单笔充值1980】的奖励\n单次充值<font color=\'#FFFF00\'>4980-9979</font>元宝，可以领取一次【单笔充值4980】的奖励\n单次充值<font color=\'#FFFF00\'>9980</font>及以上的元宝，可以领取一次【单笔充值9980】的奖励";
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SignalCharge";
         mainViewClass = "SignalChargePanel";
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
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(!_alert)
         {
            _loc2_ = "本次充值只能获取充值元宝金额能达到的最高一档奖励";
            _prompt = new PromptMsgCanCallBack(_loc2_,"注意",2,confirmClickCancel);
            _prompt.checkLabel = "本次登录不再提示";
            _prompt.yesLabel = "我知道了";
            _prompt.checkBoxCallBack = onCheckBoxCallBack;
            PromptWindowControl.getInstance().prompt(_prompt);
         }
         else
         {
            PayJs.ShowPayView();
         }
      }
      
      private function KnowMore() : void
      {
         signalChargeControl.getInstance().openTips();
      }
      
      private function confirmClickCancel() : void
      {
         PayJs.ShowPayView();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < COUNT)
         {
            exchArr[_loc1_].update();
            _loc1_++;
         }
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         _alert = param1;
      }
   }
}

