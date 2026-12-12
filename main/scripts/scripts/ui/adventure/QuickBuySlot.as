package ui.adventure
{
   import cfg.Global;
   import control.HintTextControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.Adventure.AdventureData;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class QuickBuySlot extends F_displayPlugin
   {
      
      private var m_slot:MovieClip;
      
      private var m_data:AdventureData;
      
      private var m_mallData:MallData;
      
      private var m_prop:PropBaseData;
      
      private var m_grid:F_absGrid;
      
      private var m_count:F_label;
      
      private var m_buyBtn:F_button;
      
      private var m_bar:F_progressBar;
      
      private var m_tips:F_itemTip;
      
      private var m_itemId:int;
      
      private var m_nowValue:int;
      
      private var m_needValue:int;
      
      private var m_maxValue:int;
      
      public function QuickBuySlot(param1:MovieClip, param2:int)
      {
         super(param1);
         m_slot = param1;
         m_itemId = param2;
         m_mallData = MallDataControl.getInstance().getMallDataByIndex(param2 + 1994);
         m_prop = m_mallData.prop;
         initUI();
      }
      
      private function initUI() : void
      {
         m_count = new F_label(m_slot["fla_textNum"]);
         m_buyBtn = new F_button(m_slot["fla_btnBuy"]);
         m_bar = new F_progressBar(m_slot["fla_mcProgressBar"]);
         m_tips = new F_itemTip(m_slot["fla_mcProgressBar"]);
         m_count.text = "";
         m_buyBtn.addEventListener("click",onBuyBtnClick);
         m_data = new AdventureData();
         updateValue();
         Global.g_LocalEvents.addEventListener("adventure_expend_change",onExpendChange);
      }
      
      private function onBuyBtnClick(param1:MouseEvent) : void
      {
         if(m_maxValue <= m_nowValue)
         {
            HintTextControl.getInstance().showMsgById(1613);
            PromptControl.getInstance().debugText("满了");
            return;
         }
         m_prop.maxHeapNum = m_maxValue - m_nowValue;
         ShopControl.getInstance().openBuyWindow(m_prop,2,0,m_mallData,true);
      }
      
      private function onExpendChange(param1:LocalEvent) : void
      {
         if(!m_data)
         {
            return;
         }
         updateValue();
      }
      
      public function update(param1:AdventureData) : void
      {
         if(param1 == null)
         {
            m_slot.visible = false;
            return;
         }
         m_data = param1;
         updateValue();
         if(m_needValue <= 0)
         {
            m_slot.visible = false;
         }
         else
         {
            m_slot.visible = true;
         }
      }
      
      private function updateValue() : void
      {
         m_maxValue = 999;
         switch(m_itemId - 7)
         {
            case 0:
               m_nowValue = GameData.me.woodL;
               break;
            case 1:
               m_nowValue = GameData.me.woodH;
               break;
            case 2:
               m_nowValue = GameData.me.foodL;
               break;
            case 3:
               m_nowValue = GameData.me.foodH;
         }
         m_bar.maxValue = m_maxValue;
         m_bar.nowValue = m_nowValue;
         m_count.text = m_nowValue + "/" + m_maxValue;
         if(m_itemId == 7)
         {
            m_tips.tipContent = "拥有木材：" + m_nowValue;
         }
         else
         {
            m_tips.tipContent = "拥有食材：" + m_nowValue;
         }
      }
   }
}

