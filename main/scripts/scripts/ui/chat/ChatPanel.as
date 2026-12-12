package ui.chat
{
   import cfg.Global;
   import cfg.staticCFG;
   import common.MaskWord;
   import control.BannedControl;
   import control.room.RoomControl;
   import control.ui.ChatControl;
   import control.ui.ChatMessageControl;
   import data.DataChatMsg;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.ChatEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.system.IME;
   import flash.text.TextField;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   import func.barracks.godCamp.GodCampControl;
   import func.nation.UnitedNationsModule;
   import net.protocol.chat.Send;
   import net.protocol.goods.Send;
   import risk.chat.RiskChatRequest;
   import ui.PopUpControl;
   import ui.chat.input.ChatChannelChose;
   import ui.chat.input.ChatFaceChoose;
   import ui.chat.input.ChatTextInput;
   import ui.chat.output.ChatOutput;
   import ui.chat.suosa.ChatSuosa;
   import ui.mainUI.MainUIContorl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.SWFUtils;
   import wx.core.UIComponent;
   
   public class ChatPanel extends UIComponent
   {
      
      private static var s_inputHistoryPos:int = 0;
      
      private static var m_mask_word:MaskWord = null;
      
      private static var s_inputHistory:Array = [];
      
      private const MAX_GOODS:int = 3;
      
      private const MAX_FACES:int = 5;
      
      private const cd:Array = [3000,3000,1000,3000,3000,1000,0,0,0,1000];
      
      private const MAX_HISTORY_INPUT:int = 200;
      
      private var m_mcUI:MovieClip;
      
      private var m_mcPassChat:MovieClip;
      
      private var m_passChat:UIComponent;
      
      private var m_btnSuona:F_button;
      
      private var m_btnFace:F_button;
      
      private var m_btnSend:F_button;
      
      private var m_txtInputChannel:F_label;
      
      private var m_mcInputText:MovieClip;
      
      private var m_mcOutputContent:MovieClip;
      
      private var m_mcOutputLayer:MovieClip;
      
      private var m_mcOutputSuona:MovieClip;
      
      private var m_mcSuonaLayer:MovieClip;
      
      private var m_mcBg:MovieClip;
      
      private var m_mcLine:MovieClip;
      
      private var m_btnShow:F_button;
      
      private var m_btnHide:F_button;
      
      private var m_mcLaBa:MovieClip;
      
      private var m_faceView:ChatFaceChoose;
      
      private var m_textInput:ChatTextInput;
      
      private var m_textInputOrigion:ChatTextInput;
      
      private var m_msgData:DataChatMsg;
      
      private var m_curPrivateName:String;
      
      private var m_timeList:Array;
      
      private var COOL_TIME_LIST:Array;
      
      private var m_channel_timer:Array = [];
      
      private var m_btnChannel:ChatChannelChose;
      
      private var m_outputPanel:ChatOutput;
      
      private var m_textInputInPass:ChatTextInput;
      
      private var m_btnFaceInPass:F_button;
      
      private var m_btnSendInPass:F_button;
      
      private var m_hasListener:Boolean;
      
      public function ChatPanel()
      {
         super();
         initUI();
         addChild(m_mcUI);
         Global.g_Stage.addEventListener("click",onMouseEvent);
         this.addEventListener("click",onStopMouseEvent);
      }
      
      private function onStopMouseEvent(param1:MouseEvent) : void
      {
         if(m_faceView.isPopUp)
         {
            PopUpControl.removePopUp(m_faceView);
         }
         param1.stopPropagation();
      }
      
      private function onMouseEvent(param1:MouseEvent) : void
      {
         if(m_faceView.isPopUp)
         {
            PopUpControl.removePopUp(m_faceView);
         }
         if(!ChatControl.getInstance().mobileEnter)
         {
            this.m_mcPassChat.visible = false;
            this.m_passChat.hide();
         }
         ChatControl.getInstance().mobileEnter = false;
      }
      
      public function get mcUI() : MovieClip
      {
         return m_mcUI;
      }
      
      private function initUI() : void
      {
         m_mask_word = new MaskWord();
         if(GameData.g_isClassicMode)
         {
            m_mcUI = Global.g_ResourcesManager.getResForDisObj("fla_ChatPanel") as MovieClip;
         }
         else
         {
            m_mcUI = Global.g_ResourcesManager.getResForDisObj("fla_NewChatPanel") as MovieClip;
            (m_mcUI["fla_mcScroll"] as MovieClip).visible = false;
            m_mcUI.y = 6;
         }
         m_mcPassChat = Global.g_ResourcesManager.getResForDisObj("fla_ChatPanelInPass") as MovieClip;
         m_mcPassChat.visible = false;
         m_passChat = new UIComponent();
         m_mcPassChat.x = 300;
         m_mcPassChat.y = 412;
         m_passChat.addChild(this.m_mcPassChat);
         (m_mcPassChat.fla_txtTimeout as TextField).mouseEnabled = false;
         m_mcPassChat.fla_txtTimeout.text = "";
         (m_mcUI.fla_txtTimeout as TextField).mouseEnabled = false;
         m_mcUI.fla_txtTimeout.text = "";
         (m_mcUI.fla_imgGroup as MovieClip).mouseEnabled = false;
         (m_mcUI.fla_imgGroup as MovieClip).mouseChildren = false;
         (m_mcPassChat.fla_imgSend as MovieClip).mouseEnabled = false;
         m_btnSuona = new F_button(m_mcUI["fla_btnSuona"] as SimpleButton);
         if(!GameData.g_isClassicMode)
         {
            m_mcBg = m_mcUI["fla_mcBg"];
            m_mcLine = m_mcUI["fla_mcLine"];
            m_mcLaBa = m_mcUI["fla_mcLaba"];
            m_btnShow = new F_button(m_mcUI["fla_btnShow"] as SimpleButton);
            m_btnShow.addEventListener("click",onClickShow);
            m_btnShow.button.rotationX = 180;
            m_btnShow.button.rotationY = 180;
            m_btnShow.x = 155;
            m_btnShow.y = 92;
            m_btnHide = new F_button(m_mcUI["fla_btnHide"] as SimpleButton);
            m_btnHide.addEventListener("click",onClickHide);
            this.onClickShow(null);
            m_btnSuona.visible = false;
            (m_mcUI.fla_imgGroup as MovieClip).visible = false;
         }
         m_btnFace = new F_button(m_mcUI["fla_btnFace"] as SimpleButton);
         m_btnFace.addEventListener("click",onFaceHand);
         m_btnFaceInPass = new F_button(m_mcPassChat["fla_btnFace"] as SimpleButton);
         m_btnFaceInPass.addEventListener("click",onFaceHandInPass);
         m_btnSend = new F_button(m_mcUI["fla_btnSend"] as SimpleButton);
         m_btnSend.addEventListener("click",onClickSend);
         m_btnSendInPass = new F_button(m_mcPassChat["fla_btnSend"] as SimpleButton);
         m_btnSendInPass.addEventListener("click",onClickSend);
         m_faceView = new ChatFaceChoose();
         m_faceView.addEventListener("chat_face",onChatEvent);
         var _loc1_:int = 188;
         if(!GameData.g_isClassicMode)
         {
            _loc1_ = 168;
         }
         m_textInputOrigion = new ChatTextInput(_loc1_,20);
         SWFUtils.replaceDisplayObject(m_mcUI.fla_txtInput,m_textInputOrigion);
         m_textInputOrigion.setMaxChars(6);
         m_textInputOrigion.m_text.addEventListener("keyUp",onInputKeyUp);
         m_textInputOrigion.m_text.addEventListener("click",onTextClick);
         m_textInputInPass = new ChatTextInput(_loc1_,20);
         SWFUtils.replaceDisplayObject(m_mcPassChat.fla_txtInput,m_textInputInPass);
         m_textInputInPass.setMaxChars(6);
         m_textInputInPass.m_text.addEventListener("keyUp",onInputKeyUp);
         m_textInputInPass.m_text.addEventListener("click",onTextClick);
         this.m_textInput = m_textInputOrigion;
         m_btnChannel = new ChatChannelChose(m_mcUI);
         SWFUtils.replaceDisplayObject(m_mcUI.fla_mcChannelHolder,m_btnChannel);
         m_btnChannel.addEventListener("chat_id",onChannelIDChange);
         initCoolTime();
         init_send_timer();
      }
      
      private function getChannelId() : int
      {
         var _loc1_:int = 0;
         if(m_btnChannel)
         {
            _loc1_ = int(m_btnChannel.curChannelID);
         }
         return _loc1_;
      }
      
      private function onClickShow(param1:MouseEvent) : void
      {
         this.m_btnHide.visible = true;
         this.m_btnShow.visible = false;
         this.m_mcLine.visible = true;
         this.m_mcBg.y = 0;
         this.m_mcLaBa.visible = true;
         ChatControl.getInstance().minOrMaxHandler(getChannelId());
      }
      
      private function onClickHide(param1:MouseEvent) : void
      {
         this.m_btnHide.visible = false;
         this.m_btnShow.visible = true;
         this.m_mcLine.visible = false;
         this.m_mcLaBa.visible = false;
         this.m_mcBg.y = 80;
         ChatControl.getInstance().minOrMaxHandler(getChannelId(),true);
      }
      
      private function initCoolTime() : void
      {
         m_timeList = [];
         m_timeList[0] = -3000;
         m_timeList[1] = -3000;
         m_timeList[13] = -3000;
         m_timeList[9] = -1000;
         m_timeList[12] = -1000;
         m_timeList[6] = -1000;
         m_timeList[2] = -1000;
         m_timeList[4] = -3000;
         m_timeList[3] = -3000;
         m_timeList[14] = -1000;
         COOL_TIME_LIST = [];
         COOL_TIME_LIST[0] = 3000;
         COOL_TIME_LIST[1] = 3000;
         COOL_TIME_LIST[13] = 3000;
         COOL_TIME_LIST[9] = 1000;
         COOL_TIME_LIST[12] = 1000;
         COOL_TIME_LIST[6] = 1000;
         COOL_TIME_LIST[2] = 1000;
         COOL_TIME_LIST[4] = 3000;
         COOL_TIME_LIST[3] = 3000;
         COOL_TIME_LIST[14] = 1000;
      }
      
      private function init_send_timer() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Timer = null;
         var _loc1_:int = 0;
         for each(_loc3_ in ChatControl.ALL_CHANNEL)
         {
            _loc2_ = new Timer(1000,cd[_loc1_] / 1000);
            _loc2_.addEventListener("timer",onSendTimerDown);
            _loc2_.addEventListener("timerComplete",onSendTimerComplete);
            m_channel_timer[_loc3_] = _loc2_;
         }
      }
      
      private function onChatEvent(param1:ChatEvent) : void
      {
         m_textInput.addFace(param1.Parameter);
      }
      
      private function onFaceHand(param1:MouseEvent) : void
      {
         if(m_faceView.isPopUp == false)
         {
            ChatControl.getInstance().closeAllPopup();
            m_faceView.move(265,374);
            PopUpControl.addPopUp(m_faceView);
         }
         else
         {
            ChatControl.getInstance().closeAllPopup();
         }
         param1.stopPropagation();
      }
      
      private function onFaceHandInPass(param1:MouseEvent) : void
      {
         if(m_faceView.visible == false)
         {
            ChatControl.getInstance().closeAllPopup();
            PopUpControl.addPopUp(m_faceView);
            m_faceView.move(672,284);
         }
         else
         {
            ChatControl.getInstance().closeAllPopup();
         }
         param1.stopPropagation();
      }
      
      private function onClickSend(param1:MouseEvent) : void
      {
         ChatControl.getInstance().closeAllPopup();
         if(m_textInput.m_text.text == "请输入聊天内容…")
         {
            m_textInput.resDefault();
            return;
         }
         sendChatMsg(true);
      }
      
      private function onTextClick(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         closeAllPopup();
      }
      
      private function onInputKeyUp(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 38)
         {
            advanceInputHistory(-1);
         }
         else if(param1.keyCode == 40)
         {
            advanceInputHistory(1);
         }
         if(param1.keyCode == 81 || param1.keyCode == 69)
         {
            param1.stopPropagation();
         }
      }
      
      private function advanceInputHistory(param1:int) : void
      {
         if(s_inputHistory.length == 0)
         {
            return;
         }
         var _loc3_:int = int(s_inputHistory.length);
         if(param1 >= 0 && s_inputHistoryPos + param1 >= _loc3_)
         {
            m_textInput.m_text.text = "";
            m_textInput.m_text.setSelection(0,0);
            s_inputHistoryPos = _loc3_;
            return;
         }
         s_inputHistoryPos += param1;
         if(s_inputHistoryPos > _loc3_)
         {
            s_inputHistoryPos = _loc3_;
         }
         else if(s_inputHistoryPos < 0)
         {
            s_inputHistoryPos = 0;
         }
         m_textInput.m_text.text = s_inputHistory[s_inputHistoryPos];
         var _loc2_:int = m_textInput.m_text.text.length;
         m_textInput.m_text.setSelection(_loc2_,_loc2_);
      }
      
      public function closeAllPopup() : void
      {
         if(m_faceView.isPopUp)
         {
            PopUpControl.removePopUp(m_faceView);
         }
      }
      
      public function sendUserDefinedChannelMsg(param1:int, param2:String, param3:PropBaseData) : void
      {
         var _loc4_:DataChatMsg = null;
         if(GameData.me)
         {
            _loc4_ = new DataChatMsg();
            _loc4_.playerID = GameData.g_id;
            _loc4_.playerName = GameData.me.name;
            _loc4_.channelId = param1;
            _loc4_.msgStr = param2;
            if(param3)
            {
               _loc4_.goodsArr[0] = [];
               _loc4_.goodsArr[0][0] = param3.name;
               _loc4_.goodsArr[0][1] = param3.index;
               net.protocol.goods.Send.SendGoodsShow(_loc4_);
            }
            else
            {
               net.protocol.chat.Send.sendChannelChat(_loc4_);
            }
         }
      }
      
      public function sendChatMsg(param1:Boolean, param2:String = "") : void
      {
         var msg:DataChatMsg;
         var _id:int;
         var rawChatMsg:String;
         var _msg:String;
         var _pattern:String;
         var _repl:String;
         var _index:int;
         var sendChat:Function;
         var sendError:Function;
         var mask:Boolean = param1;
         var textEmoji:String = param2;
         if(textEmoji == "")
         {
            if(s_inputHistory.length > 200)
            {
               s_inputHistory.slice(0,50);
            }
            if(m_textInput.m_text.length > 0)
            {
               s_inputHistory.push(m_textInput.m_text.text);
               s_inputHistoryPos = s_inputHistory.length;
            }
         }
         m_msgData = m_textInput.getChatMsgData();
         m_msgData.channelId = m_btnChannel.curChannelID;
         if(textEmoji != "")
         {
            m_msgData.msgStr = textEmoji;
         }
         if(m_msgData.goodsArr.length > 3)
         {
            clear();
            msg = new DataChatMsg();
            msg.channelId = 5;
            msg.msgStr = "聊天最大物品数为3";
            ChatControl.getInstance().addChatMsg(msg);
            return;
         }
         if(m_textInput.faceNum > 5)
         {
            clear();
            msg = new DataChatMsg();
            msg.channelId = 5;
            msg.msgStr = "聊天最大表情数为5";
            ChatControl.getInstance().addChatMsg(msg);
            return;
         }
         if(this.m_btnChannel.curChannelID == 13)
         {
            if(UnitedNationsModule.getInstance().priData[1] == 0)
            {
               ChatControl.getInstance().addChatStrMsg("您还没有加入国家，无法在国家频道中发言");
               return;
            }
         }
         if(this.m_btnChannel.curChannelID == 12)
         {
            _id = GodCampControl.getInstance().godCampFuncData.myMemberData.godCampId;
            if(_id <= 0)
            {
               ChatControl.getInstance().addChatStrMsg("你还没有加入神军营，无法在军营频道中发言");
               return;
            }
         }
         if(this.m_btnChannel.curChannelID == 4)
         {
            if(!RoomControl.getInstance().isInRoom)
            {
               ChatControl.getInstance().addChatStrMsg("当前还没有加入队伍，无法在组队频道发言");
               return;
            }
         }
         if(m_msgData.goodsArr.length == 0 && !checkUpMsg(textEmoji != ""))
         {
            clear();
            return;
         }
         rawChatMsg = m_msgData.msgStr;
         if(rawChatMsg.length > 2 && rawChatMsg.charAt(0) == "@" && (rawChatMsg.charAt(1) < "0" || rawChatMsg.charAt(1) > "9"))
         {
            net.protocol.chat.Send.sendGMCommand(rawChatMsg);
         }
         else
         {
            BannedControl.getInstance().sendRecord(rawChatMsg);
            if(null != m_mask_word && mask == true)
            {
               m_msgData.msgStr = m_mask_word.KeyWord(m_msgData.msgStr);
            }
            _msg = m_msgData.msgStr;
            _pattern = ChatTextInput.goodsReplaceStr;
            _index = 0;
            while(_index < m_msgData.goodsTempArr.length)
            {
               _repl = m_msgData.goodsTempArr[_index];
               _msg = _msg.replace(_pattern,_repl);
               _index = _index + 1;
            }
            m_msgData.msgStr = _msg;
            sendChat = function():void
            {
               var _loc1_:Number = NaN;
               if(m_msgData.channelId == 6)
               {
                  sendPrivateMsg();
               }
               else
               {
                  if(m_msgData.channelId == 12)
                  {
                     sendGroupMsg(_msg);
                  }
                  else
                  {
                     sendChannelMsg();
                  }
                  m_mcUI.fla_txtTimeout.text = (m_channel_timer[m_btnChannel.curChannelID] as Timer).repeatCount.toString();
                  m_mcUI.fla_imgGroup.fla_imgSend.visible = false;
                  m_btnSend.enabled = false;
                  m_mcPassChat.fla_imgSend.visible = false;
                  m_btnSendInPass.enabled = false;
                  m_mcPassChat.fla_txtTimeout.text = m_mcUI.fla_txtTimeout.text;
                  _loc1_ = getTimer();
                  m_timeList[m_msgData.channelId] = _loc1_;
                  (m_channel_timer[m_btnChannel.curChannelID] as Timer).start();
               }
            };
            sendError = function():void
            {
               clear();
            };
            if(textEmoji != "")
            {
               sendChat();
            }
            else if(m_msgData.goodsTempArr && m_msgData.goodsTempArr.length > 0)
            {
               sendChat();
               clear();
            }
            else
            {
               RiskChatRequest.send(m_msgData,null,function(param1:Object):void
               {
                  var _loc3_:Number = Number(param1["code"]);
                  var _loc4_:String = param1["content"];
                  var _loc2_:String = param1["result"];
                  _msg = _loc4_;
                  if(m_msgData)
                  {
                     m_msgData.msgStr = _loc4_;
                     sendChat();
                     clear();
                  }
               },sendError);
            }
         }
      }
      
      public function getChannelEnabled(param1:int) : Boolean
      {
         if(!m_btnChannel.getChannelEnabled(param1))
         {
            return true;
         }
         return false;
      }
      
      public function setInputFocus() : void
      {
         if(staticCFG.GameArea == 1 || Boolean(staticCFG.isCommonArea()))
         {
            this.m_textInput = this.m_textInputOrigion;
         }
         else
         {
            m_passChat.show();
            this.m_textInput = this.m_textInputInPass;
            m_mcPassChat.visible = true;
         }
         Global.g_Stage.focus = m_textInput.m_text;
         IME.enabled = true;
         if(m_textInput.stage == null)
         {
            m_textInput.m_text.addEventListener("keyDown",onKeyDown);
            m_hasListener = true;
         }
      }
      
      public function isInputFocus() : Boolean
      {
         return Global.g_Stage.focus == m_textInput.m_text;
      }
      
      public function addGoodsMsg(param1:PropBaseData) : void
      {
         m_textInput.sendGoodsMsg(param1);
      }
      
      public function addPrivateStr(param1:String) : void
      {
         m_textInput.setPrivateStr(param1);
      }
      
      public function clrPrivateStr() : void
      {
         m_textInput.clearBeforeWriteMsg();
      }
      
      public function addStr(param1:String) : void
      {
         m_textInput.setStr(param1);
      }
      
      public function onEnterSend(param1:Boolean, param2:String = "") : void
      {
         if(this.m_textInput == this.m_textInputInPass)
         {
            if(m_btnSendInPass.enabled)
            {
               this.sendChatMsg(param1,param2);
            }
            else
            {
               this.clearFocus();
            }
         }
         else
         {
            this.sendChatMsg(param1,param2);
         }
      }
      
      private function checkUpMsg(param1:Boolean = false) : Boolean
      {
         if(m_textInput.m_text.text == "请输入聊天内容…" && !param1)
         {
            m_textInput.m_text.text = "";
            m_textInput.m_text.setSelection(0,0);
            Global.g_Stage.focus = m_textInput.m_text;
            return false;
         }
         if(m_msgData.msgStr == "")
         {
            this.clearFocus();
            m_textInput.resDefault();
            return false;
         }
         if(getTimer() < ChatCfg.noTalk)
         {
            ChatControl.getInstance().addChatStrMsg("您已经被禁止发言！",5);
            return false;
         }
         if(!updataCoolTime(m_msgData.channelId))
         {
            if(!(m_msgData.msgStr.length > 2 && m_msgData.msgStr.charAt(0) == "@" && (m_msgData.msgStr.charAt(1) < "0" || m_msgData.msgStr.charAt(1) > "9")))
            {
               trace("333333333333333333333");
               ChatControl.getInstance().addChatStrMsg("您说的太快了，请先歇歇。");
               return false;
            }
         }
         return true;
      }
      
      private function updataCoolTime(param1:int) : Boolean
      {
         var _loc2_:Number = getTimer();
         if(_loc2_ - m_timeList[param1] > COOL_TIME_LIST[param1])
         {
            return true;
         }
         return false;
      }
      
      private function sendGroupMsg(param1:String) : void
      {
         var _loc2_:int = GodCampControl.getInstance().godCampFuncData.myMemberData.godCampId;
         if(_loc2_ > 0)
         {
            ChatMessageControl.getInstance().sendChatMsg_Group(_loc2_,param1);
         }
      }
      
      private function sendPrivateMsg() : void
      {
         var _loc2_:Array = m_msgData.msgStr.split(" ");
         var _loc1_:String = _loc2_[0];
         if(_loc2_.length == 1 || _loc1_.lastIndexOf("﹒") == 1)
         {
            ChatControl.getInstance().addChatStrMsg("格式错误");
            m_textInput.m_text.text = _loc2_[0] + " ";
            m_curPrivateName = "";
            return;
         }
         m_curPrivateName = _loc1_.slice(1);
         m_msgData.msgStr = m_msgData.msgStr.replace("/" + m_curPrivateName + " ","");
         m_msgData.destPlayerName = m_curPrivateName;
         if(GameData.me)
         {
            m_msgData.playerID = GameData.g_id;
            m_msgData.playerName = GameData.me.name;
            m_msgData.channelId = 6;
            ChatControl.getInstance().addChatMsg(m_msgData);
            net.protocol.chat.Send.sendPrivateMsg(m_msgData);
         }
      }
      
      private function sendChannelMsg() : void
      {
         if(GameData.me)
         {
            m_msgData.playerID = GameData.g_id;
            m_msgData.playerName = GameData.me.name;
            m_msgData.channelId = m_btnChannel.curChannelID;
            if(staticCFG.GameArea != 1 && !staticCFG.isCommonArea())
            {
               m_msgData.channelId = 1;
            }
            if(m_msgData.goodsArr.length == 0 && m_msgData.channelId != 9)
            {
               net.protocol.chat.Send.sendChannelChat(m_msgData);
            }
            else
            {
               net.protocol.goods.Send.SendGoodsShow(m_msgData);
            }
         }
      }
      
      private function clear() : void
      {
         m_textInput.clearBeforeWriteMsg();
         if(m_msgData.channelId == 6)
         {
            if(m_curPrivateName != "")
            {
               m_textInput.m_text.appendText("/" + m_curPrivateName + " ");
               m_textInput.m_text.setSelection(m_curPrivateName.length + 2,m_curPrivateName.length + 2);
            }
         }
         else
         {
            m_textInput.sendOver();
         }
         m_textInput.m_goodsArr.length = 0;
         m_msgData.destroy();
         m_msgData = null;
         this.clearFocus();
      }
      
      private function clearFocus() : void
      {
         Global.g_Stage.focus = null;
         IME.enabled = false;
         this.m_mcPassChat.visible = false;
         m_passChat.hide();
         if(m_hasListener)
         {
            m_textInput.m_text.removeEventListener("keyDown",onKeyDown);
            m_hasListener = false;
         }
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 13)
         {
            this.onEnterSend(true);
            param1.stopPropagation();
         }
      }
      
      private function onSendTimerDown(param1:TimerEvent) : void
      {
         if(param1.target == m_channel_timer[m_btnChannel.curChannelID])
         {
            if((m_channel_timer[m_btnChannel.curChannelID] as Timer).currentCount < (m_channel_timer[m_btnChannel.curChannelID] as Timer).repeatCount)
            {
               m_mcUI.fla_txtTimeout.text = ((m_channel_timer[m_btnChannel.curChannelID] as Timer).repeatCount - (m_channel_timer[m_btnChannel.curChannelID] as Timer).currentCount).toString();
               m_mcPassChat.fla_txtTimeout.text = m_mcUI.fla_txtTimeout.text;
            }
         }
      }
      
      private function onSendTimerComplete(param1:TimerEvent) : void
      {
         if(param1.target == m_channel_timer[m_btnChannel.curChannelID])
         {
            m_mcUI.fla_imgGroup.fla_imgSend.visible = true;
            m_mcPassChat.fla_imgSend.visible = true;
            m_btnSend.enabled = true;
            m_btnSendInPass.enabled = true;
            m_mcUI.fla_txtTimeout.text = "";
            m_mcPassChat.fla_txtTimeout.text = "";
         }
         param1.target.reset();
      }
      
      public function chatChanelChoseSetBoxVisible(param1:Boolean) : void
      {
         m_btnChannel.setBoxVisible(param1);
      }
      
      public function setMainBoxVisible(param1:Boolean) : void
      {
         this.m_mcUI.visible = param1;
         if(m_faceView.isPopUp)
         {
            PopUpControl.removePopUp(m_faceView);
         }
         if(staticCFG.GameArea == 1 || Boolean(staticCFG.isCommonArea()))
         {
            this.m_textInput = this.m_textInputOrigion;
            m_mcPassChat.visible = false;
            this.m_passChat.hide();
         }
         else
         {
            this.m_textInput = this.m_textInputInPass;
         }
      }
      
      public function systemSetChannel(param1:int) : void
      {
         m_btnChannel.systemChangeChannel(param1);
      }
      
      private function onChannelIDChange(param1:ChatEvent) : void
      {
         if((m_channel_timer[param1.Parameter] as Timer).currentCount == 0)
         {
            m_btnSend.enabled = true;
            m_btnSendInPass.enabled = true;
            m_mcUI.fla_imgGroup.fla_imgSend.visible = true;
            m_mcUI.fla_txtTimeout.text = "";
            m_mcPassChat.fla_imgSend.visible = true;
            m_mcPassChat.fla_txtTimeout.text = "";
            (m_channel_timer[param1.Parameter] as Timer).repeatCount = COOL_TIME_LIST[param1.Parameter] / 1000;
         }
         else
         {
            m_btnSend.enabled = false;
            m_btnSendInPass.enabled = false;
            m_mcUI.fla_imgGroup.fla_imgSend.visible = false;
            m_mcPassChat.fla_imgSend.visible = false;
            m_mcUI.fla_txtTimeout.text = ((m_channel_timer[m_btnChannel.curChannelID] as Timer).repeatCount - (m_channel_timer[m_btnChannel.curChannelID] as Timer).currentCount).toString();
            m_mcPassChat.fla_txtTimeout.text = m_mcUI.fla_txtTimeout.text;
         }
         m_textInput.setMaxChars(param1.Parameter);
         ChatControl.getInstance().minOrMaxHandler(getChannelId(),ChatControl.getInstance().isMin);
      }
      
      override public function show() : void
      {
         MainUIContorl.getInstance().addChatPanel(this);
      }
      
      public function replaceOutputPanel(param1:ChatOutput) : void
      {
         SWFUtils.replaceDisplayObject(m_mcUI.fla_txtOutput,param1);
      }
      
      public function replaceSuona(param1:ChatSuosa) : void
      {
         SWFUtils.replaceDisplayObject(m_mcUI.fla_txtSuona,param1);
      }
   }
}

