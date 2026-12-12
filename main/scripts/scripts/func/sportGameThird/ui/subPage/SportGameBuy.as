package func.sportGameThird.ui.subPage
{
   import cfg.Global;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import event.LocalEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.protocal.SportSend;
   import ui.commonComponent.CommonSubUI;
   import ui.shop.ShopControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class SportGameBuy extends CommonSubUI
   {
      
      private var m_btnBuy:SimpleButton;
      
      private var m_btnSpecial:SimpleButton;
      
      private var m_btnFree:SimpleButton;
      
      private var m_txtCount:F_label;
      
      private var m_mcGridVec:Vector.<F_absGrid>;
      
      private var m_mcIconCard:F_absGrid;
      
      private var m_mcIconGift:F_absGrid;
      
      private var m_mcIconJiFen:F_absGrid;
      
      private var m_mcIconTitle:F_absGrid;
      
      private var m_mcYueKa:MovieClip;
      
      private var m_gridYueKa1:F_absGrid;
      
      private var m_gridYueKa2:F_absGrid;
      
      private var m_btnGet:SimpleButton;
      
      private var m_redPoint:MovieClip;
      
      private var m_mcTips:MovieClip;
      
      public function SportGameBuy(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:MallData = null;
         var _loc4_:int = 0;
         var _loc6_:PropBaseData = null;
         super.abs_initChildrenName();
         m_btnBuy = m_content["fla_btnBuyYueKa"];
         m_btnBuy.addEventListener("click",onMouseBuy);
         m_btnSpecial = m_content["fla_btnBuySpecial"];
         m_btnSpecial.addEventListener("click",onMouseSpecial);
         m_btnFree = m_content["fla_btnFree"];
         m_btnFree.addEventListener("click",onMouseFree);
         m_btnFree.addEventListener("mouseOver",onMouseOver);
         m_btnFree.addEventListener("mouseOut",onMouseOut);
         _loc1_ = MallDataControl.getInstance().getMallDataByIndex(1604);
         m_mcGridVec = new Vector.<F_absGrid>();
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            m_mcGridVec.push(new F_absGrid(_loc4_ + 1,m_content["fla_grid" + (_loc4_ + 1)] as MovieClip));
            _loc6_ = GameData.g_propList.getProp(int(String(PropFitData(_loc1_.prop).descString[_loc4_]).split(",")[0]));
            _loc6_.curHeapNum = int(String(PropFitData(_loc1_.prop).descString[_loc4_]).split(",")[1]);
            m_mcGridVec[_loc4_].addOrUpdateIcon(_loc6_);
            _loc4_++;
         }
         m_mcIconCard = new F_absGrid(0,m_content["fla_mcIconCard"]);
         m_mcIconCard.alpha = 0;
         var _loc2_:PropBaseData = GameData.g_propList.getProp(23011);
         m_mcIconCard.addOrUpdateIcon(_loc2_);
         m_mcIconGift = new F_absGrid(0,m_content["fla_mcIconGift"]);
         m_mcIconGift.alpha = 0;
         var _loc3_:PropBaseData = GameData.g_propList.getProp(23012);
         m_mcIconGift.addOrUpdateIcon(_loc3_);
         m_mcIconJiFen = new F_absGrid(0,m_content["fla_mcIconJiFen"]);
         m_mcIconJiFen.alpha = 0;
         var _loc5_:PropBaseData = GameData.g_propList.getProp(18162);
         m_mcIconJiFen.addOrUpdateIcon(_loc5_);
         m_mcIconTitle = new F_absGrid(0,m_content["fla_mcIconTitle"]);
         m_mcIconTitle.alpha = 0;
         m_txtCount = new F_label(m_content["fla_txtLimitCount"]);
         m_txtCount.text = "每周限购:1/1";
         m_mcYueKa = m_content["fla_mcYueKa"];
         m_mcYueKa.visible = false;
         m_gridYueKa1 = new F_absGrid(0,m_mcYueKa["fla_grid1"]);
         m_gridYueKa2 = new F_absGrid(0,m_mcYueKa["fla_grid2"]);
         m_btnGet = m_mcYueKa["fla_btnGet"];
         m_btnGet.addEventListener("click",onMouseGet);
         m_redPoint = m_content["fla_mcRedPoint"];
         m_redPoint.visible = false;
         m_mcTips = m_content["fla_mcTips"];
         m_mcTips.visible = false;
         Global.g_LocalEvents.addEventListener("GOLD_CHANGED",onUpdate);
      }
      
      private function onUpdate(param1:LocalEvent) : void
      {
         this.update();
      }
      
      private function onMouseBuy(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         _loc2_ = MallDataControl.getInstance().getMallDataByIndex(1603);
         var _loc3_:PropBaseData = _loc2_.prop;
         ShopControl.getInstance().openBuyWindow(_loc3_,2,0,_loc2_,true);
      }
      
      private function onMouseSpecial(param1:MouseEvent) : void
      {
         ShopControl.getInstance().openBuyAndUseWindowByMallId(1604,true);
      }
      
      private function onMouseFree(param1:MouseEvent) : void
      {
         SportSend.requestSportBuy(1);
      }
      
      private function onMouseGet(param1:MouseEvent) : void
      {
         SportSend.requestSportBuy(2);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "SportGameSubDetective";
         m_className = "SportGameThird_Buy_Mc";
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         this.update();
      }
      
      public function update() : void
      {
         m_btnBuy.visible = SportGameThirdControl.getInstance().m_isBuyCard != 1;
         m_btnFree.visible = SportGameThirdControl.getInstance().m_isGetFree != 1;
         m_mcYueKa.visible = SportGameThirdControl.getInstance().m_isBuyCard == 1;
         if(SportGameThirdControl.getInstance().m_leftDay > 0)
         {
            m_btnGet.filters = null;
         }
         else
         {
            m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
         }
         m_txtCount.text = "每周限购:" + SportGameThirdControl.getInstance().m_limitCount + "/10";
         if(SportGameThirdControl.getInstance().m_limitCount <= 0)
         {
            m_btnSpecial.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_btnSpecial.filters = null;
         }
         var _loc1_:int = 1;
         if(SportGameThirdControl.getInstance().m_leftDay > 0)
         {
            _loc1_ = SportGameThirdControl.getInstance().m_leftDay;
         }
         var _loc3_:PropBaseData = GameData.g_propList.getProp(23010);
         _loc3_.curHeapNum = 28 * _loc1_;
         m_gridYueKa1.addOrUpdateIcon(_loc3_);
         var _loc2_:PropBaseData = GameData.g_propList.getProp(6610000);
         _loc2_.curHeapNum = 500 * _loc1_;
         m_gridYueKa2.addOrUpdateIcon(_loc2_);
         m_redPoint.visible = SportGameThirdControl.getInstance().m_isGetFree == 0;
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_mcTips.visible = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_mcTips.visible = false;
      }
   }
}

