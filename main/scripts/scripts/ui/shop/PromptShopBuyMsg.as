package ui.shop
{
   import control.mall.MallData;
   import data.propData.PropBaseData;
   import net.protocol.goods.Send;
   import net.protocol.mall.MallSend;
   
   public final class PromptShopBuyMsg extends AbsPromptMsgWithMoney
   {
      
      private var m_prop:PropBaseData;
      
      private var m_count:int;
      
      private var m_shopId:int;
      
      private var m_npcId:int;
      
      private var m_moneyType:int;
      
      private var m_mallIndex:int;
      
      private var m_isMall:Boolean;
      
      public function PromptShopBuyMsg(param1:int, param2:int, param3:PropBaseData, param4:int, param5:int, param6:int, param7:Boolean, param8:MallData)
      {
         super();
         m_useSilver = param1;
         this.m_prop = param3;
         this.m_count = param2;
         this.m_shopId = param4;
         this.m_npcId = param5;
         this.m_moneyType = param6;
         this.m_isMall = param7;
         if(param8)
         {
            this.m_mallIndex = param8.index;
         }
      }
      
      override protected function sendWay() : void
      {
         if(m_isMall == false)
         {
            Send.sendBuy(this.m_shopId,this.m_prop.itemId,this.m_count,this.m_npcId,this.m_moneyType);
         }
         else
         {
            MallSend.buyItem(0,this.m_mallIndex,this.m_count);
         }
      }
   }
}

