package control.ui
{
   import Loading.LoadingConf;
   import cfg.Global;
   import cfg.staticCFG;
   import control.IChatMessageControl;
   import control.RenderControl;
   import control.TweenControl;
   import data.DataChatMsg;
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import data.friendData.ReceiveChatMsgData;
   import event.BarrackChatEvent;
   import flash.utils.getTimer;
   import func.barracks.godCamp.GodCampControl;
   import module.ModuleWithProgressBar;
   import net.protocol.chat.Send;
   import risk.chat.RiskChatRequest;
   import ui.PopUpControl;
   import ui.messageWindow.chat.FriendRenderControl;
   import ui.messageWindow.chat.PanelBarracksMessage;
   import ui.messageWindow.chat.PanelMessage;
   import ui.messageWindow.icon.MessageWindowMessageIcon;
   import ui.messageWindow.icon.MessageWindowMinimizeIcon;
   import ui.newGuide.NewGuideControl;
   import ui.otherPlayerInfo.OtherPlayerInfoControl;
   import ui.prompt.PromptControl;
   import utils.HashMap;
   import utils.SharedUtil;
   
   public final class ChatMessageControl extends ModuleWithProgressBar implements IChatMessageControl
   {
      
      public static const FOR_BARRACKS:String = "for_barracks";
      
      private static var s_instance:ChatMessageControl;
      
      private var m_input:PanelMessage;
      
      private var m_wins:HashMap;
      
      private var m_dmsclosedList:Array = [];
      
      private var m_msgs:HashMap;
      
      private var m_msgs2:HashMap;
      
      private var m_sys_wins:HashMap;
      
      private var m_icon:MessageWindowMessageIcon;
      
      private var m_newMsg:Boolean = false;
      
      private var m_xml:XML;
      
      private var m_saveMsgs:HashMap;
      
      private var m_messageMinimizeIcon:HashMap;
      
      private var m_positionCount:int;
      
      private var m_minimizeIconArray:Array;
      
      private var m_cacheName:String;
      
      private var m_cacheId:int;
      
      private var m_cacheIsSetFocus:Boolean;
      
      private var m_filterPlayerList:Array = [];
      
      public function ChatMessageControl()
      {
         super();
         if(s_instance)
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : ChatMessageControl
      {
         if(s_instance == null)
         {
            s_instance = new ChatMessageControl();
         }
         return s_instance;
      }
      
      override public function init() : void
      {
         super.init();
         this.m_wins = new HashMap();
         this.m_msgs = new HashMap();
         this.m_msgs2 = new HashMap();
         this.m_sys_wins = new HashMap();
         this.m_saveMsgs = new HashMap();
         this.m_messageMinimizeIcon = new HashMap();
         this.m_minimizeIconArray = [];
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         openWindow(m_cacheName,m_cacheId,m_cacheIsSetFocus);
      }
      
      public function openWindow(param1:String, param2:int = 0, param3:Boolean = true) : void
      {
         var _loc5_:IroleData = null;
         var _loc4_:String = null;
         var _loc6_:PanelMessage = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc7_:ReceiveChatMsgData = null;
         m_cacheName = param1;
         m_cacheId = param2;
         m_cacheIsSetFocus = param3;
         m_barType = 0;
         if(!m_isLoading)
         {
            loadSwf("Friend_Res",false);
            loadSwf("Barracks_Chat",true);
            return;
         }
         if(!m_isComplete)
         {
            return;
         }
         if(param1 != "for_barracks")
         {
            _loc5_ = new PlayerData();
            _loc5_.id = param2;
            OtherPlayerInfoControl.getInstance().showPlayerInfo(_loc5_,1);
         }
         _loc4_ = param1;
         this.refreshMinimizeIcon(_loc4_);
         if(this.m_wins.containsKey(_loc4_))
         {
            _loc6_ = this.m_wins.getValue(_loc4_) as PanelMessage;
            if(_loc6_)
            {
               if(_loc6_.visible == false)
               {
                  _loc6_.visible = true;
                  this.m_msgs.remove(_loc4_);
                  this.refreshIcon();
               }
               if(_loc6_.isPopUp == false)
               {
                  _loc6_.show();
                  this.m_msgs.remove(_loc4_);
                  this.refreshIcon();
               }
               if(param3)
               {
                  _loc6_.setFocus(true);
               }
               _loc6_.requestDMsclosedMenu();
               PopUpControl.switchWindowToTop(_loc6_);
            }
            if(_loc4_ == "for_barracks")
            {
               _loc6_.init(_loc4_,param2);
            }
         }
         else
         {
            _loc6_ = this.getChatPanelAndShow(_loc4_);
            this.m_wins.put(_loc4_,_loc6_);
            if(param3)
            {
               _loc6_.setFocus(true);
            }
            this.m_saveMsgs.put(_loc4_,[0,_loc4_]);
            _loc6_.init(_loc4_,param2);
         }
         this.receiveLeaveWord(_loc4_);
         if(this.m_msgs.containsKey(_loc4_))
         {
            _loc8_ = this.m_msgs.getValue(_loc4_) as Array;
            if(_loc8_)
            {
               _loc9_ = 2;
               while(_loc9_ < _loc8_.length)
               {
                  _loc7_ = _loc8_[_loc9_] as ReceiveChatMsgData;
                  _loc6_.pushMessage(_loc7_,true);
                  _loc9_++;
               }
               _loc6_.flushWaitMsgToSave();
               this.m_msgs.remove(_loc4_);
            }
         }
         this.refreshIcon();
      }
      
      public function minimizeWindow(param1:String, param2:int) : void
      {
         var _loc3_:PanelMessage = null;
         if(this.m_wins.containsKey(param1))
         {
            _loc3_ = this.m_wins.getValue(param1) as PanelMessage;
            this.minimizeOneWindow(param1,_loc3_,param2);
         }
      }
      
      private function minimizeOneWindow(param1:String, param2:PanelMessage, param3:int) : void
      {
         var _loc4_:MessageWindowMinimizeIcon = null;
         param2.visible = false;
         if(!this.m_messageMinimizeIcon.containsKey(param1))
         {
            _loc4_ = new MessageWindowMinimizeIcon(param1,param2.hisSex,param3);
            Global.g_SceneManager.addChildToScene(_loc4_,9);
            this.m_messageMinimizeIcon.put(param1,_loc4_);
            this.m_minimizeIconArray.push(param1);
            this.setIconPosition();
         }
      }
      
      private function refreshMinimizeIcon(param1:String) : void
      {
         var _loc2_:MessageWindowMinimizeIcon = null;
         if(this.m_messageMinimizeIcon.containsKey(param1))
         {
            _loc2_ = this.m_messageMinimizeIcon.getValue(param1);
            _loc2_.destroy();
            Global.g_SceneManager.removeChildFromScene(_loc2_,9);
            this.m_messageMinimizeIcon.remove(param1);
            this.m_minimizeIconArray.splice(this.m_minimizeIconArray.indexOf(param1),1);
            this.setIconPosition();
         }
      }
      
      private function setIconPosition() : void
      {
         var _loc3_:MessageWindowMinimizeIcon = null;
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < this.m_minimizeIconArray.length)
         {
            if(this.m_messageMinimizeIcon.containsKey(this.m_minimizeIconArray[_loc4_]))
            {
               _loc3_ = this.m_messageMinimizeIcon.getValue(this.m_minimizeIconArray[_loc4_]);
               _loc5_ = _loc2_ / 5;
               _loc1_ = _loc2_ % 5;
               _loc3_.x = 811 + _loc1_ * 40;
               _loc3_.y = 560 - 111 - _loc5_ * 40;
               _loc2_++;
            }
            _loc4_++;
         }
      }
      
      public function maximizeWindow(param1:String, param2:int) : void
      {
         if(this.m_messageMinimizeIcon.containsKey(param1))
         {
            this.openWindow(param1,param2);
         }
      }
      
      private function receiveLeaveWord(param1:String) : void
      {
         if(GameData.g_waitingMessage.containsKey(param1))
         {
            GameData.g_waitingMessage.remove(param1);
         }
      }
      
      public function getChatPanelAndShow(param1:String) : PanelMessage
      {
         var _loc2_:PanelMessage = null;
         if(param1 == "for_barracks")
         {
            _loc2_ = new PanelBarracksMessage();
         }
         else
         {
            _loc2_ = new PanelMessage();
         }
         this.m_positionCount++;
         if(this.m_positionCount >= 36)
         {
            this.m_positionCount -= 36;
         }
         if(!_loc2_.isPopUp)
         {
            _loc2_.show();
            RenderControl.getInstance().addItem(FriendRenderControl.getInstance());
         }
         _loc2_.setActualSize(513,429);
         _loc2_.move((1000 - _loc2_.height) / 2 + 0 + Math.cos(-0.17444444444444446 * this.m_positionCount + 3.14) * 50,(560 - _loc2_.height) / 2 + 0 + Math.sin(-0.17444444444444446 * this.m_positionCount + 3.9250000000000003) * 50);
         return _loc2_;
      }
      
      public function closeWin(param1:String) : void
      {
         this.m_msgs.remove(param1);
         this.refreshIcon();
      }
      
      public function sendChatMsg_Group(param1:int, param2:String) : void
      {
         var _id:int = param1;
         var _msg:String = param2;
         if(GodCampControl.getInstance().godCampFuncData.myMemberData.memberType <= 2)
         {
            if(_msg == "集合")
            {
               _msg = "<1>";
            }
         }
         _local2 = new DataChatMsg();
         _local2.msgStr = _msg;
         _local2.playerID = _id;
         RiskChatRequest.send(_local2,null,function(param1:Object):void
         {
            var _loc3_:Number = Number(param1["code"]);
            var _loc5_:String = param1["content"];
            var _loc2_:String = param1["result"];
            var _loc6_:String = _loc5_;
            var _loc4_:int = int(_local2.playerID);
            Send.sendOrbmentMessage(_loc4_,_loc6_);
         },function():void
         {
         });
      }
      
      public function sendChatMsg_Private(param1:String, param2:DataChatMsg) : void
      {
         Send.sendMessage(param1,param2);
         var _loc3_:String = GameData.me.name + "|" + param2.msgStr + "|" + new Date().getTime();
         SharedUtil.saveMessageHistory(param1 + "_" + GameData.me.name,[_loc3_]);
      }
      
      public function receiverMessage(param1:ReceiveChatMsgData) : void
      {
         var _loc2_:String = null;
         var _loc3_:MessageWindowMinimizeIcon = null;
         if(NewGuideControl.getInstance().isInGuide())
         {
            return;
         }
         var _loc4_:Array = [];
         param1.m_sortTime = getTimer();
         if(param1.message && param1.message.channelId == 12)
         {
            _loc2_ = "for_barracks";
            afterReceiveBarracks(param1);
            return;
         }
         if(param1.roleName == GameData.me.name)
         {
            return;
         }
         _loc2_ = param1.roleName;
         if(this.m_msgs.containsKey(_loc2_))
         {
            _loc4_ = this.m_msgs.getValue(_loc2_) as Array;
         }
         else
         {
            _loc4_ = [0,_loc2_];
            this.m_msgs.put(_loc2_,_loc4_);
         }
         _loc4_.push(param1);
         if(this.m_wins.containsKey(_loc2_))
         {
            this.showChatMsgWhenPanelOpen(_loc2_,param1);
         }
         else
         {
            this.m_newMsg = true;
         }
         if(this.m_messageMinimizeIcon.containsKey(_loc2_))
         {
            _loc3_ = this.m_messageMinimizeIcon.getValue(_loc2_);
            _loc3_.startShining();
         }
         this.refreshIcon();
         SocialControl.getInstance().updateChat();
      }
      
      private function afterReceiveBarracks(param1:ReceiveChatMsgData) : void
      {
         Global.g_LocalEvents.dispatchEvent(new BarrackChatEvent("BarrackChatEvent_RECV_MSG",param1));
         SocialControl.getInstance().updateChat();
      }
      
      private function showChatMsgWhenPanelOpen(param1:String, param2:ReceiveChatMsgData) : void
      {
         var _loc3_:PanelMessage = this.m_wins.getValue(param1) as PanelMessage;
         _loc3_.pushMessage(param2,true);
         _loc3_.flushWaitMsgToSave();
         if(_loc3_.isPopUp == true)
         {
            this.m_msgs.remove(param1);
         }
      }
      
      private function refreshIcon() : void
      {
         var _loc2_:Array = null;
         var _loc4_:Array = null;
         var _loc1_:int = 0;
         if(this.m_msgs && this.m_msgs.size() > 0)
         {
            _loc2_ = m_msgs.keys();
            if(!this.m_icon)
            {
               this.m_icon = new MessageWindowMessageIcon();
               if(!m_icon.hasContent)
               {
                  m_icon = null;
                  return;
               }
               this.m_icon.x = 1000 - 230;
               this.m_icon.y = 560 - 110;
               if(LoadingConf.g_isMobile && !staticCFG.isHideScene())
               {
                  this.m_icon.x = 105;
                  this.m_icon.y = 140;
               }
               Global.g_SceneManager.addChildToScene(this.m_icon,9);
               this.m_icon.play();
            }
            this.m_icon.updateData(this.m_msgs);
            if(this.m_newMsg)
            {
               TweenControl.getInstance().addTween(this.m_icon);
               this.m_newMsg = false;
            }
            for each(var _loc3_:String in _loc2_)
            {
               if(!this.m_wins.containsKey(_loc3_))
               {
                  _loc4_ = m_msgs.getValue(_loc3_);
                  _loc1_ = 0;
                  if(_loc4_[2] && _loc4_[2] is ReceiveChatMsgData)
                  {
                     _loc1_ = int((_loc4_[2] as ReceiveChatMsgData).roleID);
                  }
                  if(m_messageMinimizeIcon.containsKey(_loc3_))
                  {
                     (m_messageMinimizeIcon.getValue(_loc3_) as MessageWindowMinimizeIcon).startShining();
                  }
               }
            }
         }
         else if(this.m_icon)
         {
            this.m_icon.updateData(this.m_msgs);
            Global.g_SceneManager.removeChildFromScene(this.m_icon,9);
            this.m_icon.stop();
            this.m_icon = null;
         }
         SocialControl.getInstance().updateChat();
      }
      
      public function removeChat(param1:String) : void
      {
         var _loc2_:PanelMessage = null;
         if(this.m_wins.containsKey(param1))
         {
            _loc2_ = this.m_wins.getValue(param1) as PanelMessage;
            if(_loc2_)
            {
               PopUpControl.removePopUp(_loc2_);
            }
            this.m_wins.remove(param1);
         }
      }
      
      public function removeFriend(param1:String) : void
      {
         var _loc2_:PanelMessage = null;
         if(this.m_wins.containsKey(param1))
         {
            _loc2_ = this.m_wins.getValue(param1) as PanelMessage;
            if(_loc2_)
            {
               PopUpControl.removePopUp(_loc2_);
            }
            this.m_wins.remove(param1);
         }
         if(this.m_msgs.containsKey(param1))
         {
            this.m_msgs.remove(param1);
         }
         this.refreshIcon();
      }
      
      public function getMessageMinimizeIcon(param1:String) : Boolean
      {
         return m_messageMinimizeIcon.containsKey(param1);
      }
      
      public function getMessage(param1:String) : Boolean
      {
         return m_msgs.containsKey(param1);
      }
      
      public function resetBtnState(param1:String) : void
      {
         var _loc2_:PanelMessage = this.m_wins.getValue(param1) as PanelMessage;
         if(!_loc2_)
         {
         }
      }
      
      public function getMessagePanel(param1:String) : PanelMessage
      {
         return this.m_wins.getValue(param1) as PanelMessage;
      }
      
      public function updateDMsclosedState(param1:int, param2:int) : void
      {
         var _loc4_:String = null;
         var _loc3_:PanelMessage = null;
         var _loc5_:Array = this.m_wins.keys();
         for each(_loc4_ in _loc5_)
         {
            _loc3_ = this.m_wins.getValue(_loc4_) as PanelMessage;
            if(_loc3_ && _loc3_.roleId == param1)
            {
               _loc3_.updateDMsclosedState(param2);
               return;
            }
         }
      }
      
      public function updateDMsclosedMenu(param1:Array) : void
      {
         var _loc3_:String = null;
         var _loc2_:PanelMessage = null;
         var _loc4_:Boolean = false;
         m_dmsclosedList = param1 ? param1 : [];
         var _loc6_:Array = this.m_wins.keys();
         for each(_loc3_ in _loc6_)
         {
            _loc2_ = this.m_wins.getValue(_loc3_) as PanelMessage;
            if(_loc2_)
            {
               _loc4_ = false;
               for each(var _loc5_:Array in param1)
               {
                  if(int(_loc5_[0]) == _loc2_.roleId)
                  {
                     _loc4_ = true;
                     break;
                  }
               }
               _loc2_.updateDMsclosedState(_loc4_ ? 1 : 0);
            }
         }
      }
      
      public function getDMsclosedState(param1:int) : Boolean
      {
         for each(var _loc2_:Array in m_dmsclosedList)
         {
            if(int(_loc2_[0]) == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function addMessage(param1:String, param2:DataChatMsg) : void
      {
         var _loc3_:PanelMessage = this.m_wins.getValue(param1) as PanelMessage;
         _loc3_.pushChatMessage(param2);
      }
      
      public function minimizeAllWindow() : void
      {
         var _loc2_:String = null;
         var _loc1_:PanelMessage = null;
         var _loc3_:Array = this.m_wins.keys();
         for each(_loc2_ in _loc3_)
         {
            _loc1_ = this.m_wins.getValue(_loc2_) as PanelMessage;
            if(_loc1_)
            {
               this.minimizeOneWindow(_loc2_,_loc1_,_loc1_.roleId);
            }
         }
      }
      
      public function openBarracksChat() : void
      {
         openWindow("for_barracks");
      }
      
      public function closeBarracksChat() : void
      {
      }
      
      public function addFilterChatMessage(param1:int) : void
      {
         this.m_filterPlayerList.push(param1);
         PromptControl.getInstance().autoDestroyText("本次登录屏蔽该玩家聊天频道信息");
      }
      
      public function removeFilterChatMessage(param1:*) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_filterPlayerList.length)
         {
            if(this.m_filterPlayerList[_loc2_] == param1)
            {
               this.m_filterPlayerList.splice(_loc2_,1);
               PromptControl.getInstance().autoDestroyText("取消屏蔽该玩家聊天频道信息");
               break;
            }
            _loc2_++;
         }
      }
      
      public function checkFilterChatMessage(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_filterPlayerList.length)
         {
            if(this.m_filterPlayerList[_loc2_] == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
   }
}

