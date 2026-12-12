package func.lanternsFestival.ui
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import func.lantern.FestiveLanternControl;
   import func.lanternsFestival.LanternsCityExchangeControl;
   import func.mallActivity.tryFashion.MallTryFashionRoleView;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonExchangeItem;
   import ui.prompt.PromptControl;
   import utils.StringUtil;
   
   public class LanternsExchangeItem extends CommonExchangeItem
   {
      
      public function LanternsExchangeItem(param1:MovieClip, param2:MallTryFashionRoleView = null)
      {
         super(param1,param2);
      }
      
      override public function abs_checkExchanged() : Boolean
      {
         if(exchangeItemData)
         {
            return LanternsCityExchangeControl.getInstance().checkExchanged(exchangeItemData.id,exchangeItemData.exchMax);
         }
         return false;
      }
      
      override public function abs_checkPackEnable() : Boolean
      {
         return super.abs_checkPackEnable();
      }
      
      override public function abs_checkResEnable() : Boolean
      {
         return FestiveLanternControl.getInstance().getPropCountByType(30138) >= exchangeItemData.resNum;
      }
      
      override public function abs_exchange() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         if(exchangeItemData.isOnce)
         {
            if(exchangeItemData.prop.limitTime > 0)
            {
               _loc2_ = StringUtil.format("确定要兑换【{0}】吗？\n(有效期{1}天)",exchangeItemData.prop.name,exchangeItemData.prop.limitTime.toString());
               _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",4);
               _loc1_.yesLabel = "确认";
               _loc1_.noLabel = "取消";
               _loc1_.tipContent = "此次兑换将会消耗" + exchangeItemData.resNum.toString() + "个封印之灵";
               _loc1_.yesCallBack = exchangeNow;
               PromptWindowControl.getInstance().prompt(_loc1_);
            }
            else
            {
               exchangeNow();
            }
         }
         else
         {
            exchangeNow();
         }
      }
      
      private function exchangeNow() : void
      {
         LanternsCityExchangeControl.getInstance().requestExchange(exchangeItemData);
      }
      
      override public function abs_lackOfRes() : void
      {
         PromptControl.getInstance().autoDestroyText("你的封印之灵数目不足");
      }
   }
}

