package func.soulStarSplendor
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.secretShop.SecretShopControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class SoulStarSplendorLottery
   {
      
      private static const LOTTERY_ONE:int = 1;
      
      private static const LOTTERY_TEN:int = 5;
      
      private static const LOTTERY_ITEM:int = 521000;
      
      private var m_content:MovieClip;
      
      private var m_rewards:SoulStarSplendorLotteryRewards;
      
      private var m_btnStart:F_button;
      
      private var m_txtLottery:F_label;
      
      private var m_txtLotteryProtect:F_label;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_numLottery:int;
      
      private var m_btnTen:F_button;
      
      private var m_prop:PropBaseData;
      
      private var m_own:int;
      
      public function SoulStarSplendorLottery(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_rewards = new SoulStarSplendorLotteryRewards(m_content["fla_mcRewards"] as MovieClip);
         m_btnStart = new F_button(m_content["fla_btnStart"] as SimpleButton);
         m_btnStart.addEventListener("click",onStart);
         m_btnTen = new F_button(m_content["fla_btnTen"] as SimpleButton);
         m_btnTen.addEventListener("click",onFiveStart);
         m_txtLottery = new F_label(m_content["fla_txtLotteryCount"] as TextField);
         m_txtLotteryProtect = new F_label(m_content["fla_txtLotteryProtect"] as TextField);
         m_btnHelp = m_content["fla_btnHelp"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 320;
         m_tip.tipContent = "1.每次抽奖需要消耗无量灵子*2\n2.武魂专有的星辉碎片可用于点亮该武魂(优及以上)铸魂中的魂轨\n3.双击右侧背包中武魂专有的星辉碎片，可将其兑换成通用的星辉碎片\n4.通用的星辉碎片可用于点亮所有已经开放铸魂的武魂(优及以上)中的魂轨\n5.每期奖池内开放的武魂星辉碎片不同";
         m_prop = GameData.g_propList.getProp(521000);
      }
      
      private function onFiveStart(param1:MouseEvent) : void
      {
         if(SoulStarSplendorControl.getInstance().starLotteryCount < 5)
         {
            PromptControl.getInstance().autoDestroyText("无量灵子不足");
            return;
         }
         SoulStarSplendorSend.requestSoulStarSplendorLottery(5);
      }
      
      private function onStart(param1:MouseEvent) : void
      {
         if(SoulStarSplendorControl.getInstance().starLotteryCount <= 1)
         {
            PromptControl.getInstance().autoDestroyText("无量灵子不足");
            return;
         }
         startRotate();
      }
      
      private function showPrompt(param1:int) : void
      {
         var _loc3_:String = m_prop.name + "不足";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",4);
         m_prop.curHeapNum = param1;
         _loc2_.pustProp(m_prop);
         _loc2_.yesLabel = "快速购买";
         _loc2_.noLabel = "神秘商人";
         _loc2_.yesCallBack = openQuickyMall;
         _loc2_.noCallBack = openSecretShop;
         _loc2_.closeCallBack = onPromptClose;
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function onPromptClose() : void
      {
      }
      
      private function openQuickyMall() : void
      {
         var _loc1_:MallData = null;
         _loc1_ = MallDataControl.getInstance().getMallDataById(521000);
         var _loc2_:PropBaseData = _loc1_.prop;
         ShopControl.getInstance().openBuyWindow(_loc2_,2,0,_loc1_,true);
      }
      
      private function openSecretShop() : void
      {
         SecretShopControl.getInstance().openMainPanel();
      }
      
      private function startRotate() : void
      {
         SoulStarSplendorControl.getInstance()._isShow = false;
         m_rewards.moveStart();
         m_rewards.addEventListener("complete",onMovieComplete);
         setBtnStatus(false);
         SoulStarSplendorControl.getInstance().delayUpdate = true;
         SoulStarSplendorSend.requestSoulStarSplendorLottery(1);
      }
      
      public function setBtnStatus(param1:Boolean) : void
      {
         m_btnStart.enabled = param1;
         m_btnTen.enabled = param1;
      }
      
      private function onMovieComplete(param1:Event) : void
      {
         setBtnStatus(true);
      }
      
      private function stopRotate() : void
      {
         var _loc1_:int = -1;
         if(SoulStarSplendorControl.getInstance().lotteryList.length > 0)
         {
            _loc1_ = int(SoulStarSplendorControl.getInstance().lotteryList[0]);
         }
         m_rewards.moveStop(_loc1_);
      }
      
      public function Update() : void
      {
         if(SoulStarSplendorControl.getInstance()._isShow)
         {
            updateLotteryInfo();
         }
      }
      
      public function updateLotteryResult() : void
      {
         m_rewards.resetCount();
         if(SoulStarSplendorControl.getInstance().lotteryList.length == 5)
         {
            m_rewards.showFiveReward();
         }
         else
         {
            stopRotate();
         }
      }
      
      public function updateLotteryInfo() : void
      {
         m_txtLottery.text = SoulStarSplendorControl.getInstance().starLotteryCount;
         var _loc2_:int = SoulStarSplendorControl.getInstance().starLotteryProtect;
         var _loc1_:int = SoulStarSplendorControl.getInstance().soulStarSplendorNormalItemProtect;
         m_txtLotteryProtect.text = "※ " + (_loc1_ - _loc2_) + " 次后必出星辉碎片·通用";
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

