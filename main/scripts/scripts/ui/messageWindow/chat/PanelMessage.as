package ui.messageWindow.chat
{
   import cfg.Global;
   import common.MaskWord;
   import control.BannedControl;
   import control.gp.GPControl;
   import control.prompt.PromptWindowControl;
   import control.ui.ChatMessageControl;
   import data.DataChatMsg;
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import data.RoleData;
   import data.friendData.FriendRoleData;
   import data.friendData.ReceiveChatMsgData;
   import event.ChatEvent;
   import event.LocalEvent;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import func.barracks.invite.BarracksInviteModule;
   import net.protocol.chat.Send;
   import render.role.PlayerFashion;
   import risk.chat.RiskChatRequest;
   import ui.PopUpControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.base.XyFilterButton;
   import ui.base.XyTextButton;
   import ui.chat.input.ChatFaceChoose;
   import ui.commonComponent.ChatMsgStyle;
   import ui.mainUI.MainUIContorl;
   import ui.masterApprentice.MasterApprenticeSend;
   import ui.otherPlayerInfo.OtherPlayerInfoControl;
   import ui.prompt.PromptControl;
   import ui.skin.MinimizeButtonSkin;
   import uiComponent.button.F_button;
   import uiComponent.checkBox.CheckBoxProxy;
   import uiComponent.group.F_itemGroup;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.SWFUtils;
   import utils.SharedUtil;
   import wx.component.GraphicButton;
   
   public class PanelMessage extends F_window
   {
      
      public static var sendMode:int = 1;
      
      protected var m_destName:String = "";
      
      protected var m_face:Bitmap;
      
      protected var m_sex:int;
      
      protected var m_id:int;
      
      protected var m_bubble:BubbleOutput;
      
      protected var m_input:PanelInputPriMsg;
      
      protected var m_faceBtn:XyFilterButton;
      
      protected var m_facePanel:ChatFaceChoose;
      
      protected var m_submitBtn:XyTextButton;
      
      protected var m_sendMode:PanelSendWayMode;
      
      protected var waitQueue:Array = [];
      
      protected var minimizeBtn:GraphicButton;
      
      protected var m_mask_word:MaskWord;
      
      protected var m_close:F_button;
      
      protected var m_bg:MovieClip;
      
      protected var m_faceBtn2:SimpleButton;
      
      private var m_emojiBtn:SimpleButton;
      
      protected var m_send:F_button;
      
      protected var m_name:F_label;
      
      protected var m_lin:F_label;
      
      protected var m_inputFrm:MovieClip;
      
      protected var m_out:MovieClip;
      
      protected var m_set:F_button;
      
      protected var m_checkBox:CheckBoxProxy;
      
      private var m_pendingCheckBoxState:Boolean;
      
      protected var m_left:F_label;
      
      protected var m_playerHold:MovieClip;
      
      protected var m_player:PlayerFashion;
      
      protected var m_playerhead:MovieClip;
      
      protected var m_group:F_itemGroup;
      
      protected var m_outLayer:MovieClip;
      
      protected var m_scroll:MovieClip;
      
      protected var m_msg:PanelDispMsg;
      
      protected var m_player2:PlayerFashion;
      
      private var m_add:F_button;
      
      private var m_get:F_button;
      
      private var m_playerhead2:MovieClip;
      
      private var m_play:PlayerData;
      
      protected var m_local2:FriendRoleData;
      
      protected var m_mcGPRightAdvertise:MovieClip;
      
      public function PanelMessage()
      {
         super();
         this.initData();
         initUI();
      }
      
      protected function initOtherUI() : void
      {
         m_player = new PlayerFashion();
         m_play = new PlayerData();
         m_player2 = new PlayerFashion();
         m_playerhead.addChild(m_player);
         m_player.reset(GameData.me);
         m_playerhead2 = m_mainView["fla_mcPlayer"]["fla_mcPlayerHeadHolder2"] as MovieClip;
         m_add = new F_button(m_mainView["fla_mcPlayer"]["fla_btnAdd"]);
         m_get = new F_button(m_mainView["fla_mcPlayer"]["fla_btnInfo"]);
         m_name = new F_label(m_mainView["fla_textNic"]);
         m_lin = new F_label(m_mainView["fla_textLin"]);
      }
      
      protected function initUI() : void
      {
         if(!m_mainView)
         {
            m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_chatPanel") as MovieClip;
         }
         m_close = new F_button(m_mainView["fla_btnClose"]);
         m_send = new F_button(m_mainView["fla_btnSend"]);
         m_set = new F_button(m_mainView["fla_btnSet"]);
         m_checkBox = new CheckBoxProxy(m_mainView["fla_checkBox"] as MovieClip);
         m_checkBox.select = false;
         m_out = m_mainView["fla_mcItmGrp"] as MovieClip;
         m_left = new F_label(m_mainView["fla_textLeft"]);
         m_inputFrm = m_mainView["fla_mcInput"] as MovieClip;
         m_playerHold = m_mainView["fla_mcPlayerHead"] as MovieClip;
         m_playerhead = m_mainView["fla_mcPlayerHeadHolder"] as MovieClip;
         m_group = new F_itemGroup(m_mainView["fla_mcItmGrp"]);
         m_outLayer = m_mainView["fla_mcItmGrp"]["fla_mcOutputLayer"] as MovieClip;
         m_scroll = m_mainView["fla_mcItmGrp"]["fla_mcScroll"];
         m_faceBtn2 = m_mainView["fla_btnFace"] as SimpleButton;
         m_emojiBtn = m_mainView["fla_btnEmoji"] as SimpleButton;
         m_mcGPRightAdvertise = m_mainView["fla_mcGPRightAdvertise"] as MovieClip;
         m_mcGPRightAdvertise.buttonMode = true;
         m_scroll.visible = false;
         m_left.text = "70";
         m_group.setEdge(1,false);
         m_msg = new PanelDispMsg(m_outLayer,m_scroll);
         m_msg.visible = true;
         this.m_bubble = new BubbleOutput();
         this.m_bubble.x = 7;
         this.m_bubble.y = 4;
         this.m_input = new PanelInputPriMsg(m_inputFrm.width,m_inputFrm.height);
         SWFUtils.replaceDisplayObject(this.m_inputFrm["fla_textInput"],m_input);
         addChild(m_mainView);
         this.m_sendMode = new PanelSendWayMode();
         Global.g_LocalEvents.addEventListener("RECEIVE_BASIC_INFO",onPlayerDataChanged);
         m_close.addDisObjectEventListener("click",onCloseBtnClick);
         this.m_input.m_text.addEventListener("textInput",this.onCheckKeyHadler);
         this.m_input.m_text.addEventListener("change",this.onChange);
         this.m_input.m_text.addEventListener("keyDown",this.onKeyDownHandler);
         this.m_set.addDisObjectEventListener("click",this.onSetHandler);
         this.m_checkBox.addEventListener("click",this.onChangeSendWay);
         this.m_send.addEventListener("click",this.onSendMsgHandler);
         m_faceBtn2.addEventListener("mouseDown",this.onFaceHandler);
         m_emojiBtn.addEventListener("mouseDown",this.onEmojiHandler);
         m_mcGPRightAdvertise.addEventListener("click",onOpenGPAdvertise);
         initOtherUI();
      }
      
      protected function onAdd(param1:MouseEvent) : void
      {
         Send.findFriendByName(this.m_destName);
      }
      
      protected function onGet(param1:MouseEvent) : void
      {
         var _loc2_:IroleData = new PlayerData();
         _loc2_.id = m_id;
         OtherPlayerInfoControl.getInstance().showPlayerInfo(_loc2_);
      }
      
      protected function onSetHandler(param1:MouseEvent) : void
      {
      }
      
      public function get roleId() : int
      {
         return this.m_id;
      }
      
      protected function onPlayerDataChanged(param1:LocalEvent) : void
      {
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:Array = [];
         var _loc3_:Array = [];
         _loc3_ = param1.Parameter;
         var _loc5_:String = _loc3_[0];
         if(_loc5_ != this.m_destName)
         {
            return;
         }
         _loc4_ = _loc3_[1];
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            m_play.updateAttr(_loc4_[_loc6_][0],_loc4_[_loc6_][1]);
            _loc6_++;
         }
         m_player2.reset(m_play);
      }
      
      override protected function createChildren() : void
      {
         if(!m_mainView)
         {
            m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_chatPanel") as MovieClip;
         }
         super.createChildren();
         this.minimizeBtn = new GraphicButton();
         this.minimizeBtn.skin = MinimizeButtonSkin;
         this.minimizeBtn.visible = true;
         this.minimizeBtn.buttonMode = true;
         this.minimizeBtn.x = 438;
         this.minimizeBtn.y = 13;
         this.minimizeBtn.addEventListener("click",this.onMinimizeHandler);
         addChild(this.minimizeBtn);
         this.m_sendMode = new PanelSendWayMode();
      }
      
      protected function onMinimizeHandler(param1:MouseEvent) : void
      {
         var _loc2_:Array = [];
         ChatMessageControl.getInstance().minimizeWindow(this.m_destName,this.m_id);
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
      }
      
      protected function initData() : void
      {
         m_mask_word = new MaskWord();
         addEventListener("mouseDown",this.onClickHandler);
         Global.g_Stage.addEventListener("mouseDown",this.onClickHandler);
      }
      
      public function init(param1:String, param2:int) : void
      {
         var _loc4_:Array = null;
         this.m_destName = param1;
         this.m_id = param2;
         this.m_checkBox.select = ChatMessageControl.getInstance().getDMsclosedState(this.m_id);
         this.requestDMsclosedMenu();
         var _loc3_:FriendRoleData = GameData.g_friendList.getValue(param1) as FriendRoleData;
         if(!_loc3_)
         {
            _loc3_ = GameData.g_enemyList.getValue(param1) as FriendRoleData;
         }
         if(!_loc3_)
         {
            _loc4_ = GameData.g_playerList.values;
            for each(var _loc5_:RoleData in _loc4_)
            {
               if(_loc5_.name == param1)
               {
                  _loc3_ = new FriendRoleData(_loc5_.id,_loc5_.rid,_loc5_.classID,_loc5_.level,_loc5_.name,0,_loc5_.sex);
                  break;
               }
            }
            if(!_loc3_)
            {
               _loc3_ = new FriendRoleData();
               _loc3_.name = param1;
               _loc3_.id = param2;
            }
         }
         m_msg.setName(m_destName);
         this.initUIByGetData(_loc3_);
         m_local2 = _loc3_;
         initOther();
      }
      
      protected function initOther() : void
      {
         m_play.name = m_destName;
         m_play.id = m_local2.id;
         m_playerhead2.addChild(m_player2);
         this.m_sex = m_local2.sex;
         m_name.text = m_destName;
         if(m_local2.notes != "")
         {
            m_name.text = m_local2.notes;
         }
         if(m_local2.line > 0)
         {
            m_lin.text = m_local2.line + "线    ";
         }
         else
         {
            m_lin.text = "";
         }
         m_add.addDisObjectEventListener("click",onAdd);
         m_get.addDisObjectEventListener("click",onGet);
      }
      
      public function resetPlayerData(param1:FriendRoleData) : void
      {
         if(param1.name != this.m_destName)
         {
            return;
         }
      }
      
      protected function initUIByGetData(param1:FriendRoleData) : void
      {
         var _loc2_:FriendRoleData = param1;
         if(this.m_face && this.m_face.parent)
         {
            removeElement(this.m_face);
         }
         if(this.m_bubble)
         {
            this.m_bubble.setFriendRoleData(param1);
         }
      }
      
      public function get hisSex() : int
      {
         return this.m_sex;
      }
      
      protected function onSendMsgHandler(param1:MouseEvent) : void
      {
         var _local2:DataChatMsg;
         var otherPlayerData:PlayerData;
         var _arg1:MouseEvent = param1;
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
            _local2 = new DataChatMsg();
            _local2.msgStr = m_input.m_text.text;
            _local2.playerName = GameData.me.name;
            _local2.playerID = GameData.me.id;
            pushInfo(_local2);
            this.m_input.m_text.text = "";
            this.m_left.text = "70";
            _local2.channelId = 14;
            otherPlayerData = new PlayerData();
            otherPlayerData.name = m_destName;
            RiskChatRequest.send(_local2,otherPlayerData,function(param1:Object):void
            {
               var _loc3_:Number = Number(param1["code"]);
               var _loc4_:String = param1["content"];
               var _loc2_:String = param1["result"];
               _local2.msgStr = _loc4_;
               sendMessage(_local2);
            },function():void
            {
            });
         }
      }
      
      public function sendEmojiTextChat(param1:String) : void
      {
         var _loc2_:DataChatMsg = null;
         _loc2_ = new DataChatMsg();
         _loc2_.msgStr = param1;
         _loc2_.playerName = GameData.me.name;
         _loc2_.playerID = GameData.me.id;
         pushInfo(_loc2_);
         sendMessage(_loc2_);
      }
      
      private function getCurChatMsgStyle(param1:DataChatMsg) : ChatMsgStyle
      {
         var _loc2_:ChatMsgStyle = new ChatMsgStyle();
         if(param1.playerID == GameData.me.id)
         {
            _loc2_.titleColor = "990000";
         }
         else
         {
            _loc2_.titleColor = "0033ff";
         }
         _loc2_.contentColor = "000000";
         return _loc2_;
      }
      
      private function pushInfo(param1:DataChatMsg) : void
      {
         var _loc2_:ChatMsgStyle = getCurChatMsgStyle(param1);
         this.m_msg.pushInfo(param1,_loc2_);
      }
      
      protected function sendMessage(param1:DataChatMsg) : void
      {
         ChatMessageControl.getInstance().sendChatMsg_Private(m_local2.name,param1);
      }
      
      public function pushMessage(param1:ReceiveChatMsgData, param2:Boolean = false) : void
      {
         var _loc3_:DataChatMsg = param1.message;
         _loc3_.playerName = param1.roleName;
         _loc3_.playerID = param1.roleID;
         pushInfo(_loc3_);
         var _loc4_:String = param1.roleName + "|" + param1.message.msgStr;
         if(!param2)
         {
            SharedUtil.saveMessageHistory(param1.roleName + "_" + GameData.me.name,[_loc4_]);
         }
         else
         {
            this.waitQueue.push(_loc4_);
         }
      }
      
      public function pushChatMessage(param1:DataChatMsg) : void
      {
         pushInfo(param1);
      }
      
      public function flushWaitMsgToSave() : void
      {
         if(this.waitQueue.length > 0)
         {
            SharedUtil.saveMessageHistory(this.m_destName + "_" + GameData.me.name,this.waitQueue);
            this.waitQueue.length = 0;
         }
      }
      
      protected function onFaceHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         if(!this.m_facePanel)
         {
            this.m_facePanel = new ChatFaceChoose();
            this.m_facePanel.addEventListener("chat_face",this.onChatEvent);
         }
         if(this.m_facePanel.isPopUp == false)
         {
            this.m_facePanel.x = x + 55;
            this.m_facePanel.y = y + height - 70;
            PopUpControl.addPopUp(this.m_facePanel);
         }
         else
         {
            PopUpControl.removePopUp(this.m_facePanel);
         }
      }
      
      private function onEmojiHandler(param1:MouseEvent) : void
      {
         if(MainUIContorl.getInstance().mainUIView)
         {
            MainUIContorl.getInstance().mainUIView.showFunnyPanel(m_play.name,14);
         }
      }
      
      protected function onChangeSendWay(param1:MouseEvent) : void
      {
         m_pendingCheckBoxState = m_checkBox.select;
         m_checkBox.select = !m_pendingCheckBoxState;
         var _loc3_:String = m_pendingCheckBoxState ? "勾选后将会接收不到此玩家私聊你的信息，确定操作？" : "取消勾选后将会接收到此玩家私聊你的信息，确定操作？";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"提示",2,confirmClickOK);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function confirmClickOK() : void
      {
         MasterApprenticeSend.sendSetDMsclosed(m_id,m_pendingCheckBoxState ? 1 : 0);
      }
      
      public function updateDMsclosedState(param1:int) : void
      {
         m_checkBox.select = param1 == 1;
      }
      
      public function requestDMsclosedMenu() : void
      {
         MasterApprenticeSend.sendGetDMsclosedMenu();
      }
      
      protected function onClickHandler(param1:MouseEvent) : void
      {
         if(this.m_sendMode)
         {
            if(this.m_sendMode.parent)
            {
               Global.g_SceneManager.removeChildFromScene(this.m_sendMode,8);
            }
         }
         if(this.m_facePanel)
         {
            if(this.m_facePanel.isPopUp)
            {
               PopUpControl.removePopUp(this.m_facePanel);
            }
         }
      }
      
      protected function onKeyDownHandler(param1:KeyboardEvent) : void
      {
         sendMode = this.m_sendMode.value;
         if(sendMode == 1 && param1.keyCode == 13 && !param1.ctrlKey)
         {
            this.onSendMsgHandler(null);
            param1.preventDefault();
         }
         else if(sendMode == 2 && param1.ctrlKey && param1.keyCode == 13)
         {
            this.onSendMsgHandler(null);
            param1.preventDefault();
         }
         if(sendMode == 1 && param1.ctrlKey && param1.keyCode == 13)
         {
            param1.preventDefault();
         }
         if(param1.keyCode != 27)
         {
            param1.stopPropagation();
         }
      }
      
      protected function onCheckKeyHadler(param1:TextEvent) : void
      {
         sendMode = this.m_sendMode.value;
         if(sendMode == 1 && param1.text.charCodeAt(0) == 10)
         {
            param1.preventDefault();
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
      
      protected function onChatEvent(param1:ChatEvent) : void
      {
         Global.g_Stage.focus = this.m_input.m_text;
         this.m_input.addFace(param1.Parameter);
      }
      
      protected function onCloseHandler(param1:MouseEvent) : void
      {
         this.destroy();
      }
      
      protected function onCloseBtnClick(param1:MouseEvent) : void
      {
      }
      
      protected function onOpenGPAdvertise(param1:MouseEvent) : void
      {
         GPControl.getInstance().openPanel();
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         ChatMessageControl.getInstance().removeFriend(this.m_destName);
         BarracksInviteModule.getInstance().removeInvite(this.m_id);
         FriendRenderControl.getInstance().destroy();
         Global.g_Stage.focus = null;
      }
      
      public function resetSex(param1:int) : void
      {
         if(this.m_sex != param1)
         {
            this.m_sex = param1;
            m_bubble.setFriendRoleDataSex(param1);
         }
      }
      
      protected function removeOtherListener() : void
      {
         m_add.removeDisObjectEventListener("click",onAdd);
         m_get.removeDisObjectEventListener("click",onGet);
      }
      
      protected function removeListerner() : void
      {
         m_close.removeDisObjectEventListener("click",onCloseBtnClick);
         Global.g_LocalEvents.removeEventListener("RECEIVE_BASIC_INFO",onPlayerDataChanged);
         this.m_input.m_text.removeEventListener("textInput",this.onCheckKeyHadler);
         this.m_input.m_text.removeEventListener("change",this.onChange);
         this.m_input.m_text.removeEventListener("keyDown",this.onKeyDownHandler);
         this.m_set.removeDisObjectEventListener("click",this.onSetHandler);
         this.m_checkBox.removeEventListener("click",this.onChangeSendWay);
         this.m_send.removeEventListener("click",this.onSendMsgHandler);
         m_faceBtn2.removeEventListener("mouseDown",this.onFaceHandler);
         removeEventListener("mouseDown",this.onClickHandler);
         m_mcGPRightAdvertise.removeEventListener("click",onOpenGPAdvertise);
         Global.g_Stage.removeEventListener("mouseDown",this.onClickHandler);
         removeOtherListener();
      }
      
      protected function addOtherListener() : void
      {
         m_add.addDisObjectEventListener("click",onAdd);
         m_get.addDisObjectEventListener("click",onGet);
      }
      
      protected function addListener() : void
      {
         m_close.addDisObjectEventListener("click",onCloseBtnClick);
         Global.g_LocalEvents.addEventListener("RECEIVE_BASIC_INFO",onPlayerDataChanged);
         this.m_input.m_text.addEventListener("textInput",this.onCheckKeyHadler);
         this.m_input.m_text.addEventListener("change",this.onChange);
         this.m_input.m_text.addEventListener("keyDown",this.onKeyDownHandler);
         this.m_set.addEventListener("click",this.onSetHandler);
         this.m_checkBox.addEventListener("click",this.onChangeSendWay);
         this.m_send.addEventListener("click",this.onSendMsgHandler);
         m_faceBtn2.addEventListener("mouseDown",this.onFaceHandler);
         this.addEventListener("mouseDown",this.onClickHandler);
         m_mcGPRightAdvertise.addEventListener("click",onOpenGPAdvertise);
         Global.g_Stage.addEventListener("mouseDown",this.onClickHandler);
         addOtherListener();
      }
      
      override protected function measure() : void
      {
         super.measure();
         measuredHeight = 429;
         measuredWidth = 513;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListerner();
      }
      
      override public function show() : void
      {
         super.show();
         addListener();
      }
      
      override public function setFocus(param1:Boolean) : void
      {
         super.setFocus(param1);
         if(param1)
         {
            Global.g_Stage.focus = m_input.m_text;
         }
         else
         {
            Global.g_Stage.focus = null;
         }
      }
   }
}

