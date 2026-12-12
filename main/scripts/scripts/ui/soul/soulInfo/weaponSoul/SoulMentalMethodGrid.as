package ui.soul.soulInfo.weaponSoul
{
   import cfg.Global;
   import data.GameData;
   import data.mentalMethod.MentalMethodData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import newFunc.mentalMethod.MentalMethodControl;
   import newFunc.mentalMethod.MentslMethodGuideControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class SoulMentalMethodGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_grid:F_absGrid;
      
      private var m_txtLvl:F_label;
      
      private var m_slot:int;
      
      private var m_data:MentalMethodData;
      
      public function SoulMentalMethodGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_slot = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_btnAdd = m_content["fla_btnAdd"] as SimpleButton;
         m_grid = new F_absGrid(1,m_content["fla_mcGrid"]);
         m_grid.buttonMode = true;
         m_txtLvl = new F_label(m_content["fla_txtLvl"]);
         m_btnAdd.addEventListener("click",onAddClick);
         m_grid.addEventListener("click",onGridClick);
      }
      
      private function onAddClick(param1:MouseEvent) : void
      {
         jump();
      }
      
      private function onGridClick(param1:MouseEvent) : void
      {
         jump();
      }
      
      private function jump() : void
      {
         var _loc1_:Boolean = true;
         if(MentslMethodGuideControl.isInGuide)
         {
            if(MentslMethodGuideControl.getInstance().curIndex == 3007 || MentslMethodGuideControl.getInstance().curIndex == 3008)
            {
               _loc1_ = false;
            }
            Global.g_LocalEvents.dispatchEvent(new GameEvent("Click_Orbment_Panel"));
         }
         if(_loc1_)
         {
            if(m_data)
            {
               MentalMethodControl.getInstance().openPanel(m_slot,1);
            }
            else
            {
               MentalMethodControl.getInstance().openPanel(m_slot,2);
            }
         }
      }
      
      public function setData(param1:MentalMethodData) : void
      {
         var _loc2_:PropBaseData = null;
         this.m_data = param1;
         if(this.m_data)
         {
            _loc2_ = GameData.g_propList.getProp(this.m_data.itemId);
            if(_loc2_)
            {
               _loc2_.quality = this.m_data.quality;
               _loc2_.mentalMethodEntryList = this.m_data.entryList;
               _loc2_.specId = this.m_data.specId;
            }
            m_grid.addOrUpdateIcon(_loc2_);
         }
         else
         {
            m_grid.addOrUpdateIcon(null);
         }
         this.m_btnAdd.visible = param1 == null;
         var _loc3_:int = MentalMethodControl.getInstance().getMentalMethodStrenthenLvlBySlot(this.m_slot,SoulModel.getInstance().curShowSoul);
         if(_loc3_ > 0)
         {
            m_txtLvl.text = "Lv" + _loc3_;
         }
         else
         {
            m_txtLvl.text = "";
         }
         if(_loc2_)
         {
            _loc2_.mentalMethodSlotLvl = _loc3_;
         }
      }
   }
}

