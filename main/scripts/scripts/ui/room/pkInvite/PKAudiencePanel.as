package ui.room.pkInvite
{
   import control.room.PKInviteControl;
   import control.room.RoomControl;
   import control.room.RoomPlayerItemData;
   import data.DataChatMsg;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.roomInvite.RoomInviteControl;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class PKAudiencePanel extends CommonSubUI
   {
      
      private var m_audienceItemVec:Vector.<AudienceItemUI>;
      
      private var m_btnInvite:SimpleButton;
      
      private var m_btnClose:SimpleButton;
      
      private var m_txtAudienceNum:TextField;
      
      private var m_enable:Boolean = false;
      
      private var m_mcAnnouce:MovieClip;
      
      private var m_btnToAudience:SimpleButton;
      
      private var m_btnToPlayer:SimpleButton;
      
      public function PKAudiencePanel(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         var _loc4_:int = 0;
         super(param1,param2,param3);
         enable(PKInviteControl.getInstance().isAudienceOpen);
         m_audienceItemVec = new Vector.<AudienceItemUI>();
         m_btnInvite = m_content["fla_btnInvite"];
         m_btnClose = m_content["fla_btnClose"];
         m_btnClose.visible = false;
         m_btnClose.addEventListener("click",onCloseClick);
         m_btnInvite.addEventListener("click",onInviteClick);
         m_txtAudienceNum = m_content["fla_txtAudienceNum"];
         m_mcAnnouce = m_content["fla_mcAnnouce"];
         m_btnToAudience = m_content["fla_btnToAudience"];
         m_btnToPlayer = m_content["fla_btnToPlayer"];
         new F_itemTip(m_btnToAudience).tipContent = "去观战";
         new F_itemTip(m_btnToPlayer).tipContent = "让我上";
         m_btnToAudience.addEventListener("click",onChangeSite);
         m_btnToPlayer.addEventListener("click",onChangeSite);
         if(m_mcAnnouce != null)
         {
            m_mcAnnouce.visible = false;
         }
         _loc4_ = 1;
         while(_loc4_ <= 10)
         {
            m_audienceItemVec.push(new AudienceItemUI(m_content["fla_audienceItem" + _loc4_],m_parentPanel,_loc4_));
            _loc4_++;
         }
      }
      
      private function onChangeSite(param1:MouseEvent) : void
      {
         switch(param1.currentTarget)
         {
            case m_btnToAudience:
               RoomControl.getInstance().changeSiteInInvite(1);
               break;
            case m_btnToPlayer:
               RoomControl.getInstance().changeSiteInInvite(0);
         }
      }
      
      private function enable(param1:Boolean) : void
      {
         m_enable = param1;
         if(param1 == false)
         {
            m_content.filters = ColorTool.FILTER_GREY_COLOR;
            m_content.mouseChildren = false;
            m_content.mouseEnabled = false;
         }
         else
         {
            m_content.filters = [];
            m_content.mouseChildren = true;
            m_content.mouseEnabled = true;
         }
      }
      
      private function updateChangeSiteBtnByRole(param1:int = 0) : void
      {
         switch(param1 - 1)
         {
            case 0:
               m_btnToAudience.visible = true;
               m_btnToPlayer.visible = false;
               break;
            case 1:
               m_btnToAudience.visible = true;
               m_btnToPlayer.visible = false;
               break;
            case 2:
               m_btnToAudience.visible = false;
               m_btnToPlayer.visible = true;
         }
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:RoomPlayerItemData = null;
         if(!m_enable)
         {
            return;
         }
         m_btnToAudience.visible = false;
         m_btnToPlayer.visible = false;
         if(RoomControl.getInstance().stateData.isAudience)
         {
            m_btnInvite.visible = false;
            m_btnClose.visible = false;
            updateChangeSiteBtnByRole(3);
         }
         else if(RoomControl.getInstance().stateData.isRoomOwner)
         {
            m_btnInvite.visible = true;
            m_btnClose.visible = false;
            updateChangeSiteBtnByRole(1);
         }
         else
         {
            updateChangeSiteBtnByRole(2);
            m_btnInvite.visible = true;
            m_btnClose.visible = false;
         }
         var _loc4_:int = int(RoomControl.getInstance().stateData.audienceArr.length);
         var _loc5_:int = RoomControl.getInstance().getMaxAudienceNum();
         m_txtAudienceNum.text = StringUtil.format("观战人员：{0}/{1}",_loc4_,_loc5_);
         var _loc2_:Array = RoomControl.getInstance().stateData.audienceArr;
         _loc3_ = 0;
         while(_loc3_ < m_audienceItemVec.length)
         {
            if(_loc3_ < _loc2_.length)
            {
               _loc1_ = RoomControl.getInstance().stateData.audienceArr[_loc3_];
            }
            else
            {
               _loc1_ = null;
            }
            m_audienceItemVec[_loc3_].resetData(_loc1_);
            _loc3_++;
         }
         if(m_mcAnnouce != null)
         {
            m_mcAnnouce.visible = false;
         }
         m_btnInvite.visible = true;
      }
      
      private function onCloseClick(param1:MouseEvent) : void
      {
         PromptControl.getInstance().debugText("关闭旁观，全都给我滚出去");
      }
      
      private function onInviteClick(param1:MouseEvent) : void
      {
         RoomInviteControl.getInstance().inviteType = 1;
         RoomInviteControl.getInstance().openPanel();
      }
      
      public function addTalk(param1:int, param2:DataChatMsg) : void
      {
         m_audienceItemVec[param1].addTalk(param2);
      }
   }
}

