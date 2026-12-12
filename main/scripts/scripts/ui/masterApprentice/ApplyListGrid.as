package ui.masterApprentice
{
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.options.OptionsControl;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class ApplyListGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_btnOP:SimpleButton;
      
      private var m_btnYes:SimpleButton;
      
      private var m_btnNo:SimpleButton;
      
      private var m_txtName:F_label;
      
      private var m_txtCampName:F_label;
      
      private var m_txtType:F_label;
      
      private var m_mcHead:MovieClip;
      
      private var m_iconBitmap:ResetBitmap;
      
      private var m_vip:MovieClip;
      
      private var m_mcIsNew:MovieClip;
      
      private var m_data:MasterApprenticeApplyData;
      
      public function ApplyListGrid(param1:int, param2:MovieClip)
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
         m_txtType = new F_label(m_content["fla_txtType"]);
         m_mcHead = m_content["fla_mcHead"];
         m_mcHead.gotoAndStop(1);
         m_vip = m_content["fla_mcGp"] as MovieClip;
         m_iconBitmap = new ResetBitmap();
         m_vip.addChild(m_iconBitmap);
         m_mcIsNew = m_content["fla_mcIsNew"];
         m_mcIsNew.visible = false;
         m_btnOP = m_content["fla_btnOp"] as SimpleButton;
         this.m_btnOP.addEventListener("click",onClick);
         m_btnYes = m_content["fla_btnYes"] as SimpleButton;
         this.m_btnYes.addEventListener("click",onYesClick);
         m_btnNo = m_content["fla_btnNo"] as SimpleButton;
         this.m_btnNo.addEventListener("click",onNoClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         var _loc2_:PlayerData = new PlayerData();
         _loc2_.id = this.m_data.id;
         _loc2_.name = this.m_data.name;
         OptionsControl.getInstance().showList(5,_loc2_);
      }
      
      private function onYesClick(param1:MouseEvent) : void
      {
         MasterApprenticeSend.sendDoApply(1,this.m_data.id,this.m_data.type);
      }
      
      private function onNoClick(param1:MouseEvent) : void
      {
         MasterApprenticeSend.sendDoApply(2,this.m_data.id,this.m_data.type);
      }
      
      public function setData(param1:MasterApprenticeApplyData) : void
      {
         var _loc2_:String = null;
         m_data = param1;
         if(param1)
         {
            this.m_txtName.text = param1.name;
            this.m_txtCampName.text = param1.campName;
            this.m_mcHead.gotoAndStop(param1.sex + 1);
            m_mcIsNew.visible = param1.isNew == 1;
            m_iconBitmap.getBitmapDataByStr(GPControl.getInstance().getGPIcon(param1.gpLvl,1));
            _loc2_ = "";
            switch(param1.type - 1)
            {
               case 0:
                  _loc2_ = "收徒";
                  break;
               case 1:
                  _loc2_ = "拜师";
                  break;
               case 2:
                  _loc2_ = "解除关系";
                  break;
               default:
                  _loc2_ = "未知";
            }
            this.m_txtType.text = _loc2_;
            this.m_content.visible = true;
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

