package ui.backpack
{
   import cfg.staticCFG;
   import common.php_interface.PayJs;
   import control.HintTextControl;
   import control.MoneyControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.AbsIconData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.mall.MallSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.backpack.Msg.PromptMsgBuyEnergy;
   import ui.shop.ShopControl;
   import uiComponent.text.F_label;
   
   public class EnergyBuyRenderer extends EnergyItemRenderer
   {
      
      protected var m_itemName:F_label;
      
      protected var m_price:F_label;
      
      protected var m_mallData:MallData;
      
      protected var m_index:int;
      
      public function EnergyBuyRenderer(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function initUI() : void
      {
         super.initUI();
         m_itemName = new F_label(m_grid["fla_textItemName"]);
         m_price = new F_label(m_grid["fla_textPrice"]);
      }
      
      override public function updateCurHeapNum(param1:int) : void
      {
         this.m_index = param1;
         m_mallData = MallDataControl.getInstance().getMallDataByIndex(param1);
         if(!m_propData)
         {
            m_propData = m_mallData.prop;
         }
         m_iconExp.play();
         addOrUpdateIcon(m_propData);
         m_itemName.text = m_propData.name;
         m_price.text = "价格：" + m_mallData.price + "元宝";
         m_useBtn.enabled = true;
      }
      
      override public function addOrUpdateIcon(param1:AbsIconData, param2:int = 1, param3:Boolean = true) : void
      {
         super.addOrUpdateIcon(param1,param2,param3);
         m_text.text = "能量：" + m_text.text;
      }
      
      override public function onUseBtnClick(param1:MouseEvent) : void
      {
         var _loc3_:PromptMsgCanCallBack = null;
         if(staticCFG.count_EnergyBuy <= 0)
         {
            _loc3_ = new PromptMsgCanCallBack();
            _loc3_.content = "您今天的购买次数已满，请明天再来";
            _loc3_.title = "提示";
            _loc3_.yesLabel = "我知道了";
            PromptWindowControl.getInstance().prompt(_loc3_);
            return;
         }
         if(m_mallData.price > MoneyControl.getInstance().gold)
         {
            HintTextControl.getInstance().showMsgById(903,PayJs.ShowPayView);
            return;
         }
         var _loc2_:MallData = MallDataControl.getInstance().getMallDataByIndex(m_index);
         ShopControl.getInstance().openBuyWindow(_loc2_.prop,0,0,_loc2_,true,staticCFG.count_EnergyBuy);
      }
      
      private function onBuyItem() : void
      {
         MallSend.buyItem(0,m_mallData.index,1);
      }
   }
}

