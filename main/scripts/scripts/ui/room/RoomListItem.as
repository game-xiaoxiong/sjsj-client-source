package ui.room
{
   import control.compete.CompeteChannelDataControl;
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.StringUtil;
   
   public class RoomListItem extends EventDispatcher
   {
      
      private var m_content:MovieClip;
      
      private var m_btnRoomItem:F_button;
      
      private var m_txtRoomId:F_label;
      
      private var m_txtRoomName:F_label;
      
      private var m_textMemberNum:F_label;
      
      private var m_mcHasPassword:MovieClip;
      
      private var m_txtRoomType:F_label;
      
      private var m_item:RoomItem;
      
      private var m_itemType:int;
      
      private var m_mcCanLook:MovieClip;
      
      private var m_mcHot:ResetBitmap;
      
      private var m_mcRoomType:MovieClip;
      
      private var m_mcBtnDisable:MovieClip;
      
      private var m_enabled:Boolean = true;
      
      private var m_txtArenaName:F_label;
      
      private var m_itemTip:F_itemTip;
      
      private var m_roomVeteranReturn:MovieClip;
      
      public function RoomListItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         this.m_itemType = param2;
         initName();
         initListener();
         this.enable = false;
      }
      
      private function updateCanLookStatus(param1:Boolean) : void
      {
         if(m_mcCanLook == null)
         {
            return;
         }
         m_mcCanLook.visible = param1;
      }
      
      public function set enable(param1:Boolean) : void
      {
         if(m_enabled == param1)
         {
            return;
         }
         m_enabled = param1;
         if(param1)
         {
            this.m_content.filters = null;
            m_txtRoomName.visible = true;
            m_textMemberNum.visible = true;
            if(this.m_itemType == 1)
            {
               this.m_txtRoomType.visible = true;
               this.m_txtRoomId.visible = false;
               this.m_btnRoomItem.enabled = true;
            }
            else if(this.m_itemType == 2)
            {
               m_mcRoomType.visible = true;
               this.m_btnRoomItem.visible = true;
               m_mcBtnDisable.visible = false;
            }
            else if(this.m_itemType == 3)
            {
               this.m_btnRoomItem.visible = true;
               m_mcBtnDisable.visible = false;
               m_txtRoomType.visible = true;
            }
            else if(this.m_itemType == 12)
            {
               this.m_btnRoomItem.visible = true;
               m_mcBtnDisable.visible = false;
            }
         }
         else
         {
            if(m_roomVeteranReturn)
            {
               m_roomVeteranReturn.visible = false;
            }
            updateCanLookStatus(false);
            m_txtRoomName.visible = false;
            this.m_mcHasPassword.visible = false;
            m_textMemberNum.visible = false;
            if(this.m_itemType == 1)
            {
               this.m_txtRoomType.visible = false;
               this.m_txtRoomId.visible = false;
               this.m_btnRoomItem.enabled = false;
            }
            else if(this.m_itemType == 2)
            {
               m_mcRoomType.visible = false;
               this.m_btnRoomItem.visible = false;
               m_mcBtnDisable.visible = true;
            }
            else if(this.m_itemType == 3)
            {
               this.m_btnRoomItem.visible = false;
               m_mcBtnDisable.visible = true;
               m_txtRoomType.visible = false;
            }
            else if(this.m_itemType == 12)
            {
               this.m_btnRoomItem.visible = false;
               m_mcBtnDisable.visible = true;
               m_txtArenaName.text = "";
            }
            m_itemTip.tipContent = "";
            hideHot();
         }
      }
      
      private function showHot() : void
      {
         if(m_mcHot == null)
         {
            m_mcHot = new ResetBitmap("PkNewRoom_Hot");
         }
         this.m_content.addChild(m_mcHot);
      }
      
      private function hideHot() : void
      {
         if(m_mcHot && m_mcHot.parent)
         {
            m_mcHot.parent.removeChild(m_mcHot);
         }
      }
      
      public function setData(param1:RoomItem) : void
      {
         m_item = param1;
         if(!m_item)
         {
            this.enable = false;
            return;
         }
         var _loc5_:String = param1.ownerName;
         var _loc4_:int = param1.audienceNum;
         var _loc2_:int = param1.maxAudienceNum;
         if(m_roomVeteranReturn)
         {
            if(param1.roomVeteranReturn == 1)
            {
               m_roomVeteranReturn.visible = true;
            }
            else
            {
               m_roomVeteranReturn.visible = false;
            }
         }
         this.enable = true;
         m_itemTip.tipContent = "";
         hideHot();
         updateCanLookStatus(false);
         var _loc3_:String = "";
         m_itemTip.tipContent = StringUtil.format("房主：{0}",_loc5_);
         if(RoomControl.getInstance().stateData.panelType == 1 && this.m_itemType == 1)
         {
            if(param1.roomState != 0)
            {
               _loc3_ = "远航中";
            }
            else
            {
               _loc3_ = "等待中";
            }
            this.m_txtRoomId.text = param1.serialNumber.toString();
            m_txtRoomName.text = param1.roomName;
            this.m_txtRoomType.text = _loc3_;
            this.m_mcHasPassword.visible = param1.hasPassword;
            m_textMemberNum.text = param1.curCount + "/" + param1.maxCount;
         }
         else if(RoomControl.getInstance().stateData.panelType == 3 && this.m_itemType == 2)
         {
            m_txtRoomName.text = param1.roomName;
            m_textMemberNum.text = param1.curCount + "/" + param1.maxCount;
            this.m_mcHasPassword.visible = param1.hasPassword;
         }
         else if(RoomControl.getInstance().stateData.panelType == 8 && this.m_itemType == 2)
         {
            m_txtRoomName.text = param1.roomName;
            m_textMemberNum.text = param1.curCount + "/" + param1.maxCount;
            this.m_mcHasPassword.visible = param1.hasPassword;
         }
         else if(RoomControl.getInstance().stateData.panelType == 9 && this.m_itemType == 2)
         {
            m_txtRoomName.text = param1.roomName;
            m_textMemberNum.text = param1.curCount + "/" + param1.maxCount;
            this.m_mcHasPassword.visible = param1.hasPassword;
         }
         else if(RoomControl.getInstance().stateData.panelType == 10 && this.m_itemType == 2)
         {
            m_txtRoomName.text = param1.roomName;
            m_textMemberNum.text = param1.curCount + "/" + param1.maxCount;
            this.m_mcHasPassword.visible = param1.hasPassword;
            if(param1.curCount == param1.maxCount)
            {
               updateCanLookStatus(true);
            }
            else
            {
               updateCanLookStatus(false);
            }
            if(_loc4_ >= 5)
            {
               showHot();
            }
            else
            {
               hideHot();
            }
            m_itemTip.tipContent = StringUtil.format("房主：{0}\n观战人数：{1}/{2}",_loc5_,_loc4_,_loc2_);
         }
         else if(RoomControl.getInstance().stateData.panelType == 11 && this.m_itemType == 2)
         {
            switch(RoomControl.getInstance().checkRoomType(param1.type) - 3)
            {
               case 0:
                  m_mcRoomType.gotoAndStop(1);
                  break;
               case 5:
                  m_mcRoomType.gotoAndStop(2);
                  break;
               case 6:
                  m_mcRoomType.gotoAndStop(3);
                  break;
               case 7:
                  m_mcRoomType.gotoAndStop(1);
            }
            m_txtRoomName.text = param1.roomName;
            m_textMemberNum.text = param1.curCount + "/" + param1.maxCount;
            this.m_mcHasPassword.visible = param1.hasPassword;
         }
         else if(RoomControl.getInstance().checkCurrentType() == 5 && this.m_itemType == 3)
         {
            if(param1.roomState != 0)
            {
               _loc3_ = "远航中";
            }
            else
            {
               _loc3_ = "等待中";
            }
            m_txtRoomType.text = _loc3_;
            m_txtRoomName.text = param1.roomName;
            m_textMemberNum.text = param1.curCount + "/" + param1.maxCount;
            this.m_mcHasPassword.visible = param1.hasPassword;
         }
         else if(RoomControl.getInstance().checkCurrentType() == 12)
         {
            m_txtRoomName.text = param1.roomName;
            m_textMemberNum.text = param1.curCount + param1.audienceNum + "/" + (param1.maxCount + param1.maxAudienceNum);
            m_txtArenaName.text = "擂主：" + param1.ownerName;
         }
         else
         {
            if(param1.roomState != 0)
            {
               _loc3_ = "远航中";
            }
            else
            {
               _loc3_ = "等待中";
            }
            m_txtRoomType.text = _loc3_;
            m_txtRoomName.text = param1.roomName;
            m_textMemberNum.text = param1.curCount + "/" + param1.maxCount;
            this.m_mcHasPassword.visible = param1.hasPassword;
         }
      }
      
      private function initListener() : void
      {
         this.m_btnRoomItem.addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(m_item == null)
         {
            return;
         }
         if(m_item.roomState < 0)
         {
            _loc2_ = RoomControl.getInstance().stateData.roomType;
            if(CompeteChannelDataControl.getInstance().checkCanEnter(_loc2_))
            {
               RoomControl.getInstance().showCreateRoom();
            }
            else
            {
               PromptControl.getInstance().autoDestroyText(CompeteChannelDataControl.getInstance().getChannelInfo(_loc2_));
            }
         }
         else
         {
            this.dispatchEvent(new RoomEvent("CLICK_ROOM",this.m_item));
         }
      }
      
      private function initName() : void
      {
         m_roomVeteranReturn = m_content["fla_roomVeteranReturn"];
         if(m_roomVeteranReturn)
         {
            m_roomVeteranReturn.visible = false;
         }
         m_btnRoomItem = new F_button(m_content["fla_btnRoomItem"] as SimpleButton);
         m_txtRoomName = new F_label(m_content["fla_txtRoomName"] as TextField);
         m_mcHasPassword = m_content["fla_mcHasPassword"] as MovieClip;
         m_textMemberNum = new F_label(m_content["fla_textMemberNum"] as TextField);
         m_mcCanLook = m_content["fla_mcCanLook"];
         if(m_mcCanLook)
         {
            m_mcCanLook.visible = false;
            m_mcCanLook.gotoAndStop(1);
         }
         if(this.m_itemType == 1)
         {
            m_txtRoomId = new F_label(m_content["fla_txtRoomId"] as TextField);
            m_txtRoomType = new F_label(m_content["fla_txtRoomType"] as TextField);
            m_txtRoomId.visible = false;
         }
         else if(this.m_itemType == 2)
         {
            m_mcRoomType = m_content["fla_mcRoomType"] as MovieClip;
            m_mcRoomType.mouseEnabled = false;
            m_mcRoomType.mouseChildren = false;
            m_mcRoomType.gotoAndStop(1);
            m_mcBtnDisable = m_content["fla_mcBtnDisable"] as MovieClip;
         }
         else if(this.m_itemType == 3)
         {
            m_mcBtnDisable = m_content["fla_mcBtnDisable"] as MovieClip;
            m_txtRoomType = new F_label(m_content["fla_txtRoomType"] as TextField);
         }
         else if(this.m_itemType == 12)
         {
            m_txtArenaName = new F_label(m_content["fla_textOwnerName"] as TextField);
            m_mcBtnDisable = m_content["fla_mcBtnDisable"] as MovieClip;
         }
         m_itemTip = new F_itemTip(m_content);
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

