package ui.masterApprentice
{
   import control.MoneyControl;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class PrestigeShopGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_btnExchange:SimpleButton;
      
      private var m_txtName:F_label;
      
      private var m_txtLimit:F_label;
      
      private var m_txtNeed:F_label;
      
      private var m_data:Object;
      
      private var m_grid:F_absGrid;
      
      private var m_need:int;
      
      private var m_limit:Boolean;
      
      public function PrestigeShopGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_txtNeed = new F_label(m_content["fla_txtNeed"]);
         m_txtLimit = new F_label(m_content["fla_txtLimit"]);
         m_grid = new F_absGrid(0,m_content["fla_mcItem"]);
         m_btnExchange = m_content["fla_btnExchange"] as SimpleButton;
         this.m_btnExchange.addEventListener("click",clickExchange);
      }
      
      private function clickExchange(param1:MouseEvent) : void
      {
         if(this.m_limit)
         {
            PromptControl.getInstance().autoDestroyText("已达到兑换上限");
            return;
         }
         if(MoneyControl.getInstance().prestige < this.m_need)
         {
            PromptControl.getInstance().autoDestroyText("当前声望不足");
            return;
         }
         MasterApprenticeSend.sendExchangeReward(int(this.m_data["Id"]));
      }
      
      public function setData(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:Vector.<PropBaseData> = undefined;
         m_data = param1;
         if(param1)
         {
            _loc4_ = int(param1["Id"]);
            _loc2_ = int(param1["NumLimit"]);
            m_need = int(param1["ProductValue"]);
            _loc5_ = 0;
            if(MasterApprenticeControl.getInstance().exchangeList[_loc4_])
            {
               _loc5_ = int(MasterApprenticeControl.getInstance().exchangeList[_loc4_]);
            }
            m_limit = _loc5_ >= _loc2_;
            _loc3_ = StringUtil.readRewardVecFromXML(param1["RewardList"]);
            this.m_txtName.text = _loc3_[0].name;
            if(MoneyControl.getInstance().prestige >= m_need)
            {
               this.m_txtNeed.htmlText = "<font color=\'#ffffff\'>" + m_need + "</font>";
            }
            else
            {
               this.m_txtNeed.htmlText = "<font color=\'#ff0000\'>" + m_need + "</font>";
            }
            this.m_txtLimit.text = "限兑:" + _loc5_ + "/" + _loc2_;
            m_grid.addOrUpdateIcon(_loc3_[0]);
            this.m_content.visible = true;
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

