package ui.soul.soulInfo
{
   import control.data.DataBackpackControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class SoulShopItem extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_id:int;
      
      private var m_btnExchange:SimpleButton;
      
      private var m_grid:F_absGrid;
      
      private var m_cost:F_absGrid;
      
      private var m_txtNeed:F_label;
      
      private var m_iconId:int;
      
      private var m_iconNum:int;
      
      private var m_data:Object;
      
      private var m_score:int;
      
      private var m_need:int;
      
      private var m_pd:PropBaseData;
      
      private var _pd:PropBaseData;
      
      public function SoulShopItem(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_grid = new F_absGrid(0,m_content["fla_mcItem"]);
         m_cost = new F_absGrid(0,m_content["fla_mcCost"]);
         m_cost.addOrUpdateIconByPropId(12252);
         m_txtNeed = new F_label(m_content["fla_txtNeed"]);
         m_btnExchange = m_content["fla_btnExchange"] as SimpleButton;
         this.m_btnExchange.addEventListener("click",clickExchange);
      }
      
      private function clickExchange(param1:MouseEvent) : void
      {
         if(this.m_score < this.m_need)
         {
            PromptControl.getInstance().autoDestroyText("当前魂晶不足");
            return;
         }
         this.m_pd = GameData.g_propList.getProp(m_iconId);
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack("您确认消耗<font color=\'#ff0063\'>魂晶*" + m_need + "</font>兑换<font color=\'#ff0063\'>" + m_pd.name + "</font>吗?","系统提示",2,onExchange);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function onExchange() : void
      {
         SoulShopSend.requestSoulShopExchange(m_id);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         m_data = param1;
         if(param1)
         {
            _loc2_ = int(param1["ID"]);
            m_id = _loc2_;
            m_need = int(param1["CostNum"]);
            _pd = GameData.g_propList.getProp(12252);
            _pd.curHeapNum = DataBackpackControl.getInstance().getCountBySubType(12252);
            m_score = this._pd.curHeapNum;
            _loc3_ = StringUtil.extractStringToArray(param1["RewardList"].toString(),";");
            for each(var _loc5_:String in _loc3_)
            {
               _loc4_ = StringUtil.extractStringToIntArray(_loc5_);
               m_iconId = _loc4_[0];
               m_iconNum = _loc4_[1];
            }
            if(m_score >= m_need)
            {
               this.m_txtNeed.htmlText = "<font color=\'#33CC00\'>" + m_need + "</font>";
               m_btnExchange.filters = [];
            }
            else
            {
               this.m_txtNeed.htmlText = "<font color=\'#FF0000\'>" + m_need + "</font>";
               m_btnExchange.filters = ColorTool.FILTER_GREY_COLOR;
            }
            m_grid.addOrUpdateIconByPropId(m_iconId);
            m_grid.setForceIconText(m_iconNum);
            this.m_content.visible = true;
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

