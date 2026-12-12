package newFunc.fairRace
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import newFunc.mentalMethod.MentalMethodControl;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.DateManage;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class FairRaceShopGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_id:int;
      
      private var m_btnExchange:SimpleButton;
      
      private var m_grid:F_absGrid;
      
      private var m_txtNeed:F_label;
      
      private var m_txtLimit:F_label;
      
      private var m_iconId:int;
      
      private var m_iconNum:int;
      
      private var m_data:Object;
      
      private var m_score:int;
      
      private var m_total:int;
      
      private var m_exchangeNum:int;
      
      private var m_need:int;
      
      private var m_limit:Boolean;
      
      private var isGet:Boolean;
      
      private var m_currentId:int;
      
      public function FairRaceShopGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_grid = new F_absGrid(0,m_content["fla_mcItem"]);
         m_txtNeed = new F_label(m_content["fla_txtNeed"]);
         m_txtLimit = new F_label(m_content["fla_txtLimit"]);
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
         if(this.m_score < this.m_need)
         {
            PromptControl.getInstance().autoDestroyText("当前兑换积分不足");
            return;
         }
         MentalMethodControl.getInstance().openExchangeFairRacePanel(m_score,m_id,m_iconId,m_total,m_exchangeNum,m_need);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         m_data = param1;
         if(param1)
         {
            _loc3_ = int(param1["ExchId"]);
            m_id = _loc3_;
            _loc2_ = int(param1["ExchLimit"]);
            m_total = _loc2_;
            m_need = int(param1["ItemDel"]);
            m_score = FairRaceControl.getInstance().scoreExchange;
            _loc7_ = DateManage.getInstance().getTime().time / 1000;
            _loc4_ = 0;
            if(FairRaceControl.getInstance().shopList[m_id])
            {
               _loc4_ = int(FairRaceControl.getInstance().shopList[m_id]);
            }
            m_exchangeNum = _loc4_;
            m_limit = _loc4_ >= _loc2_;
            _loc5_ = StringUtil.extractStringToArray(param1["RewardList"].toString(),";");
            for each(var _loc8_:String in _loc5_)
            {
               _loc6_ = StringUtil.extractStringToIntArray(_loc8_);
               m_iconId = _loc6_[0];
               m_iconNum = _loc6_[1];
            }
            if(m_score >= m_need)
            {
               this.m_txtNeed.htmlText = "<font color=\'#33CC00\'>" + m_need + "</font>兑换积分";
               if(m_limit)
               {
                  m_btnExchange.filters = ColorTool.FILTER_GREY_COLOR;
               }
               else
               {
                  m_btnExchange.filters = [];
               }
            }
            else
            {
               this.m_txtNeed.htmlText = "<font color=\'#ffffff\'>" + m_need + "</font>兑换积分";
               m_btnExchange.filters = ColorTool.FILTER_GREY_COLOR;
            }
            this.m_txtLimit.text = "限兑:" + _loc4_ + "/" + _loc2_;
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

