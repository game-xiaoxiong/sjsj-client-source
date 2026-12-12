package ui.masterApprentice
{
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.options.OptionsControl;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class ApprenticeListGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_btnOP:SimpleButton;
      
      private var m_btnDo:SimpleButton;
      
      private var m_txtName:F_label;
      
      private var m_txtCampName:F_label;
      
      private var m_mcHead:MovieClip;
      
      private var m_iconBitmap:ResetBitmap;
      
      private var m_vip:MovieClip;
      
      private var m_mcIsNew:MovieClip;
      
      private var m_data:MasterApprenticeData;
      
      public function ApprenticeListGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_txtCampName = new F_label(m_content["fla_txtCampName"]);
         m_mcHead = m_content["fla_mcHead"];
         m_mcHead.gotoAndStop(1);
         m_vip = m_content["fla_mcGp"] as MovieClip;
         m_iconBitmap = new ResetBitmap();
         m_vip.addChild(m_iconBitmap);
         m_mcIsNew = m_content["fla_mcIsNew"];
         m_mcIsNew.visible = false;
         m_btnOP = m_content["fla_btnOp"] as SimpleButton;
         this.m_btnOP.addEventListener("click",onClick);
         m_btnDo = m_content["fla_btnDo"] as SimpleButton;
         this.m_btnDo.addEventListener("click",onDoClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         var _loc2_:PlayerData = new PlayerData();
         _loc2_.id = this.m_data.id;
         _loc2_.name = this.m_data.name;
         OptionsControl.getInstance().showList(5,_loc2_);
      }
      
      private function onDoClick(param1:MouseEvent) : void
      {
         var _loc2_:int = MasterApprenticeControl.getInstance().identity;
         if(_loc2_ == 1)
         {
            PromptControl.getInstance().autoDestroyText("当前还未出师");
            return;
         }
         if(_loc2_ == 2)
         {
            PromptControl.getInstance().autoDestroyText("当前已收徒");
            return;
         }
         MasterApprenticeSend.sendApply(1,this.m_data.id);
      }
      
      public function setData(param1:MasterApprenticeData) : void
      {
         m_data = param1;
         if(param1)
         {
            this.m_txtName.text = param1.name;
            this.m_txtCampName.text = param1.campName;
            this.m_mcHead.gotoAndStop(param1.sex + 1);
            m_mcIsNew.visible = param1.isNew == 1;
            m_iconBitmap.getBitmapDataByStr(GPControl.getInstance().getGPIcon(param1.gpLvl,1));
            this.m_content.visible = true;
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

