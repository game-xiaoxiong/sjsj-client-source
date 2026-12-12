package ui.masterApprentice
{
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.options.OptionsControl;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class MasterApprenticeGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_btnOP:SimpleButton;
      
      private var m_txtName:F_label;
      
      private var m_mcRole:MovieClip;
      
      private var m_mcBg:MovieClip;
      
      private var m_mcHead:MovieClip;
      
      private var m_mcFinish:MovieClip;
      
      private var m_mcIsNew:MovieClip;
      
      private var m_data:MasterApprenticeData;
      
      public function MasterApprenticeGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_mcBg = m_content["fla_mcBg"];
         m_mcBg.gotoAndStop(1);
         m_mcRole = m_content["fla_mcRole"];
         m_txtName = new F_label(m_mcRole["fla_txtName"]);
         m_mcHead = m_mcRole["fla_mcHead"];
         m_mcHead.gotoAndStop(1);
         m_mcFinish = m_mcRole["fla_mcFinish"];
         m_mcFinish.gotoAndStop(1);
         m_mcIsNew = m_mcRole["fla_mcIsNew"];
         m_mcIsNew.visible = false;
         m_btnOP = m_mcRole["fla_btnShow"] as SimpleButton;
         this.m_btnOP.addEventListener("click",onClick);
         this.m_mcBg.gotoAndStop(1);
         this.m_mcRole.visible = false;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         var _loc2_:PlayerData = new PlayerData();
         _loc2_.id = this.m_data.id;
         _loc2_.name = this.m_data.name;
         OptionsControl.getInstance().showList(5,_loc2_);
      }
      
      public function setData(param1:MasterApprenticeData) : void
      {
         m_data = param1;
         if(param1)
         {
            this.m_txtName.text = param1.name;
            this.m_mcFinish.gotoAndStop(param1.status + 1);
            this.m_mcHead.gotoAndStop(param1.sex + 1);
            this.m_mcBg.gotoAndStop(2);
            this.m_mcIsNew.visible = param1.isNew == 1;
            this.m_mcRole.visible = true;
         }
         else
         {
            this.m_mcBg.gotoAndStop(1);
            this.m_mcRole.visible = false;
         }
      }
   }
}

