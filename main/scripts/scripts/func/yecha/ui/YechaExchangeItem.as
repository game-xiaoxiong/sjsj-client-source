package func.yecha.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.sportGameThird.SportGameThirdControl;
   import func.yecha.YechaControl;
   import func.yecha.data.YechaExchangeConfigData;
   import func.yecha.data.YechaExchangeConfigDataItem;
   import func.yecha.protocal.YechaExchangeSend;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.CommonUtils;
   import wx.core.UIComponent;
   
   public class YechaExchangeItem extends CommonSubUI
   {
      
      private var m_grid:F_absGrid;
      
      private var m_txtName:F_label;
      
      private var m_txtNeedName:F_label;
      
      private var m_txtNeedNum:F_label;
      
      private var m_btnExchange:SimpleButton;
      
      private var m_mcExchanged:MovieClip;
      
      public function YechaExchangeItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_btnExchange = m_content["fla_btnExchange"];
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_txtNeedName = new F_label(m_content["fla_txtNeedName"]);
         m_txtNeedNum = new F_label(m_content["fla_txtNeedNum"]);
         m_mcExchanged = m_content["fla_mcEd"];
         m_txtName.bold = true;
         m_txtNeedName.bold = true;
         m_txtNeedNum.bold = true;
         m_btnExchange.addEventListener("click",onExchangeClick);
      }
      
      private function onExchangeClick(param1:MouseEvent) : void
      {
         var _loc2_:int = SportGameThirdControl.getInstance().getItemNum(30398);
         var _loc3_:YechaExchangeConfigDataItem = YechaExchangeConfigData.getInstance().getItem(m_cfgIndex);
         if(YechaControl.getInstance().funcData.exchangeRewardArr[m_cfgIndex] >= _loc3_.isOnce)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("已达该物品的兑换次数上限");
         }
         else if(_loc3_.costVec[0].curHeapNum > _loc2_)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("武币数量不足");
         }
         else if(CommonUtils.checkBagEnoughWithPropVec(_loc3_.rewardVec))
         {
            YechaExchangeSend.request_yecha_exchange_item(m_cfgIndex);
         }
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc2_:YechaExchangeConfigDataItem = YechaExchangeConfigData.getInstance().getItem(m_cfgIndex);
         if(_loc2_ == null)
         {
            visible = false;
            return;
         }
         visible = true;
         m_mcExchanged.visible = false;
         m_grid.addOrUpdateIcon(_loc2_.rewardVec[0]);
         m_txtName.text = _loc2_.rewardVec[0].name;
         m_txtNeedName.text = _loc2_.costVec[0].name;
         m_txtNeedNum.text = _loc2_.costVec[0].curHeapNum.toString();
         var _loc1_:int = YechaControl.getInstance().getNightBallNum();
         if(YechaControl.getInstance().funcData.exchangeRewardArr[m_cfgIndex] == 1 && _loc2_.isOnce == true)
         {
            m_mcExchanged.visible = true;
            m_btnExchange.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else if(_loc2_.costVec[0].curHeapNum > _loc1_)
         {
            m_mcExchanged.visible = false;
            m_btnExchange.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_mcExchanged.visible = false;
            m_btnExchange.filters = [];
         }
      }
   }
}

