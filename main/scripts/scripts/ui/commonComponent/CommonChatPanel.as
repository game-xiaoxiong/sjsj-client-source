package ui.commonComponent
{
   import cfg.Global;
   import common.MaskWord;
   import control.BannedControl;
   import control.ui.ChatMessageControl;
   import data.DataChatMsg;
   import data.GameData;
   import data.RoleData;
   import data.friendData.FriendRoleData;
   import data.friendData.ReceiveChatMsgData;
   import event.ChatEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import func.barracks.godCamp.GodCampControl;
   import ui.PopUpControl;
   import ui.chat.input.ChatFaceChoose;
   import ui.messageWindow.chat.PanelDispMsg;
   import ui.messageWindow.chat.PanelInputPriMsg;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.group.F_itemGroup;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.DateManage;
   import utils.SWFUtils;
   import wx.core.UIComponent;
   
   public class CommonChatPanel extends CommonSubUI
   {
      
      public static const PANEL_TYPE_DEFAULT:int = 0;
      
      public static const PANEL_TYPE_BARRACKS:int = 1;
      
      private var m_group:F_itemGroup;
      
      private var m_outLayer:MovieClip;
      
      private var m_scroll:MovieClip;
      
      protected var m_msg:PanelDispMsg;
      
      protected var m_btnSend:F_button;
      
      protected var m_btnFace:F_button;
      
      private var m_inputFrm:MovieClip;
      
      protected var m_input:PanelInputPriMsg;
      
      protected var m_mask_word:MaskWord;
      
      protected var m_left:F_label;
      
      protected var waitQueue:Array;
      
      private var m_panelType:int;
      
      private var m_sendMode:int;
      
      protected var m_facePanel:ChatFaceChoose;
      
      private var m_destPlayer:FriendRoleData;
      
      private var m_destName:String = "";
      
      private var m_id:int;
      
      private var m_lastTime:Number = 0;
      
      public function CommonChatPanel(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      public function set panelType(param1:int) : void
      {
         m_panelType = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_group = new F_itemGroup(m_content as MovieClip);
         m_outLayer = m_content["fla_mcOutputLayer"] as MovieClip;
         m_scroll = m_content["fla_mcScroll"];
         m_scroll.visible = false;
         m_msg = new PanelDispMsg(m_outLayer,m_scroll);
         m_msg.initParams(m_outLayer.width,m_outLayer.height - 20,m_outLayer.width - 20);
         m_msg.visible = true;
         m_msg.addEventListener("link",onClickTextLink);
         m_btnFace = new F_button(m_content["fla_btnFace"]);
         m_btnSend = new F_button(m_content["fla_btnSend"]);
         this.m_btnSend.addEventListener("click",this.onSendMsgHandler);
         m_btnFace.addEventListener("click",this.onFaceHandler);
         m_inputFrm = m_content["fla_mcInput"] as MovieClip;
         this.m_input = new PanelInputPriMsg(m_inputFrm.width,m_inputFrm.height,16777215,14079702);
         SWFUtils.replaceDisplayObject(this.m_inputFrm["fla_textInput"],m_input);
         m_mask_word = new MaskWord();
         m_left = new F_label(m_content["fla_textLeft"]);
         m_left.text = "70";
         this.waitQueue = [];
         m_sendMode = 1;
         this.m_input.m_text.addEventListener("textInput",this.onCheckKeyHadler);
         this.m_input.m_text.addEventListener("change",this.onChange);
         this.m_input.m_text.addEventListener("keyDown",this.onKeyDownHandler);
         m_parentPanel.addEventListener("click",onStopMouseEvent);
      }
      
      private function onClickTextLink(param1:TextEvent) : void
      {
         dispatchEvent(param1);
      }
      
      protected function onCheckKeyHadler(param1:TextEvent) : void
      {
         if(m_sendMode == 1 && param1.text.charCodeAt(0) == 10)
         {
            param1.preventDefault();
         }
      }
      
      private function onChatPanleClick(param1:MouseEvent) : void
      {
         Global.g_Stage.focus = this.m_input.m_text;
      }
      
      private function onStopMouseEvent(param1:MouseEvent) : void
      {
         if(m_facePanel && m_facePanel.isPopUp)
         {
            PopUpControl.removePopUp(m_facePanel);
         }
         param1.stopPropagation();
      }
      
      protected function onKeyDownHandler(param1:KeyboardEvent) : void
      {
         if(m_sendMode == 1 && param1.keyCode == 13 && !param1.ctrlKey)
         {
            this.onSendMsgHandler(null);
            param1.preventDefault();
         }
         else if(m_sendMode == 2 && param1.ctrlKey && param1.keyCode == 13)
         {
            this.onSendMsgHandler(null);
            param1.preventDefault();
         }
         if(m_sendMode == 1 && param1.ctrlKey && param1.keyCode == 13)
         {
            param1.preventDefault();
         }
         if(param1.keyCode == 40)
         {
            showFacePanel();
         }
         if(param1.keyCode == 27)
         {
            hideFacePanel();
         }
         if(param1.keyCode != 27)
         {
            param1.stopPropagation();
         }
      }
      
      protected function onChatEvent(param1:ChatEvent) : void
      {
         Global.g_Stage.focus = this.m_input.m_text;
         this.m_input.addFace(param1.Parameter);
      }
      
      protected function onFaceHandler(param1:MouseEvent = null) : void
      {
         if(param1)
         {
            param1.stopPropagation();
         }
         if(!this.m_facePanel)
         {
            this.m_facePanel = new ChatFaceChoose();
            this.m_facePanel.addEventListener("chat_face",this.onChatEvent);
         }
         if(this.m_facePanel.isPopUp == false)
         {
            this.m_facePanel.x = Global.g_Stage.mouseX - m_facePanel.width;
            this.m_facePanel.y = Global.g_Stage.mouseY - m_facePanel.height;
            PopUpControl.addPopUp(this.m_facePanel);
         }
         else
         {
            PopUpControl.removePopUp(this.m_facePanel);
         }
      }
      
      private function showFacePanel() : void
      {
         if(!this.m_facePanel)
         {
            this.m_facePanel = new ChatFaceChoose();
            this.m_facePanel.addEventListener("chat_face",this.onChatEvent);
         }
         if(this.m_facePanel.isPopUp == false)
         {
            this.m_facePanel.x = Global.g_Stage.mouseX - m_facePanel.width;
            this.m_facePanel.y = Global.g_Stage.mouseY - m_facePanel.height;
            PopUpControl.addPopUp(this.m_facePanel);
         }
      }
      
      private function hideFacePanel() : void
      {
         if(this.m_facePanel && this.m_facePanel.isPopUp == true)
         {
            PopUpControl.removePopUp(this.m_facePanel);
         }
      }
      
      protected function onChange(param1:*) : void
      {
         this.m_left.text = Math.floor(70 - this.getLength()).toString();
      }
      
      protected function getLength() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this.m_input.m_text.text.length)
         {
            if(this.m_input.m_text.text.charCodeAt(_loc2_) > 255)
            {
               _loc1_ += 2;
            }
            else
            {
               _loc1_ += 1;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      private function getCurChatMsgStyle(param1:DataChatMsg) : ChatMsgStyle
      {
         var _loc2_:ChatMsgStyle = new ChatMsgStyle();
         switch(m_panelType)
         {
            case 0:
               if(param1.playerID == GameData.me.id)
               {
                  _loc2_.titleColor = "990000";
               }
               else
               {
                  _loc2_.titleColor = "0033ff";
               }
               return _loc2_;
            case 1:
               _loc2_.textWidth = m_outLayer.width - 20;
               if(param1.playerID == GameData.me.id)
               {
                  _loc2_.titleColor = "ffff00";
                  _loc2_.contentColor = "00ffe4";
                  _loc2_.filter = ColorTool.BLACK_BORDER;
               }
               else if(GodCampControl.CHAT_TITLE_ARR.indexOf(param1.playerName) != -1)
               {
                  _loc2_.titleColor = "00ff00";
                  _loc2_.contentColor = "00ff00";
                  _loc2_.filter = ColorTool.BLACK_BORDER;
               }
               else
               {
                  _loc2_.titleColor = "ffffff";
                  _loc2_.contentColor = "00ffe4";
                  _loc2_.filter = ColorTool.BLACK_BORDER;
               }
               _loc2_.haveTime = false;
               return _loc2_;
            default:
               return _loc2_;
         }
      }
      
      private function pushInfo(param1:DataChatMsg) : void
      {
         var _loc2_:ChatMsgStyle = getCurChatMsgStyle(param1);
         this.m_msg.pushInfo(param1,_loc2_);
      }
      
      protected function onSendMsgHandler(param1:MouseEvent) : void
      {
         var _loc2_:DataChatMsg = null;
         if(this.m_input.m_text.text.length == 0 || this.m_input.m_text.text == "请输入聊天内容…")
         {
            PromptControl.getInstance().autoDestroyText("发送内容不能为空");
            return;
         }
         if(this.m_input.m_text.getLineIndexOfChar(this.m_input.m_text.length - 1) > 19)
         {
            PromptControl.getInstance().autoDestroyText("消息过长，请分条发送。");
         }
         else if(this.m_input.faceNum > 5)
         {
            PromptControl.getInstance().autoDestroyText("聊天最大表情数为5");
         }
         else
         {
            BannedControl.getInstance().sendRecord(m_input.m_text.text);
            if(null != m_mask_word)
            {
               m_input.m_text.text = m_mask_word.KeyWord(m_input.m_text.text);
            }
            _loc2_ = new DataChatMsg();
            _loc2_.msgStr = m_input.m_text.text;
            _loc2_.playerName = GameData.me.name;
            _loc2_.playerID = GameData.me.id;
            this.m_input.m_text.text = "";
            this.m_left.text = "70";
            if(m_destName == "for_barracks")
            {
               sendMessageBarracks(_loc2_);
            }
            else
            {
               sendMessagePrivate(_loc2_);
            }
         }
      }
      
      public function pushMessage(param1:ReceiveChatMsgData, param2:Boolean = false) : void
      {
         var _loc3_:DataChatMsg = param1.message;
         _loc3_.playerName = param1.roleName;
         pushInfo(_loc3_);
      }
      
      public function pushChatMessage(param1:DataChatMsg) : void
      {
         pushInfo(param1);
      }
      
      public function initDestination(param1:String, param2:int) : void
      {
         var _loc3_:Array = null;
         this.m_destName = param1;
         this.m_id = param2;
         var _loc4_:FriendRoleData = GameData.g_friendList.getValue(param1) as FriendRoleData;
         if(!_loc4_)
         {
            _loc4_ = GameData.g_enemyList.getValue(param1) as FriendRoleData;
         }
         if(!_loc4_)
         {
            _loc3_ = GameData.g_playerList.values;
            for each(var _loc5_:RoleData in _loc3_)
            {
               if(_loc5_.name == param1)
               {
                  _loc4_ = new FriendRoleData(_loc5_.id,_loc5_.rid,_loc5_.classID,_loc5_.level,_loc5_.name,0,_loc5_.sex);
                  break;
               }
            }
            if(!_loc4_)
            {
               _loc4_ = new FriendRoleData();
               _loc4_.name = param1;
               _loc4_.id = param2;
            }
         }
         m_msg.setName(m_destName);
         m_destPlayer = _loc4_;
      }
      
      protected function sendMessagePrivate(param1:DataChatMsg) : void
      {
         ChatMessageControl.getInstance().sendChatMsg_Private(this.m_destName,param1);
      }
      
      protected function sendMessageBarracks(param1:DataChatMsg) : void
      {
         var _loc2_:Number = Number(DateManage.getInstance().getTime().time);
         if(_loc2_ - m_lastTime < 1000)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("你说话太快了");
            return;
         }
         m_lastTime = _loc2_;
         var _loc3_:int = GodCampControl.getInstance().godCampFuncData.myMemberData.godCampId;
         var _loc4_:String = param1.msgStr;
         ChatMessageControl.getInstance().sendChatMsg_Group(_loc3_,_loc4_);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
      
      public function setFocus() : void
      {
         m_input.setFocus();
      }
      
      public function clearMsgContainer() : void
      {
         m_msg.clearPanel();
      }
   }
}

