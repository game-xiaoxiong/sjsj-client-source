package newFunc.animalCamp
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class AnimalCampExchangeItem extends UIComponent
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
      
      private var m_data:Array;
      
      private var m_score:int;
      
      private var m_need:int;
      
      private var m_pd:PropBaseData;
      
      private var _pd:PropBaseData;
      
      public function AnimalCampExchangeItem(param1:int, param2:MovieClip)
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
         m_cost.addOrUpdateIconByPropId(630038);
         m_txtNeed = new F_label(m_content["fla_txtNeed"]);
         m_btnExchange = m_content["fla_btnExchange"] as SimpleButton;
         this.m_btnExchange.addEventListener("click",clickExchange);
      }
      
      private function clickExchange(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         var _loc4_:PropBaseData = null;
         var _loc3_:PromptMsgCanCallBack = null;
         if(this.m_score < this.m_need)
         {
            PromptControl.getInstance().autoDestroyText("当前异兽核心不足");
            _loc2_ = MallDataControl.getInstance().getMallDataById(630038);
            _loc4_ = _loc2_.prop;
            ShopControl.getInstance().openBuyWindow(_loc4_,2,0,_loc2_,true);
         }
         else
         {
            _loc3_ = new PromptMsgCanCallBack("您确认消耗<font color=\'#ff0063\'>异兽核心*" + m_need + "</font>兑换1个<font color=\'#ff0063\'>20资质的" + m_pd.name + "</font>吗?","系统提示",2,onExchange);
            PromptWindowControl.getInstance().prompt(_loc3_);
         }
      }
      
      private function onExchange() : void
      {
         AnimalCampSend.requestBeastExchange(m_id);
      }
      
      public function setData(param1:Array) : void
      {
         var _loc2_:int = 0;
         m_data = param1;
         if(param1)
         {
            _loc2_ = int(param1[0]);
            m_id = _loc2_;
            m_need = 300;
            _pd = GameData.g_propList.getProp(630038);
            _pd.curHeapNum = AnimalCampDataControl.getInstance().getBeastMaterialCount(630038);
            m_score = this._pd.curHeapNum;
            m_iconId = param1[0];
            m_iconNum = param1[1];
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
            this.m_pd = GameData.g_propList.getProp(m_iconId);
            m_pd.beastAbility = 20;
            m_pd.quality = 6;
            m_grid.addOrUpdateIcon(m_pd);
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

