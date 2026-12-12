package ui.room
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.message.AbsPromptMessage;
   import data.Adventure.AdventureData;
   import net.protocol.mall.MallSend;
   
   public class PromptMsgBuyFoodAndWood extends AbsPromptMessage
   {
      
      private static const MALL_WOOD:int = 1001;
      
      private static const MALL_FOOD:int = 1004;
      
      private var m_wood:int;
      
      private var m_woodMallData:MallData;
      
      private var m_food:int;
      
      private var m_foodMallData:MallData;
      
      private var m_cost:int;
      
      private var m_adventure:AdventureData;
      
      private var m_callback:Function;
      
      public function PromptMsgBuyFoodAndWood(param1:AdventureData, param2:Function)
      {
         this.m_adventure = param1;
         m_callback = param2;
         super();
         this.m_title = "提示";
         this.m_yesLabel = "确定";
         this.m_noLabel = "取消";
         this.m_type = 2;
         m_woodMallData = MallDataControl.getInstance().getMallDataByIndex(1001);
         m_foodMallData = MallDataControl.getInstance().getMallDataByIndex(1004);
         var _loc3_:String = "";
         if(m_wood > 0 && (m_woodMallData.sellState == 1 || m_woodMallData.sellState == 2))
         {
            m_cost += m_woodMallData.price * m_wood;
            _loc3_ += " [" + m_woodMallData.prop.name + "]x" + m_wood;
         }
         if(m_food > 0 && (m_foodMallData.sellState == 1 || m_foodMallData.sellState == 2))
         {
            m_cost += m_foodMallData.price * m_food;
            _loc3_ += " [" + m_foodMallData.prop.name + "]x" + m_food;
         }
         this.m_msg = "进入副本需要的材料不足，还需要<font color = \'#ff0000\'>" + _loc3_ + "</font>," + "是否使用" + m_cost + "铜币立刻购买？";
         this.m_tips = "右下角可购买更多初级食材木材。";
      }
      
      override public function onYes(param1:Object = null) : void
      {
         if(this.m_wood > 0)
         {
            MallSend.buyItem(0,m_woodMallData.index,this.m_wood);
         }
         if(this.m_food > 0)
         {
            MallSend.buyItem(0,m_foodMallData.index,this.m_food);
         }
         if(m_callback != null)
         {
            m_callback();
         }
      }
      
      override public function onNo() : void
      {
      }
   }
}

