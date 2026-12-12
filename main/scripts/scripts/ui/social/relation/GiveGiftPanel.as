package ui.social.relation
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import control.ui.SocialControl;
   import data.GameData;
   import data.IroleData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class GiveGiftPanel extends CommonWindow
   {
      
      private static const GIFT_ITEM_ID:Array = [22326,22327,22328,22378,22456];
      
      private var m_selectFilter:GlowFilter;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_curPage:int = 1;
      
      private var m_txtName:F_label;
      
      private var m_mcPack:MovieClip;
      
      private var m_btnSave:SimpleButton;
      
      private var m_btnGet:SimpleButton;
      
      private var m_itemList:Array;
      
      private var m_soulId:int;
      
      private var m_quality:int;
      
      private var m_grid:int;
      
      private var m_curSoul:PropBaseData;
      
      public var roleData:IroleData;
      
      public function GiveGiftPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = -138;
         m_mainView.y = 10;
         m_txtName = new F_label(m_mainView["fla_txtName"]);
         m_mcPack = m_mainView["fla_mcSoul"]["fla_mcSoulPage"];
         m_btnPrePage = m_mcPack["fla_btnPrePage"];
         m_btnNextPage = m_mcPack["fla_btnNextPage"];
         m_txtPageNum = m_mcPack["fla_textPageNum"];
         m_btnSave = m_mainView["fla_mcSoul"]["fla_btnSaveSoul"];
         m_btnSave.addEventListener("click",onSaveClick);
         m_btnPrePage.visible = false;
         m_btnNextPage.visible = false;
         m_txtPageNum.visible = false;
         initGrids();
         this.x = (1000 - m_mainView.width) / 2;
         this.y = (560 - m_mainView.height) / 2 - 20;
         m_selectFilter = new GlowFilter(16711680,1,10,10,3);
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemUpdate);
      }
      
      private function initGrids() : void
      {
         var _loc4_:F_absGrid = null;
         var _loc2_:String = null;
         var _loc1_:PropBaseData = null;
         var _loc3_:int = 0;
         m_gridVec = new Vector.<F_absGrid>();
         _loc3_ = 1;
         while(_loc3_ <= 36)
         {
            _loc2_ = "fla_mcGrid" + _loc3_.toString();
            _loc4_ = new F_absGrid(_loc3_,m_mcPack[_loc2_]);
            _loc4_.addEventListener("click",onGridClick);
            m_gridVec.push(_loc4_);
            if(GIFT_ITEM_ID[_loc3_ - 1])
            {
               _loc1_ = GameData.g_propList.getProp(GIFT_ITEM_ID[_loc3_ - 1]);
               _loc4_.addOrUpdateIcon(_loc1_);
            }
            _loc3_++;
         }
      }
      
      public function refresh(param1:int, param2:int) : void
      {
         m_item = param2;
         m_grid = param1;
      }
      
      private function onItemUpdate(param1:LocalEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < m_gridVec.length)
         {
            if(m_gridVec[_loc3_].Icon)
            {
               _loc4_ = m_gridVec[_loc3_].Icon.absIconData as PropBaseData;
               _loc2_ = DataBackpackControl.getInstance().getCountBySubType(_loc4_.itemId);
               _loc4_.curHeapNum = _loc2_;
               m_gridVec[_loc3_].addOrUpdateIcon(_loc4_);
               if(_loc2_ > 0)
               {
                  m_gridVec[_loc3_].content.filters = null;
               }
               else
               {
                  m_gridVec[_loc3_].content.filters = ColorTool.FILTER_GREY_COLOR;
                  if(_loc4_ == this.m_curSoul)
                  {
                     this.m_curSoul = null;
                  }
               }
            }
            _loc3_++;
         }
      }
      
      public function upItemList() : void
      {
         onItemUpdate(null);
         setCurGrid();
         m_txtName.text = "给【" + this.roleData.name + "】";
      }
      
      private function getCurGrid() : F_absGrid
      {
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         _loc1_ = 0;
         while(_loc1_ < m_gridVec.length)
         {
            if(m_gridVec[_loc1_].Icon)
            {
               _loc2_ = m_gridVec[_loc1_].Icon.absIconData as PropBaseData;
               if(_loc2_ == m_curSoul)
               {
                  return m_gridVec[_loc1_];
               }
            }
            _loc1_++;
         }
         return null;
      }
      
      protected function onGridClick(param1:MouseEvent) : void
      {
         var _loc4_:F_absGrid = this.getCurGrid();
         if((param1.currentTarget as F_absGrid).Icon == null)
         {
            return;
         }
         var _loc3_:PropBaseData = (param1.currentTarget as F_absGrid).Icon.absIconData as PropBaseData;
         if(_loc3_.curHeapNum == 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("选择的道具数量不足");
            return;
         }
         var _loc2_:PropBaseData = (param1.currentTarget as F_absGrid).Icon.absIconData as PropBaseData;
         if(_loc4_)
         {
            _loc4_.content.filters = [];
         }
         (param1.currentTarget as F_absGrid).content.filters = [m_selectFilter];
         m_curSoul = _loc2_;
      }
      
      private function setCurGrid() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         _loc1_ = 0;
         while(_loc1_ < m_gridVec.length)
         {
            if(m_gridVec[_loc1_].Icon)
            {
               _loc2_ = m_gridVec[_loc1_].Icon.absIconData as PropBaseData;
               if(_loc2_.curHeapNum > 0)
               {
                  m_gridVec[_loc1_].content.filters = null;
               }
            }
            _loc1_++;
         }
      }
      
      private function onSaveClick(param1:MouseEvent) : void
      {
         if(!m_curSoul)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("请选择赠送的礼物道具");
            return;
         }
         saveSeal();
      }
      
      private function onGetClick(param1:MouseEvent) : void
      {
      }
      
      private function saveSeal() : void
      {
         SocialControl.getInstance().openBatchGiveGiftPanel(this.m_curSoul,this.roleData.id);
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         updatePage(m_curPage - 1);
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         updatePage(m_curPage + 1);
      }
      
      private function updatePage(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc7_:F_absGrid = null;
         var _loc5_:PropBaseData = null;
         var _loc6_:Array = m_itemList;
         var _loc3_:int = Math.ceil(_loc6_.length / 36);
         if(_loc3_ == 0)
         {
            _loc3_ = 1;
         }
         if(param1 < 1)
         {
            param1 = 1;
         }
         if(param1 > _loc3_)
         {
            param1 = _loc3_;
         }
         m_curPage = param1;
         m_txtPageNum.text = param1 + "/" + _loc3_;
         var _loc2_:int = (param1 - 1) * 36;
         _loc4_ = _loc2_;
         while(_loc4_ < _loc2_ + 36)
         {
            _loc7_ = m_gridVec[_loc4_ - _loc2_];
            if(_loc4_ >= _loc6_.length)
            {
               _loc7_.removeIcon();
               _loc7_.content.filters = [];
               _loc7_.buttonMode = false;
            }
            else
            {
               _loc5_ = _loc6_[_loc4_];
               _loc7_.addOrUpdateIcon(_loc5_);
            }
            _loc4_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Friend_Res";
         mainViewClass = "SJ_GiveGiftPanel_Mc";
      }
      
      public function afterSetSoul() : void
      {
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         upItemList();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
   }
}

