package ui.social
{
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import data.PlayerData;
   import data.friendData.FriendRoleData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.chat.Send;
   import ui.masterApprentice.MasterApprenticeApplyData;
   import ui.masterApprentice.MasterApprenticeSend;
   import ui.options.OptionsControl;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class FriendApplyListGrid extends UIComponent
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
      
      private var m_data:FriendRoleData;
      
      private var m_applyData:MasterApprenticeApplyData;
      
      public function FriendApplyListGrid(param1:int, param2:MovieClip)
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
         if(this.m_data)
         {
            _loc2_.id = this.m_data.id;
            _loc2_.name = this.m_data.name;
         }
         else if(this.m_applyData)
         {
            _loc2_.id = this.m_applyData.id;
            _loc2_.name = this.m_applyData.name;
         }
         OptionsControl.getInstance().showList(3,_loc2_);
      }
      
      private function onYesClick(param1:MouseEvent) : void
      {
         if(this.m_data)
         {
            Send.respAddFriend(m_data.id,true);
         }
         else if(this.m_applyData)
         {
            MasterApprenticeSend.sendHandlerRelationApply(1,this.m_applyData.id,this.m_applyData.type,this.m_applyData.op_type);
         }
      }
      
      private function onNoClick(param1:MouseEvent) : void
      {
         if(this.m_data)
         {
            Send.respAddFriend(m_data.id,false);
         }
         else if(this.m_applyData)
         {
            MasterApprenticeSend.sendHandlerRelationApply(2,this.m_applyData.id,this.m_applyData.type,this.m_applyData.op_type);
         }
      }
      
      public function setData(param1:FriendRoleData) : void
      {
         var _loc2_:String = null;
         m_data = param1;
         this.m_applyData = null;
         if(param1)
         {
            this.m_txtName.text = param1.name;
            this.m_txtCampName.text = param1.campName;
            this.m_mcHead.gotoAndStop(param1.sex + 1);
            m_iconBitmap.getBitmapDataByStr(GPControl.getInstance().getGPIcon(param1.VIPWeight,1));
            _loc2_ = "添加好友";
            this.m_txtType.text = _loc2_;
            this.m_content.visible = true;
         }
         else
         {
            this.m_content.visible = false;
         }
      }
      
      public function setApplyData(param1:MasterApprenticeApplyData) : void
      {
         var _loc2_:String = null;
         this.m_data = null;
         this.m_applyData = param1;
         if(param1)
         {
            this.m_txtName.text = param1.name;
            this.m_txtCampName.text = param1.campName;
            this.m_mcHead.gotoAndStop(param1.sex + 1);
            m_iconBitmap.getBitmapDataByStr(GPControl.getInstance().getGPIcon(param1.gpLvl,1));
            _loc2_ = "申请";
            if(param1.op_type == 2)
            {
               _loc2_ = "解除";
            }
            switch(param1.type - 3)
            {
               case 0:
                  _loc2_ += "恋人";
                  break;
               case 1:
                  _loc2_ += "挚友";
                  break;
               case 2:
                  _loc2_ += "结拜";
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

