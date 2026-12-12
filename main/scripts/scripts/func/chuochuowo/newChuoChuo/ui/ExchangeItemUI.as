package func.chuochuowo.newChuoChuo.ui
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoModule;
   import func.chuochuowo.newChuoChuo.data.ChuoChuoConfigData;
   import func.chuochuowo.newChuoChuo.data.ChuoChuoConfigDataItem;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   
   public class ExchangeItemUI
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_grid:F_absGrid;
      
      private var m_txtRule:TextField;
      
      private var m_txtReward:TextField;
      
      private var m_btnExchange:F_itemTip;
      
      private var m_mcExchanged:MovieClip;
      
      public function ExchangeItemUI(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_mcExchanged = m_content["fla_mcExchanged"];
         m_mcExchanged.visible = false;
         m_txtRule = m_content["fla_txtInfo"];
         m_txtReward = m_content["fla_txtName"];
         m_grid = new F_absGrid(0,m_content["fla_rewardGrid"]);
         m_btnExchange = new F_itemTip(m_content["fla_btnExchange"]);
         m_btnExchange.addEventListener("click",onMouseClick);
         m_btnExchange.tipWidth = 100;
      }
      
      private function checkCanExchange() : Boolean
      {
         if(ChuoChuoConfigData.getInstance().getDataItem(m_index) == null)
         {
            return false;
         }
         var _loc1_:int = ChuoChuoConfigData.getInstance().getDataItem(m_index).maxCount;
         if(_loc1_ == 0)
         {
            return true;
         }
         return ChuoChuoWoModule.getInstance().funcData.getCurrentExchangeTime(m_index) < _loc1_;
      }
      
      public function update(param1:int) : void
      {
         m_index = param1;
         updateByConfig();
         if(checkCanExchange() == false)
         {
            m_mcExchanged.visible = true;
         }
         else
         {
            m_mcExchanged.visible = false;
         }
      }
      
      private function updateByConfig() : void
      {
         var _loc1_:ChuoChuoConfigDataItem = ChuoChuoConfigData.getInstance().getDataItem(m_index);
         if(_loc1_)
         {
            m_txtRule.text = _loc1_.ruleInfo;
            if(m_txtReward && _loc1_.prop != null)
            {
               m_txtReward.text = _loc1_.prop.name;
            }
            m_grid.addOrUpdateIcon(_loc1_.prop);
            m_content.visible = true;
            m_btnExchange.tipContent = "已兑换：" + ChuoChuoWoModule.getInstance().funcData.getCurrentExchangeTime(m_index) + "/" + ChuoChuoConfigData.getInstance().getDataItem(m_index).maxCount;
         }
         else
         {
            m_content.visible = false;
         }
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         if(checkCanExchange() == false)
         {
            PromptControl.getInstance().autoDestroyText("此奖品限兑一次");
            return;
         }
         ChuoChuoWoModule.getInstance().openExchangePanel(m_index);
      }
   }
}

