package ui.soul.soulInfo
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import ui.soul.SoulControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.text.F_limitNumberInput;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class SoulPowerImproveQuality extends CommonSubUI
   {
      
      private static const COST_ITEM:Array = [12251,12253,12058];
      
      private static const EXP:Array = [10,50,200];
      
      private var m_btnClose:SimpleButton;
      
      private var m_btnOk:SimpleButton;
      
      private var m_itemVec:Vector.<F_absGrid>;
      
      private var m_btnReduce:SimpleButton;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_bar:MovieClip;
      
      private var m_txtExp:F_label;
      
      private var m_txtAddExp:F_label;
      
      private var m_txtCount:F_limitNumberInput;
      
      private var m_txtLvl:MovieClip;
      
      private var _soulSlotData:SoulSlotData;
      
      private var m_selectFilter:GlowFilter;
      
      private var m_curGrid:F_absGrid;
      
      private var m_item:int;
      
      private var m_count:int;
      
      private var m_maxCount:int;
      
      private var m_improveData:Object;
      
      private var m_qualityLevel:int;
      
      public function SoulPowerImproveQuality(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_Improve_Quality") as MovieClip;
         super(param1,param2,0);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:F_absGrid = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnClose = m_content["fla_btnClose"];
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_btnOk = m_content["fla_btnOk"];
         m_btnOk.addEventListener("click",onBtnOkClicked);
         m_btnReduce = m_content["fla_btnReduce"];
         m_btnReduce.addEventListener("click",onBtnReduceClicked);
         m_btnAdd = m_content["fla_btnAdd"];
         m_btnAdd.addEventListener("click",onBtnAddClicked);
         m_itemVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ < 4)
         {
            _loc2_ = new F_absGrid(_loc1_,m_content["fla_itemGrid" + _loc1_]);
            _loc2_.addEventListener("click",onGridClick);
            m_itemVec.push(_loc2_);
            _loc1_++;
         }
         m_txtExp = new F_label(m_content["fla_txtExp"]);
         m_txtAddExp = new F_label(m_content["fla_txtAddExp"]);
         m_txtCount = new F_limitNumberInput(m_content["fla_txtCount"]);
         this.m_txtCount.addEventListener("change",this.onInputChangeHandler);
         m_txtLvl = m_content["fla_mcLvl"];
         m_txtLvl.gotoAndStop(1);
         m_bar = m_content["fla_mcExpBar"];
         m_bar.gotoAndStop(0);
         m_selectFilter = new GlowFilter(16711680,1,10,10,3);
         reset();
         resetAfterLoad();
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemChange);
      }
      
      private function onItemChange(param1:LocalEvent) : void
      {
         if(visible == false)
         {
            return;
         }
         SoulControl.getInstance().updateImproveQualityPanel();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "SoulInfoPanel";
         m_className = "SJ_Improve_Quality";
      }
      
      private function onInputChangeHandler(param1:Event) : void
      {
         this.m_count = int(this.m_txtCount.text);
         this.setCountTxt();
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.reset();
         this.visible = false;
      }
      
      private function onBtnOkClicked(param1:MouseEvent) : void
      {
         if(m_qualityLevel < 5)
         {
            if(this.m_item == 0)
            {
               PromptControl.getInstance().autoDestroyText("先选择提升材料");
               return;
            }
         }
         if(this.m_count == 0)
         {
            PromptControl.getInstance().autoDestroyText("选择提升材料数量");
            return;
         }
         SoulShopSend.requestSoulImproveQuality(_soulSlotData.slotId,this.m_item,this.m_count);
      }
      
      private function onBtnReduceClicked(param1:MouseEvent) : void
      {
         if(m_qualityLevel < 5)
         {
            if(this.m_item == 0)
            {
               PromptControl.getInstance().autoDestroyText("先选择提升材料");
               return;
            }
         }
         if(this.m_count > 0)
         {
            this.m_count--;
            this.setCountTxt();
         }
      }
      
      private function onBtnAddClicked(param1:MouseEvent) : void
      {
         if(m_qualityLevel < 5)
         {
            if(this.m_item == 0)
            {
               PromptControl.getInstance().autoDestroyText("先选择提升材料");
               return;
            }
         }
         if(this.m_maxCount == 0)
         {
            PromptControl.getInstance().autoDestroyText("选择提升材料数量不足");
            this.onBuy(this.m_item);
            return;
         }
         if(this.m_count < this.m_maxCount)
         {
            this.m_count++;
            this.setCountTxt();
         }
      }
      
      protected function onGridClick(param1:MouseEvent) : void
      {
         if((param1.currentTarget as F_absGrid).Icon == null)
         {
            return;
         }
         if(this.m_curGrid == param1.currentTarget as F_absGrid)
         {
            return;
         }
         var _loc2_:PropBaseData = (param1.currentTarget as F_absGrid).Icon.absIconData as PropBaseData;
         this.m_item = _loc2_.id;
         this.m_maxCount = DataBackpackControl.getInstance().getCountBySubType(this.m_item);
         m_count = 1;
         if(this.m_count > this.m_maxCount)
         {
            this.m_count = this.m_maxCount;
         }
         setCurGrid();
         m_txtCount.limitMaxNum = m_maxCount;
         this.setCountTxt();
         this.refreshCostItemCount();
         (param1.currentTarget as F_absGrid).content.filters = [m_selectFilter];
      }
      
      private function setCurGrid() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         this.refreshCostItemCount();
         _loc1_ = 0;
         while(_loc1_ < m_itemVec.length)
         {
            if(m_itemVec[_loc1_].Icon)
            {
               _loc2_ = m_itemVec[_loc1_].Icon.absIconData as PropBaseData;
               if(_loc2_.id == this.m_item)
               {
                  m_itemVec[_loc1_].content.filters = [m_selectFilter];
                  m_curGrid = m_itemVec[_loc1_];
               }
               else
               {
                  m_itemVec[_loc1_].content.filters = null;
               }
            }
            _loc1_++;
         }
      }
      
      private function setCountTxt() : void
      {
         var _loc1_:PropFitData = null;
         this.m_txtCount.text = this.m_count.toString();
         if(this.m_count > 0)
         {
            if(this.m_item > 0)
            {
               _loc1_ = GameData.g_propList.getProp(this.m_item) as PropFitData;
               this.m_txtAddExp.text = "+" + int(_loc1_.descString[0]) * this.m_count;
            }
         }
         else
         {
            this.m_txtAddExp.text = "";
         }
      }
      
      public function setFocus(param1:Boolean) : void
      {
         this.m_txtCount.sem_textocus(param1);
         this.m_txtCount.setSelection(this.m_txtCount.text.length,this.m_txtCount.text.length);
      }
      
      public function refresh(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         _loc2_ = 0;
         this.reset();
         m_improveData = param1;
         if(param1)
         {
            _soulSlotData = SoulModel.getInstance().getSoul(SoulModel.getInstance().getCurSoulId());
            m_qualityLevel = _soulSlotData.ball.m_soulImproveQuality;
            if(m_qualityLevel == 6)
            {
               _loc3_ = SoulShopControl.getInstance().getImproveQualityExp(5);
               this.m_txtExp.text = _loc3_ + "/" + _loc3_;
               _loc2_ = 100;
            }
            else
            {
               _loc3_ = SoulShopControl.getInstance().getImproveQualityExp(m_qualityLevel);
               this.m_txtExp.text = int(_soulSlotData.ball.m_soulPointNum) + "/" + _loc3_;
               _loc2_ = int(_soulSlotData.ball.m_soulPointNum) / _loc3_ * 100;
            }
            this.m_txtLvl.gotoAndStop(m_qualityLevel);
            this.m_txtAddExp.text = "";
            this.m_bar.gotoAndStop(_loc2_.toFixed(0));
            refreshCostItemCount();
            m_txtCount.limitMaxNum = 99;
            this.setFocus(true);
            this.refreshGrid();
         }
      }
      
      public function refreshGrid() : void
      {
         if(m_qualityLevel >= 5)
         {
            m_itemVec[0].visible = false;
            m_itemVec[1].visible = false;
            m_itemVec[2].x = 150;
            m_itemVec[2].content.filters = [m_selectFilter];
            this.m_item = COST_ITEM[2];
            this.m_maxCount = DataBackpackControl.getInstance().getCountBySubType(this.m_item);
         }
         else if(m_qualityLevel >= 4)
         {
            m_itemVec[0].visible = false;
            m_itemVec[1].visible = true;
            m_itemVec[1].x = 120;
            m_itemVec[2].x = 180;
         }
         else
         {
            m_itemVec[0].visible = true;
            m_itemVec[1].visible = true;
            m_itemVec[0].x = 100;
            m_itemVec[1].x = 150;
            m_itemVec[2].x = 200;
         }
         this.refreshCostItemCount();
      }
      
      public function refreshCostItemCount() : void
      {
         var _loc3_:F_absGrid = null;
         var _loc1_:PropBaseData = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc3_ = m_itemVec[_loc2_];
            _loc1_ = GameData.g_propList.getProp(COST_ITEM[_loc2_]);
            _loc1_.curHeapNum = DataBackpackControl.getInstance().getCountBySubType(COST_ITEM[_loc2_]);
            if(_loc1_.curHeapNum <= 0)
            {
               m_itemVec[_loc2_].content.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               m_itemVec[_loc2_].content.filters = null;
            }
            _loc3_.addOrUpdateIcon(_loc1_);
            _loc2_++;
         }
      }
      
      public function reset() : void
      {
         var _loc1_:int = 0;
         this.m_count = 0;
         this.m_curGrid = null;
         this.m_item = 0;
         _loc1_ = 0;
         while(_loc1_ < m_itemVec.length)
         {
            m_itemVec[_loc1_].content.filters = null;
            _loc1_++;
         }
         this.setCountTxt();
      }
      
      private function onBuy(param1:int) : void
      {
         var _loc2_:MallData = null;
         if(param1 == COST_ITEM[2])
         {
            _loc2_ = MallDataControl.getInstance().getMallDataByIndex(1020);
         }
         else
         {
            _loc2_ = MallDataControl.getInstance().getMallDataById(param1);
         }
         var _loc3_:PropBaseData = _loc2_.prop;
         ShopControl.getInstance().openBuyWindow(_loc3_,2,0,_loc2_,true);
      }
   }
}

