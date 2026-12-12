package ui.soul.rebirth
{
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import func.awakeWeaponSystem.WeaponMaterialDataControl;
   import net.protocol.soul.Send;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import uiComponent.grid.F_absGrid;
   
   public class SoulSealSelectPanel extends CommonWindow
   {
      
      private var m_selectFilter:GlowFilter;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_curPage:int = 1;
      
      private var m_mcPack:MovieClip;
      
      private var m_btnSave:SimpleButton;
      
      private var m_btnGet:SimpleButton;
      
      private var m_itemList:Array;
      
      private var m_soulId:int;
      
      private var m_quality:int;
      
      private var m_grid:int;
      
      private var m_curSoul:PropBaseData;
      
      private var m_item:int;
      
      public function SoulSealSelectPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcPack = m_mainView["fla_mcSoul"]["fla_mcSoulPage"];
         m_btnPrePage = m_mcPack["fla_btnPrePage"];
         m_btnNextPage = m_mcPack["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = m_mcPack["fla_textPageNum"];
         m_btnSave = m_mainView["fla_mcSoul"]["fla_btnSaveSoul"];
         m_btnSave.addEventListener("click",onSaveClick);
         m_btnGet = m_mainView["fla_mcSoul"]["fla_btnGet"];
         m_btnGet.addEventListener("click",onGetClick);
         initGrids();
         this.x = (1000 - m_mainView.width) / 2;
         this.y = (560 - m_mainView.height) / 2 - 20;
         m_selectFilter = new GlowFilter(16711680,1,10,10,3);
      }
      
      private function initGrids() : void
      {
         var _loc3_:F_absGrid = null;
         var _loc1_:String = null;
         var _loc2_:int = 0;
         m_gridVec = new Vector.<F_absGrid>();
         _loc2_ = 1;
         while(_loc2_ <= 36)
         {
            _loc1_ = "fla_mcGrid" + _loc2_.toString();
            _loc3_ = new F_absGrid(_loc2_,m_mcPack[_loc1_]);
            _loc3_.addEventListener("click",onGridClick);
            m_gridVec.push(_loc3_);
            _loc2_++;
         }
      }
      
      public function refresh(param1:int, param2:int) : void
      {
         m_item = param2;
         m_grid = param1;
      }
      
      public function upItemList() : void
      {
         m_itemList = [];
         m_itemList = WeaponMaterialDataControl.getInstance().getSealItemList(178);
         updatePage(m_curPage);
         setCurGrid();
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
         var _loc3_:F_absGrid = this.getCurGrid();
         if((param1.currentTarget as F_absGrid).Icon == null)
         {
            return;
         }
         var _loc2_:PropBaseData = (param1.currentTarget as F_absGrid).Icon.absIconData as PropBaseData;
         if(_loc3_)
         {
            _loc3_.content.filters = [];
         }
         (param1.currentTarget as F_absGrid).content.filters = [m_selectFilter];
         m_curSoul = _loc2_;
         if(_loc2_.id != this.m_item)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("选择的道具不是对应的武魂封印珠");
         }
         setCurGrid();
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
               if(_loc2_.id == this.m_item)
               {
                  m_gridVec[_loc1_].content.filters = [m_selectFilter];
                  m_curSoul = _loc2_;
               }
               else
               {
                  m_gridVec[_loc1_].content.filters = null;
               }
            }
            _loc1_++;
         }
      }
      
      private function onSaveClick(param1:MouseEvent) : void
      {
         if(!m_curSoul || m_curSoul.id != this.m_item)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("请选择对应的武魂封印珠");
            return;
         }
         saveSeal();
      }
      
      private function onGetClick(param1:MouseEvent) : void
      {
         SoulControl.getInstance().openSealLotteryPanel();
         this.hide();
      }
      
      private function saveSeal() : void
      {
         Send.sendSoulRebirthSeal(SoulModel.getInstance().getCurSoulId(),m_grid);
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
         resourceName = "SoulSealSelectPanel";
         mainViewClass = "MC_SoulSelectPanel";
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

