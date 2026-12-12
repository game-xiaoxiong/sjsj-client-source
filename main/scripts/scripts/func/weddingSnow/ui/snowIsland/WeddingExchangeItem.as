package func.weddingSnow.ui.snowIsland
{
   import control.prompt.PromptWindowControl;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.sportGameThird.SportGameThirdControl;
   import func.weddingSnow.WeddingSnowControl;
   import func.yecha.data.CommonExchangeData;
   import func.yecha.data.YechaExchangeConfigData;
   import func.yecha.data.YechaExchangeConfigDataItem;
   import func.yecha.protocal.YechaExchangeSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class WeddingExchangeItem extends CommonSubUI
   {
      
      private var m_txtName:TextField;
      
      private var m_btnExchange:SimpleButton;
      
      private var m_grid:F_absGrid;
      
      private var m_txtNeed:TextField;
      
      private var m_mcOnce:MovieClip;
      
      private var m_txtLimitCnt:TextField;
      
      private var m_funcData:CommonExchangeData;
      
      private var m_mcGot:MovieClip;
      
      public function WeddingExchangeItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      public function get funcData() : CommonExchangeData
      {
         return m_funcData;
      }
      
      public function set funcData(param1:CommonExchangeData) : void
      {
         m_funcData = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnExchange = m_content["fla_btnExchange"];
         m_txtName = m_content["fla_txtName"];
         m_txtNeed = m_content["fla_txtNum"];
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_mcOnce = m_content["fla_mcOnce"];
         m_mcGot = m_content["fla_mcExchanged"];
         m_mcGot.mouseEnabled = false;
         m_mcOnce.mouseEnabled = false;
         m_mcGot.visible = false;
         m_mcOnce.visible = false;
         m_txtLimitCnt = m_content["fla_limitCnt"];
         m_txtLimitCnt.mouseEnabled = false;
         m_btnExchange.addEventListener("click",onExchangeClick);
         m_btnExchange.enabled = false;
         m_btnExchange.mouseEnabled = false;
      }
      
      private function onExchangeClick(param1:MouseEvent) : void
      {
         var _loc4_:YechaExchangeConfigDataItem = null;
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(!WeddingSnowControl.getInstance().m_alert)
         {
            _loc4_ = YechaExchangeConfigData.getInstance().getShowItem(m_cfgIndex + 1);
            _loc3_ = "确定用" + _loc4_.costVec[0].curHeapNum + "个【" + _loc4_.costVec[0].name + "】兑换" + _loc4_.rewardVec[0].curHeapNum + "个【" + _loc4_.rewardVec[0].name + "】吗？";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4,confirmRequestExchange);
            _loc2_.checkLabel = "本次登录不再提示";
            _loc2_.checkBoxCallBack = onCheckBoxCallBack;
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            do0();
         }
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         WeddingSnowControl.getInstance().m_alert = param1;
      }
      
      private function confirmRequestExchange() : void
      {
         do0();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      private function do0() : void
      {
         var _loc1_:YechaExchangeConfigDataItem = YechaExchangeConfigData.getInstance().getShowItem(m_cfgIndex + 1);
         switch(m_funcData.abs_checkCanExchanged(_loc1_.exchangeId))
         {
            case 0:
               YechaExchangeSend.request_yecha_exchange_item(_loc1_.exchangeId);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("兑过了");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("您的武币不足");
         }
      }
      
      override public function abs_update() : void
      {
         var _loc5_:YechaExchangeConfigDataItem = null;
         var _loc4_:PropBaseData = null;
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         super.abs_update();
         if(m_uiIndex == 0)
         {
            m_cfgIndex = 0;
         }
         if(YechaExchangeConfigData.getInstance().getShowItem(m_cfgIndex + 1) == null)
         {
            m_content.visible = false;
         }
         else
         {
            _loc5_ = YechaExchangeConfigData.getInstance().getShowItem(m_cfgIndex + 1);
            m_content.visible = true;
            m_txtName.text = _loc5_.rewardVec[0].name;
            _loc4_ = _loc5_.rewardVec[0];
            m_grid.addOrUpdateIcon(_loc4_);
            _loc2_ = "#ffffff";
            if(_loc5_.isOnce > 0)
            {
               _loc3_ = int(m_funcData.exchangeRewardArr[_loc5_.exchangeId] == null ? 0 : m_funcData.exchangeRewardArr[_loc5_.exchangeId]);
               m_txtLimitCnt.text = StringUtil.format("{0}/{1}",_loc3_,_loc5_.isOnce);
               m_mcOnce.visible = true;
            }
            else
            {
               m_txtLimitCnt.text = StringUtil.format("");
               m_mcOnce.visible = false;
            }
            if(SportGameThirdControl.getInstance().m_wubiNum >= _loc5_.costVec[0].curHeapNum)
            {
               m_btnExchange.filters = [];
               _loc2_ = "#FFFFFF";
               m_btnExchange.enabled = true;
               m_btnExchange.mouseEnabled = true;
            }
            else
            {
               m_btnExchange.filters = ColorTool.FILTER_GREY_COLOR;
               _loc2_ = "#ff0000";
               m_btnExchange.enabled = false;
               m_btnExchange.mouseEnabled = false;
            }
            m_txtNeed.htmlText = StringUtil.format("<font color=\'{0}\'>{1}</font>",_loc2_,_loc5_.costVec[0].curHeapNum);
            _loc1_ = int(m_funcData.exchangeRewardArr[_loc5_.exchangeId] == null ? 0 : m_funcData.exchangeRewardArr[_loc5_.exchangeId]);
            m_btnExchange.visible = _loc1_ < _loc5_.isOnce;
            m_mcGot.visible = _loc1_ >= _loc5_.isOnce;
            if(SportGameThirdControl.getInstance().nowStep == 4)
            {
               m_btnExchange.filters = ColorTool.FILTER_GREY_COLOR;
               m_btnExchange.enabled = false;
               m_btnExchange.mouseEnabled = false;
            }
         }
      }
   }
}

