package newFunc.chargeReward
{
   import common.php_interface.PayJs;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   
   public class RewardPanel extends CommonWindow
   {
      
      private static const ITEM_COUNT:int = 6;
      
      private var m_mainView:MovieClip;
      
      private var m_txtCharge:TextField;
      
      private var m_btnCharge:SimpleButton;
      
      private var m_rewardItemVec:Vector.<RewardItemPanel>;
      
      public function RewardPanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_txtCharge = m_mainView["fla_txtCostMoney"];
         m_btnCharge = m_mainView["fla_btnGoCharge"];
         m_btnCharge.addEventListener("click",onClick);
         m_rewardItemVec = new Vector.<RewardItemPanel>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_rewardItemVec.push(new RewardItemPanel(m_mainView["fla_mcItem" + (_loc1_ + 1)] as MovieClip,this,_loc1_ + 1));
            _loc1_++;
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         this.m_mainView.visible = param1;
      }
      
      private function onClick(param1:MouseEvent) : void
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
         m_txtCharge.text = ChargeRewardControl.getInstance().m_chargeGold;
         _loc1_ = 0;
         while(_loc1_ < m_rewardItemVec.length)
         {
            m_rewardItemVec[_loc1_].update();
            _loc1_++;
         }
      }
   }
}

