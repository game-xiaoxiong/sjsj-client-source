package ui.achieve.base
{
   import cfg.*;
   import data.medal.MedalItemData;
   import data.propData.NewPropDataList;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.achieve.Send;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.*;
   import wx.collections.*;
   import wx.component.*;
   import wx.core.ISelectable;
   import wx.layout.*;
   
   public class AchieveCheckRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_mask1:MovieClip;
      
      private var m_mask2:MovieClip;
      
      private var m_name:F_label;
      
      private var m_point:F_label;
      
      private var m_get:int;
      
      private var m_got0:F_button;
      
      private var m_got1:MovieClip;
      
      private var m_grid0:F_absGrid;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_grid3:F_absGrid;
      
      private var m_grid4:F_absGrid;
      
      private var m_grids:Array;
      
      private var m_achData:MedalItemData;
      
      private var m_selected:Boolean;
      
      public function AchieveCheckRender()
      {
         super();
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new AchieveCheckRender();
      }
      
      private function initUI() : void
      {
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SJ_AchRender") as MovieClip;
         m_name = new F_label(m_achRender["fla_textName"]);
         m_point = new F_label(m_achRender["fla_textPoint"]);
         m_got0 = new F_button(m_achRender["fla_btnGot"]);
         m_got1 = m_achRender["fla_mcGot"] as MovieClip;
         m_grid0 = new F_absGrid(1,m_achRender["fla_mcIcon0"]);
         m_grid1 = new F_absGrid(2,m_achRender["fla_mcIcon1"]);
         m_grid2 = new F_absGrid(3,m_achRender["fla_mcIcon2"]);
         m_grid3 = new F_absGrid(4,m_achRender["fla_mcIcon3"]);
         m_grid4 = new F_absGrid(5,m_achRender["fla_mcIcon4"]);
         m_grids = [];
         m_grids.push(m_grid0,m_grid1,m_grid2,m_grid3,m_grid4);
         m_achRender["fla_mcMask1"].visible = false;
         m_achRender["fla_mcMask2"].visible = false;
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
         initListener();
      }
      
      private function onEnterachClickHandler(param1:MouseEvent) : void
      {
      }
      
      public function openInit() : void
      {
         initListener();
         initBackGround();
      }
      
      private function initBackGround() : void
      {
      }
      
      private function initListener() : void
      {
         m_achRender.addEventListener("mouseOver",onMouseOver);
         m_achRender.addEventListener("mouseOut",onMouseOut);
         m_got0.addEventListener("click",onGotClickHandler);
      }
      
      private function removeListener() : void
      {
         m_achRender.removeEventListener("mouseOver",onMouseOver);
         m_achRender.removeEventListener("mouseOut",onMouseOut);
         m_got0.removeEventListener("click",onGotClickHandler);
      }
      
      private function onGotClickHandler(param1:MouseEvent) : void
      {
         Send.getAchAward(m_get);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_achRender["fla_mcMask1"].visible = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_achRender["fla_mcMask1"].visible = false;
      }
      
      public function onMouseClick(param1:MouseEvent) : void
      {
         m_achRender["fla_mcMask2"].visible = true;
      }
      
      public function onOtherMouseClick(param1:LocalEvent) : void
      {
         m_achRender["fla_mcMask2"].visible = false;
      }
      
      public function updateAchInfo(param1:MedalItemData) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:PropBaseData = null;
         m_name.text = param1.name;
         m_point.text = param1.point.toString();
         m_get = param1.level;
         if(param1.state == 0)
         {
            m_got0.visible = true;
            m_got0.enabled = false;
            m_got1.visible = false;
         }
         else if(param1.state == 1)
         {
            m_got0.visible = true;
            m_got0.enabled = true;
            m_got1.visible = false;
         }
         else if(param1.state == 2)
         {
            m_got0.visible = false;
            m_got0.enabled = false;
            m_got1.visible = true;
         }
         hideGrids();
         var _loc3_:Array = [];
         _loc3_ = param1.award.split(";");
         if(_loc3_.length > 1)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc2_ = _loc3_[_loc4_].split(",");
               _loc5_ = NewPropDataList.g_propList.getProp(_loc2_[1]);
               _loc5_.curHeapNum = int(_loc2_[2]);
               if(_loc2_.length > 0)
               {
                  m_grids[_loc4_].addOrUpdateIcon(_loc5_);
                  m_grids[_loc4_].visible = true;
               }
               _loc4_++;
            }
         }
         if(param1.isSelected)
         {
            m_achRender["fla_mcMask2"].visible = true;
         }
         else
         {
            m_achRender["fla_mcMask2"].visible = false;
         }
      }
      
      public function hideGrids() : void
      {
         m_grid0.visible = false;
         m_grid1.visible = false;
         m_grid2.visible = false;
         m_grid3.visible = false;
         m_grid4.visible = false;
      }
      
      override public function get data() : Object
      {
         return m_achData;
      }
      
      override public function set data(param1:Object) : void
      {
         m_achData = param1 as MedalItemData;
         updateAchInfo(m_achData);
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_achRender)
         {
            return;
         }
         measuredHeight = m_achRender.height + 2;
         measuredWidth = m_achRender.width;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(!param1)
         {
            destroy();
         }
      }
      
      public function get selected() : Boolean
      {
         return m_selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_selected = param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListener();
      }
   }
}

