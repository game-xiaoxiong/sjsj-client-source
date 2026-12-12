package func.kingdom.ui.building.camp
{
   import control.data.DataBackpackControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulSlotXmlData;
   import event.LocalEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import wx.core.UIComponent;
   
   public class SoulBackPack extends CommonSubUI
   {
      
      private var m_selectFilter:GlowFilter;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_curPage:int = 1;
      
      private var m_checkCallback:Function;
      
      private var m_curSoul:PropBaseData;
      
      private var m_itemList:Array;
      
      public function SoulBackPack(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      public function set checkCallback(param1:Function) : void
      {
         m_checkCallback = param1;
      }
      
      public function set curSoul(param1:PropBaseData) : void
      {
         m_curSoul = param1;
      }
      
      public function get curSoul() : PropBaseData
      {
         return m_curSoul;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initGrids();
         m_selectFilter = new GlowFilter(16711680,1,10,10,3);
         m_btnPrePage = m_content["fla_btnPrePage"];
         m_btnNextPage = m_content["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = m_content["fla_textPageNum"];
         upItemList();
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         updateBy_Level_Page(m_curPage - 1);
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         updateBy_Level_Page(m_curPage + 1);
      }
      
      private function updateBy_Level_Page(param1:int) : void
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
               if(m_checkCallback != null && !m_checkCallback(_loc5_))
               {
                  _loc7_.enabled = false;
                  _loc7_.buttonMode = false;
               }
               else
               {
                  _loc7_.buttonMode = true;
                  if(_loc5_ == m_curSoul)
                  {
                     _loc7_.content.filters = [m_selectFilter];
                  }
                  else
                  {
                     _loc7_.enabled = true;
                  }
               }
            }
            _loc4_++;
         }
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
         var _loc2_:PropBaseData = (param1.currentTarget as F_absGrid).Icon.absIconData as PropBaseData;
         if(m_checkCallback == null || m_checkCallback(_loc2_))
         {
            if(_loc4_)
            {
               _loc4_.content.filters = [];
            }
            (param1.currentTarget as F_absGrid).content.filters = [m_selectFilter];
            m_curSoul = _loc2_;
         }
         if(_loc2_.lockState == 2)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("该武魂被嵌入到禁武魂身上了");
            return;
         }
         if(_loc2_.lockState3 == 1)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("该武魂被在搜寻中");
            return;
         }
         if(_loc2_.practiceLock == 1)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("该武魂还处于修行锁定状态中");
            return;
         }
         if(_loc2_.stagePayOver)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("月花花武魂已过期");
            return;
         }
         if(_loc2_.lockState2 > 0)
         {
            switch(int(m_curSoul.lockState2) - 1)
            {
               case 0:
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("该武魂正在训练中");
                  break;
               case 10:
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("该武魂正驻守在城墙里");
            }
            return;
         }
         var _loc3_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc2_.itemId);
         if(_loc3_.isGPSoul)
         {
            if(!(GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3))
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("非GP无法使用GP武魂");
               return;
            }
         }
         m_parentPanel.dispatchEvent(new LocalEvent("SoulClick",_loc2_));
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
            _loc3_ = new F_absGrid(_loc2_,m_content[_loc1_]);
            _loc3_.addEventListener("click",onGridClick);
            m_gridVec.push(_loc3_);
            _loc2_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      public function upItemList() : void
      {
         var _loc2_:PropBaseData = null;
         m_itemList = [];
         var _loc3_:Dictionary = DataBackpackControl.getInstance().dic;
         for each(var _loc1_:String in _loc3_)
         {
            _loc2_ = GameData.g_goodsList.getItem(_loc1_);
            if(_loc2_)
            {
               if(_loc2_.ItemKind1 == 1 && _loc2_.ItemKind2 == 16)
               {
                  this.m_itemList.push(_loc2_);
               }
            }
         }
         updateBy_Level_Page(m_curPage);
      }
   }
}

