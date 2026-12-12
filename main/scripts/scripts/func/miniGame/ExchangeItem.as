package func.miniGame
{
   import control.data.DataBackpackControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.orbment.OrbmentModule;
   import net.protocol.miniGame.Send;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class ExchangeItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_geZi:F_absGrid;
      
      private var m_wuPingMing:F_label;
      
      private var m_jiaGe:F_label;
      
      private var m_cost:int;
      
      private var m_exchangeBtn:F_button;
      
      private var m_exchangeBtnFlag:Boolean;
      
      private var m_exchangeTimes:int;
      
      private var m_exchangeLimit:int;
      
      private var m_shouwan:MovieClip;
      
      private var m_itemGeshu:int;
      
      public function ExchangeItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initName();
      }
      
      public function get exchangeBtn() : F_button
      {
         return m_exchangeBtn;
      }
      
      public function set exchangeBtn(param1:F_button) : void
      {
         m_exchangeBtn = param1;
      }
      
      public function get content() : MovieClip
      {
         return m_content;
      }
      
      public function set content(param1:MovieClip) : void
      {
         m_content = param1;
      }
      
      public function get geZi() : F_absGrid
      {
         return m_geZi;
      }
      
      public function set geZi(param1:F_absGrid) : void
      {
         m_geZi = param1;
      }
      
      private function initName() : void
      {
         m_geZi = new F_absGrid(0,m_content["fla_beibaogezi"]);
         m_wuPingMing = new F_label(m_content["fla_wupingmin"] as TextField);
         m_jiaGe = new F_label(m_content["fla_jiage"] as TextField);
         m_exchangeBtn = new F_button(m_content["fla_btnExchange"]);
         m_shouwan = m_content["fla_Yishouwan"] as MovieClip;
         m_exchangeBtn.addEventListener("click",onExchangeClicked);
         this.refresh();
      }
      
      private function onExchangeClicked(param1:MouseEvent) : void
      {
         var _loc2_:int = int(MiniGameModule.getInstance().itemIdArr[m_index]);
         if(MiniGameModule.getInstance().miniGameScore < m_cost)
         {
            PromptControl.getInstance().autoDestroyText("你的积分不够兑换这件物品哦，试试别的吧！");
            return;
         }
         if(_loc2_ % 1000 == 0 && _loc2_ < 8000)
         {
            if(OrbmentModule.getInstance().isItemFull(_loc2_,m_itemGeshu))
            {
               PromptControl.getInstance().autoDestroyText("你的星魂星魂已达上限，先去合成星魂石吧！");
            }
            else
            {
               Send.requestExchangeReward(_loc2_);
            }
         }
         else if(DataBackpackControl.getInstance().validateCanPutBySubTypeAndCount(_loc2_,m_itemGeshu))
         {
            Send.requestExchangeReward(_loc2_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("背包已满");
         }
      }
      
      public function removeEventOfBtn() : void
      {
         this.m_exchangeBtn.removeEventListener("click",onExchangeClicked);
      }
      
      public function refresh() : void
      {
         var _loc1_:OneExchangeItemInfo = new OneExchangeItemInfo(m_index);
         m_geZi.addOrUpdateIcon(_loc1_.m_prop);
         m_itemGeshu = _loc1_.m_itemNum;
         m_wuPingMing.text = _loc1_.m_rewardName + "x" + m_itemGeshu;
         m_cost = _loc1_.m_rewardCost;
         m_jiaGe.text = _loc1_.m_rewardCost + "";
         m_exchangeTimes = _loc1_.m_exchangeTimes;
         m_exchangeLimit = _loc1_.m_limit;
         if(m_exchangeTimes == m_exchangeLimit)
         {
            m_exchangeBtn.enabled = false;
            m_shouwan.visible = true;
         }
         else
         {
            m_exchangeBtn.enabled = true;
            m_shouwan.visible = false;
         }
         if(MiniGameModule.getInstance().miniGameScore < m_cost)
         {
            m_exchangeBtn.enabled = false;
         }
      }
   }
}

