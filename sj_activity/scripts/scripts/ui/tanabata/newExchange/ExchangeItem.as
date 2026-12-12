package ui.tanabata.newExchange
{
   import control.activity.IPackRewardConfigData;
   import data.ActivityData;
   import data.tanabata.TanabataExchangData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import module.ModuleManager;
   import net.tanabata.TanabataSend;
   import ui.tanabata.newExchange.exchange.QixiMagpieItem;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class ExchangeItem
   {
      
      private var m_mcView:MovieClip;
      
      private var m_data:TanabataExchangData;
      
      private var m_itemCount:int;
      
      private var m_itemArr:Array;
      
      private var m_btnExchange:F_button;
      
      private var m_reward:F_absGrid;
      
      private var m_type:int = 0;
      
      private var m_mcGot:MovieClip;
      
      public function ExchangeItem(param1:MovieClip)
      {
         super();
         this.m_mcView = param1;
         this.initItem();
      }
      
      private function initItem() : void
      {
         var _loc1_:MovieClip = null;
         this.m_itemArr = [];
         while(true)
         {
            _loc1_ = this.m_mcView["fla_mcItem" + this.m_itemCount];
            if(!_loc1_)
            {
               break;
            }
            this.m_itemArr.push(new QixiMagpieItem(_loc1_,this.m_type));
            ++this.m_itemCount;
         }
         this.m_btnExchange = new F_button(this.m_mcView["fla_btnExchange"] as SimpleButton);
         this.m_reward = new F_absGrid(this.m_type,this.m_mcView["fla_mcIcon"] as MovieClip);
         this.m_mcGot = this.m_mcView["fla_mcGot"] as MovieClip;
         this.m_btnExchange.addEventListener(MouseEvent.CLICK,this.onExchange);
      }
      
      public function updateItemData(param1:TanabataExchangData) : void
      {
         var _loc5_:QixiMagpieItem = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         if(param1 == null)
         {
            this.m_mcView.visible = false;
            return;
         }
         this.m_mcView.visible = true;
         this.m_data = param1;
         var _loc2_:int = 0;
         while(_loc2_ < this.m_itemCount)
         {
            _loc5_ = this.m_itemArr[_loc2_];
            _loc6_ = this.m_data.fromItemList[_loc2_];
            _loc5_.magpie = _loc6_[0];
            _loc7_ = this.getCount(_loc6_[0]);
            _loc8_ = int(_loc6_[1]);
            _loc5_.setNeedAndOwn(_loc8_,_loc7_);
            _loc2_++;
         }
         this.m_btnExchange.enabled = this.m_data.enabled;
         if(ActivityData.g_tananbaSuit[this.m_data.ruleId - 1] == 1)
         {
            this.m_btnExchange.visible = false;
            this.m_mcGot.visible = true;
         }
         else
         {
            this.m_btnExchange.visible = true;
            this.m_mcGot.visible = false;
         }
         var _loc3_:IPackRewardConfigData = ModuleManager.getInstance().getModule(IPackRewardConfigData) as IPackRewardConfigData;
         var _loc4_:* = _loc3_.getItemForActivity(this.m_data.rewardId);
         if((Boolean(_loc4_)) && Boolean(_loc4_.rawList) && _loc4_.rawList.length > 0)
         {
            this.m_reward.addOrUpdateIcon(_loc4_.rawList[0]);
            this.m_reward.visible = true;
         }
         else
         {
            this.m_reward.visible = false;
         }
      }
      
      private function getCount(param1:int) : int
      {
         switch(param1)
         {
            case 30001:
               return ActivityData.g_birdBlue;
            case 30002:
               return ActivityData.g_birdBlack;
            case 30003:
               return ActivityData.g_birdRed;
            case 30004:
               return ActivityData.g_birdGreed;
            case 30005:
               return ActivityData.g_birdWhite;
            case 30006:
               return ActivityData.g_birdYellow;
            case 30007:
               return ActivityData.g_birdKing;
            default:
               return 0;
         }
      }
      
      private function onExchange(param1:MouseEvent) : void
      {
         TanabataSend.birdExchange(this.m_data.ruleId);
      }
   }
}

