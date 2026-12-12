package ui.soul.beast
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import net.protocol.soul.Send;
   import newFunc.animalCamp.AnimalCampDataControl;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.text.F_limitNumberInput;
   import wx.core.UIComponent;
   
   public class BeastLevelUpPanel extends CommonSubUI
   {
      
      private static const COST_ITEM:Array = [630001,630003,630004];
      
      private var m_btnClose:SimpleButton;
      
      private var m_btnOk:SimpleButton;
      
      private var m_itemVec:Vector.<F_absGrid>;
      
      private var m_btnReduce:SimpleButton;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_bar:MovieClip;
      
      private var m_txtExp:F_label;
      
      private var m_txtAddExp:F_label;
      
      private var m_txtCount:F_limitNumberInput;
      
      private var m_txtLvl:F_label;
      
      private var _soulSlotData:SoulSlotData;
      
      private var m_selectFilter:GlowFilter;
      
      private var m_curGrid:F_absGrid;
      
      private var m_item:int;
      
      private var m_count:int;
      
      private var m_maxCount:int;
      
      private var m_beastData:Array;
      
      public function BeastLevelUpPanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_Beast_LevelUp") as MovieClip;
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
         m_txtLvl = new F_label(m_content["fla_txtLvl"]);
         m_bar = m_content["fla_mcExpBar"];
         m_bar.gotoAndStop(0);
         m_selectFilter = new GlowFilter(16711680,1,10,10,3);
         reset();
         resetAfterLoad();
      }
      
      private function onInputChangeHandler(param1:Event) : void
      {
         this.m_count = int(this.m_txtCount.text);
         this.setCountTxt();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "SoulInfoPanel";
         m_className = "SJ_Beast_LevelUp";
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.reset();
         this.visible = false;
      }
      
      private function onBtnOkClicked(param1:MouseEvent) : void
      {
         trace(" ok  ok ok");
         if(this.m_item == 0)
         {
            PromptControl.getInstance().autoDestroyText("先选择升级材料");
            return;
         }
         if(this.m_count == 0)
         {
            PromptControl.getInstance().autoDestroyText("选择升级材料数量");
            return;
         }
         Send.sendBeastLevelUp(SoulModel.getInstance().getCurSoulId(),_soulSlotData.ball.itemId,this.m_item,this.m_count);
      }
      
      private function onBtnReduceClicked(param1:MouseEvent) : void
      {
         trace("reduce reduce");
         if(this.m_item == 0)
         {
            PromptControl.getInstance().autoDestroyText("先选择升级材料");
            return;
         }
         if(this.m_count > 0)
         {
            this.m_count--;
            this.setCountTxt();
         }
      }
      
      private function onBtnAddClicked(param1:MouseEvent) : void
      {
         trace(" add  add");
         if(this.m_item == 0)
         {
            PromptControl.getInstance().autoDestroyText("先选择升级材料");
            return;
         }
         if(this.m_maxCount == 0)
         {
            PromptControl.getInstance().autoDestroyText("选择升级材料数量不足");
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
         this.m_maxCount = AnimalCampDataControl.getInstance().getBeastMaterialCount(this.m_item);
         m_count = 1;
         if(this.m_count > this.m_maxCount)
         {
            this.m_count = this.m_maxCount;
         }
         (param1.currentTarget as F_absGrid).content.filters = [m_selectFilter];
         setCurGrid();
         m_txtCount.limitMaxNum = m_maxCount;
         this.setCountTxt();
      }
      
      private function setCurGrid() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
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
      
      public function refresh(param1:Array) : void
      {
         this.reset();
         m_beastData = param1;
         _soulSlotData = SoulModel.getInstance().getSoul(SoulModel.getInstance().getCurSoulId());
         var _loc2_:Object = SoulControl.getInstance().getBeastLvlXml(m_beastData[3]);
         this.m_txtLvl.text = "LV." + m_beastData[3];
         this.m_txtExp.text = m_beastData[4] + "/" + _loc2_["Exp"];
         this.m_txtAddExp.text = "";
         this.m_bar.gotoAndStop(int(m_beastData[4] / int(_loc2_["Exp"]) * 100));
         refreshCostItemCount();
         m_txtCount.limitMaxNum = 99;
         this.setFocus(true);
      }
      
      public function refreshCostItemCount() : void
      {
         var _loc4_:F_absGrid = null;
         var _loc1_:PropBaseData = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc4_ = m_itemVec[_loc2_];
            _loc1_ = GameData.g_propList.getProp(COST_ITEM[_loc2_]);
            _loc3_ = AnimalCampDataControl.getInstance().getBeastMaterialCount(_loc1_.id);
            _loc1_.curHeapNum = _loc3_;
            _loc4_.addOrUpdateIcon(_loc1_);
            _loc2_++;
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
      
      public function setFocus(param1:Boolean) : void
      {
         this.m_txtCount.sem_textocus(param1);
         this.m_txtCount.setSelection(this.m_txtCount.text.length,this.m_txtCount.text.length);
      }
   }
}

