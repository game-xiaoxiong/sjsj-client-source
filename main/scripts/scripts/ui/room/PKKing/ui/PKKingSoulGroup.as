package ui.room.PKKing.ui
{
   import control.compete.CompeteChannelDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import ui.room.PKKing.PKKingControl;
   import uiComponent.button.F_button;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class PKKingSoulGroup extends CommonSubUI
   {
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_btnVec:Vector.<F_button>;
      
      private var m_btnPre:SimpleButton;
      
      private var m_btnNext:SimpleButton;
      
      private var m_txtPage:F_label;
      
      private var m_curSoulArr:Array;
      
      private var m_curGroupIndex:int;
      
      private var m_theShineGrid:F_absGrid;
      
      private var m_currentSoulId:int;
      
      private var m_mcShine:MovieClip;
      
      private var m_selectLvlIndex:int;
      
      private var m_selectLvl:int;
      
      private var m_mcLevel:MovieClip;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_groupId:int;
      
      private var m_index:int;
      
      private var m_curPage:int = 0;
      
      private var m_totalPage:int;
      
      public function PKKingSoulGroup(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         var _loc5_:int = 0;
         var _loc7_:F_absGrid = null;
         var _loc6_:int = 0;
         var _loc4_:F_button = null;
         _loc5_ = 0;
         super(param1,param2,param3);
         m_gridVec = new Vector.<F_absGrid>();
         m_btnVec = new Vector.<F_button>();
         _loc5_ = 1;
         while(_loc5_ <= 20)
         {
            _loc7_ = new F_absGrid(_loc5_,m_content["fla_grid" + _loc5_]);
            m_gridVec.push(_loc7_);
            _loc5_++;
         }
         _loc6_ = 1;
         while(_loc6_ <= 4)
         {
            _loc4_ = new F_button(m_content["fla_btnGroup" + _loc6_]);
            m_btnVec.push(_loc4_);
            _loc6_++;
         }
         m_btnPre = m_content["fla_btnPre"];
         m_btnNext = m_content["fla_btnNext"];
         m_txtPage = new F_label(m_content["fla_txtPage"]);
         m_mcShine = m_content["fla_mcShine"];
         m_mcShine.mouseChildren = false;
         m_mcShine.mouseEnabled = false;
         m_txtPage.bold = true;
         m_mcLevel = m_content["fla_mcLevel"] as MovieClip;
         m_checkboxGroup = new F_checkBoxGroup();
         _loc5_ = 1;
         while(_loc5_ <= 2)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mcLevel["fla_checkBox" + _loc5_] as MovieClip);
            _loc5_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_selectLvlIndex = getDefaultCheckIndex();
         m_checkboxGroup.selectItem(m_selectLvlIndex);
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
      }
      
      private function getDefaultCheckIndex() : int
      {
         m_selectLvlIndex = 1;
         m_selectLvl = GameData.me.level;
         if(GameData.me.level > 50)
         {
            m_selectLvlIndex = 2;
         }
         m_checkboxGroup.selectItem(m_selectLvlIndex);
         return m_selectLvlIndex;
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(_loc2_ != m_selectLvlIndex)
         {
            if(_loc2_ == 1)
            {
               this.m_selectLvl = 50;
            }
            else
            {
               this.m_selectLvl = 100;
            }
            m_selectLvlIndex = _loc2_;
            refreshGroupData(false);
         }
      }
      
      override public function abs_addInit() : void
      {
         var _loc1_:int = 0;
         super.abs_addInit();
         m_btnNext.addEventListener("click",onNextClick);
         m_btnPre.addEventListener("click",onPreClick);
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_btnVec[_loc1_].addEventListener("click",onGroupBtnClick);
            _loc1_++;
         }
      }
      
      private function selectBtn(param1:int) : void
      {
         var _loc2_:int = 0;
         m_index = param1;
         _loc2_ = 0;
         while(_loc2_ < m_btnVec.length)
         {
            m_btnVec[_loc2_].selected = false;
            _loc2_++;
         }
         m_btnVec[param1].selected = true;
         m_curSoulArr = CompeteChannelDataControl.getInstance().getSoulArrByGroup(param1,this.m_selectLvl);
         m_totalPage = Math.ceil(m_curSoulArr.length / m_gridVec.length);
      }
      
      protected function onGroupBtnClick(param1:MouseEvent) : void
      {
         var _loc3_:F_button = param1.currentTarget as F_button;
         var _loc2_:int = m_btnVec.indexOf(_loc3_);
         selectBtn(_loc2_);
         m_curPage = 0;
         updateByGroup();
      }
      
      private function updateByGroup() : void
      {
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:PropBaseData = null;
         var _loc3_:* = 0;
         if(m_curSoulArr.length - m_curPage * m_gridVec.length > m_gridVec.length)
         {
            _loc4_ = int(m_gridVec.length);
         }
         else
         {
            _loc4_ = m_curSoulArr.length - m_curPage * m_gridVec.length;
         }
         if(m_theShineGrid)
         {
            m_theShineGrid.content.filters = [];
         }
         var _loc2_:Boolean = false;
         _loc1_ = 0;
         while(_loc1_ < _loc4_)
         {
            _loc5_ = int(m_curSoulArr[m_curPage * m_gridVec.length + _loc1_]);
            if(_loc5_ == GameData.me.soulID)
            {
               m_mcShine.visible = true;
               m_mcShine.x = m_gridVec[_loc1_].x;
               m_mcShine.y = m_gridVec[_loc1_].y;
               _loc2_ = true;
            }
            _loc6_ = GameData.g_propList.getProp(_loc5_);
            m_gridVec[_loc1_].addOrUpdateIcon(_loc6_);
            _loc1_++;
         }
         _loc3_ = _loc1_;
         while(_loc3_ < m_gridVec.length)
         {
            m_gridVec[_loc3_].removeIcon();
            _loc3_++;
         }
         if(!_loc2_)
         {
            m_mcShine.visible = false;
         }
         updatePageUI();
      }
      
      private function updatePageUI() : void
      {
         m_txtPage.text = m_curPage + 1 + "/" + m_totalPage.toString();
      }
      
      protected function onPreClick(param1:MouseEvent) : void
      {
         m_curPage = m_curPage - 1;
         if(m_curPage < 0)
         {
            m_curPage = 0;
         }
         updateByGroup();
      }
      
      protected function onNextClick(param1:MouseEvent) : void
      {
         m_curPage = m_curPage + 1;
         if(m_curPage > m_totalPage - 1)
         {
            m_curPage = m_totalPage - 1;
         }
         updateByGroup();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         this.getDefaultCheckIndex();
         refreshGroupData();
      }
      
      private function refreshGroupData(param1:Boolean = true) : void
      {
         if(param1)
         {
            m_groupId = PKKingControl.getInstance().getGroupBySoulId(GameData.me.soulID);
            if(m_groupId < 0)
            {
               m_groupId = 1;
            }
            m_index = m_groupId;
         }
         selectBtn(m_index);
         m_curPage = m_curSoulArr.indexOf(GameData.me.soulID) / m_gridVec.length;
         updateByGroup();
      }
      
      override public function abs_removeInit() : void
      {
         super.abs_removeInit();
      }
   }
}

