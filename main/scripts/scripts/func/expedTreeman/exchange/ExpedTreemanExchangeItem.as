package func.expedTreeman.exchange
{
   import flash.display.MovieClip;
   import func.expedTreeman.ExpedTreemanControl;
   import ui.commonComponent.CommonExchangeItem;
   import ui.prompt.PromptControl;
   
   public class ExpedTreemanExchangeItem extends CommonExchangeItem
   {
      
      public function ExpedTreemanExchangeItem(param1:MovieClip)
      {
         super(param1);
      }
      
      override public function abs_checkExchanged() : Boolean
      {
         if(exchangeItemData)
         {
            return ExpedTreemanControl.getInatance().checkExchanged(exchangeItemData);
         }
         return false;
      }
      
      override public function abs_checkResEnable() : Boolean
      {
         return ExpedTreemanControl.getInatance().checkCanExchange(exchangeItemData.resNum);
      }
      
      override public function abs_exchange() : void
      {
         ExpedTreemanControl.getInatance().requestExchange(exchangeItemData);
      }
      
      override public function abs_lackOfRes() : void
      {
         PromptControl.getInstance().autoDestroyText("你的元灵数目不足");
      }
   }
}

