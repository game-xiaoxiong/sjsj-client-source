package ui.shop
{
   import control.prompt.message.AbsPromptMessage;
   import data.propData.PropBaseData;
   import net.protocol.goods.Send;
   import ui.backpack.BackpackControl;
   import ui.base.UIFactory;
   
   public class PromtMsgShopSell extends AbsPromptMessage
   {
      
      private var m_index:int;
      
      private var m_shop_id:int;
      
      private var m_data:PropBaseData;
      
      public function PromtMsgShopSell(param1:int, param2:int, param3:PropBaseData)
      {
         super();
         this.m_shop_id = param1;
         this.m_index = param2;
         this.m_data = param3;
      }
      
      override public function get type() : int
      {
         return 4;
      }
      
      override public function get title() : String
      {
         return "卖出物品";
      }
      
      override public function get content() : String
      {
         var _loc1_:String = UIFactory.nameQuality("[" + this.m_data.name + "]",this.m_data.quality);
         var _loc2_:String = "";
         if(this.m_data.curHeapNum > 1)
         {
            _loc2_ = "x" + this.m_data.curHeapNum;
         }
         return "确认卖出物品 " + _loc1_ + _loc2_ + "?";
      }
      
      override public function onOk(param1:Object = null) : void
      {
         Send.sendSell(this.m_shop_id,this.m_index,this.m_data.curHeapNum);
      }
      
      override public function onCancel() : void
      {
         BackpackControl.getInstance().setIconMoveable(this.m_index,true);
      }
      
      override public function onClose() : void
      {
         BackpackControl.getInstance().setIconMoveable(this.m_index,true);
      }
   }
}

