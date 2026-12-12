package ui.shortcut
{
   import control.BiliBili.BiliBiliControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.RoleData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.text.F_label;
   import utils.HashMap;
   import wx.core.UIComponent;
   
   public class AudienceView extends CommonSubUI
   {
      
      private var m_txtAudienceNum:TextField;
      
      private var m_mcAudienceHolder:MovieClip;
      
      private var m_mcListItemVec:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var m_btnExit:SimpleButton;
      
      private var m_txtBiliSatus:F_label;
      
      private var m_mcE:MovieClip;
      
      private var m_mcQ:MovieClip;
      
      private var m_mcCommentUIVec:Vector.<AudienceCommentUI> = new Vector.<AudienceCommentUI>();
      
      private var m_listItemNum:int = 0;
      
      private var m_currentIsShowAudience:Boolean;
      
      private var m_isBili:Boolean;
      
      private var m_setFirstFlag:Boolean = false;
      
      private var m_currentBili:Boolean;
      
      public function AudienceView(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         updateAudienceList();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_txtAudienceNum = m_content["fla_txtAudienceNum"];
         m_mcAudienceHolder = m_content["fla_mcAudienceHolder"];
         _loc1_ = 1;
         while(_loc1_ <= 10)
         {
            m_mcListItemVec.push(m_content["fla_mcListItem" + _loc1_]);
            m_mcListItemVec[_loc1_ - 1].visible = false;
            _loc1_++;
         }
         m_btnExit = m_content["fla_btnExit"];
         m_btnExit.addEventListener("click",onExitClick);
         m_txtBiliSatus = new F_label(m_content["fla_txtBiliStatus"]);
         m_txtBiliSatus.bold = true;
         m_mcE = m_content["fla_mcE"] as MovieClip;
         m_mcQ = m_content["fla_mcQ"] as MovieClip;
         m_content.addEventListener("mouseOver",onContentOver);
         m_content.addEventListener("mouseOut",onContentOut);
         m_content.alpha = 0.4;
         _loc2_ = 1;
         while(_loc2_ <= 2)
         {
            m_mcCommentUIVec.push(new AudienceCommentUI(m_content["fla_mcComment" + _loc2_],null,_loc2_));
            _loc2_++;
         }
      }
      
      private function onContentOut(param1:MouseEvent) : void
      {
         m_content.alpha = 0.4;
      }
      
      private function onContentOver(param1:MouseEvent) : void
      {
         m_content.alpha = 1;
      }
      
      private function onExitClick(param1:MouseEvent) : void
      {
         RoomControl.getInstance().requestLeaveRoom();
      }
      
      private function updateAudienceList() : void
      {
         var _loc3_:* = 0;
         var _loc4_:HashMap = GameData.g_audienceList.map;
         m_txtAudienceNum.text = _loc4_.size().toString();
         var _loc2_:int = 0;
         for each(var _loc1_:RoleData in _loc4_.content)
         {
            if(_loc2_ >= m_mcListItemVec.length)
            {
               break;
            }
            if(m_mcAudienceHolder.visible == true)
            {
               m_mcListItemVec[_loc2_].visible = true;
            }
            m_mcListItemVec[_loc2_]["fla_txtName"].text = _loc1_.name;
            _loc2_++;
         }
         m_listItemNum = _loc2_;
         _loc3_ = _loc2_;
         while(_loc3_ < m_mcListItemVec.length)
         {
            m_mcListItemVec[_loc3_].visible = false;
            _loc3_++;
         }
         if(_loc2_ - 1 >= 0)
         {
            m_mcAudienceHolder.height = m_mcListItemVec[_loc2_ - 1].y - m_mcAudienceHolder.y + m_mcListItemVec[_loc2_ - 1].height;
         }
         else
         {
            m_mcAudienceHolder.height = 35;
         }
         updateExitBtnY();
      }
      
      private function updateExitBtnY() : void
      {
         if(m_mcAudienceHolder.visible == false)
         {
            m_btnExit.y = m_mcAudienceHolder.y;
         }
         else
         {
            m_btnExit.y = m_mcAudienceHolder.y + m_mcAudienceHolder.height;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_className = "InstanceView_AudienceList_Mc";
         m_resourceName = "InstanceView";
      }
      
      public function deverseList() : void
      {
         showOrHideList(!m_currentIsShowAudience);
      }
      
      private function showOrHideList(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         m_currentIsShowAudience = param1;
         m_mcAudienceHolder.visible = param1;
         _loc2_ = 0;
         while(_loc2_ < m_mcListItemVec.length)
         {
            if(m_listItemNum > _loc2_)
            {
               m_mcListItemVec[_loc2_].visible = param1;
            }
            _loc2_++;
         }
         m_mcQ.gotoAndPlay(2);
         updateExitBtnY();
      }
      
      private function startBili() : void
      {
         BiliBiliControl.getInstance().startBili();
         m_txtBiliSatus.text = "弹幕已开启";
         m_txtBiliSatus.textColor = 65280;
         m_isBili = true;
      }
      
      private function endBili() : void
      {
         BiliBiliControl.getInstance().endBili();
         m_txtBiliSatus.text = "开启弹幕";
         m_txtBiliSatus.textColor = 16777215;
         m_isBili = false;
      }
      
      public function setFirstBiliStatus() : void
      {
         if(GameData.me.siteType == 1)
         {
            m_btnExit.visible = true;
            updateQuickChatVisible(true);
         }
         else
         {
            m_btnExit.visible = false;
            updateQuickChatVisible(false);
         }
         if(m_setFirstFlag == false)
         {
            m_currentBili = true;
            startBili();
            if(GameData.me.siteType == 1)
            {
               showOrHideList(true);
            }
            else
            {
               showOrHideList(false);
            }
            m_setFirstFlag = true;
         }
         else if(m_currentBili)
         {
            startBili();
         }
      }
      
      private function updateQuickChatVisible(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_mcCommentUIVec.length)
         {
            m_mcCommentUIVec[_loc2_].visible = param1;
            _loc2_++;
         }
      }
      
      public function whenHide() : void
      {
         endBili();
      }
      
      public function turnBili() : void
      {
         if(m_isBili)
         {
            m_currentBili = false;
            endBili();
         }
         else
         {
            m_currentBili = true;
            startBili();
         }
         m_mcE.gotoAndPlay(2);
      }
   }
}

