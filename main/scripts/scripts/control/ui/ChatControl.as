package control.ui
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.HintTextControl;
   import control.TweenControl;
   import control.load.IProxyMsg;
   import data.DataChatMsg;
   import data.GameData;
   import data.HintTextData;
   import data.IroleData;
   import data.LogOnData;
   import data.propData.PropBaseData;
   import data.taskData.TaskTextReplacer;
   import event.GameEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import module.AbsModule;
   import ui.chat.ChatCfg;
   import ui.chat.ChatPanel;
   import ui.chat.output.ChatOutput;
   import ui.chat.output.TipChat;
   import ui.chat.screenScrollbar.ChatScreenScroll;
   import ui.chat.suosa.ChatSuosa;
   import ui.options.OptionsControl;
   import ui.prompt.PromptControl;
   import ui.sysRight.SysRightControl;
   import utils.DateManage;
   
   public final class ChatControl extends AbsModule
   {
      
      private static var m_instance:ChatControl;
      
      public static const ALL_CHANNEL:Array = [0,14,1,13,12,4];
      
      private var m_outputPanel:ChatOutput;
      
      private var m_backGround:Sprite;
      
      private var m_information:Sprite;
      
      private var m_front:Sprite;
      
      private var m_scroll:ChatScreenScroll;
      
      private var m_suona:ChatSuosa;
      
      private var m_sprite:Sprite;
      
      private var m_chatTip:TipChat;
      
      public var m_data:IroleData;
      
      private var m_replacer:TaskTextReplacer;
      
      private var m_chatPanel:ChatPanel;
      
      private var m_isOpened:Boolean;
      
      private var m_hasInit:Boolean = false;
      
      public var mobileEnter:Boolean;
      
      public var isMin:Boolean = false;
      
      public var lastInviteTime:int;
      
      public function ChatControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例出错");
         }
      }
      
      public static function getInstance() : ChatControl
      {
         if(m_instance == null)
         {
            m_instance = new ChatControl();
         }
         return m_instance;
      }
      
      override public function init() : void
      {
         loadSwf("ChatUI");
         m_replacer = new TaskTextReplacer();
      }
      
      override public function resetResource(param1:IProxyMsg) : void
      {
         super.resetResource(param1);
         m_chatPanel = new ChatPanel();
         m_chatPanel.show();
         if(m_isOpened)
         {
            initChat();
         }
      }
      
      public function get chatPanel() : ChatPanel
      {
         return m_chatPanel;
      }
      
      public function checkInviteCDTime() : Boolean
      {
         var _loc2_:int = DateManage.getInstance().getCheckedNowTime().time / 1000;
         var _loc1_:int = _loc2_ - this.lastInviteTime - 30;
         if(_loc1_ < 0)
         {
            PromptControl.getInstance().autoDestroyText(-_loc1_ + "秒后才可进行组队邀请喊话");
            return false;
         }
         return true;
      }
      
      public function promptInChatSystem(param1:String) : void
      {
         var _loc2_:DataChatMsg = new DataChatMsg();
         _loc2_.channelId = 5;
         _loc2_.msgStr = param1;
         ChatControl.getInstance().addChatMsg(_loc2_);
      }
      
      public function initChat() : void
      {
         if(m_hasInit)
         {
            return;
         }
         if(!m_chatPanel)
         {
            if(!m_isOpened)
            {
               init();
               m_isOpened = true;
            }
            return;
         }
         ChatCfg.initChatColor();
         initUI();
         sendOtherModules();
         m_hasInit = true;
      }
      
      public function setChatPanelVisible(param1:Boolean) : void
      {
         if(m_backGround)
         {
            m_backGround.visible = param1;
         }
         if(m_information)
         {
            m_information.visible = param1;
         }
         if(m_front)
         {
            m_front.visible = param1;
         }
         if(m_scroll)
         {
            m_scroll.visible = param1;
         }
         if(m_suona)
         {
            m_suona.visible = param1;
         }
         if(m_sprite)
         {
            m_sprite.visible = param1;
         }
         if(m_chatTip)
         {
            m_chatTip.visible = param1;
         }
      }
      
      public function resetVisible() : void
      {
         if(!m_backGround)
         {
            return;
         }
         if(staticCFG.GameArea == 1 || Boolean(staticCFG.isCommonArea()))
         {
            m_backGround.visible = true;
            m_information.visible = true;
            m_front.visible = true;
            m_scroll.visible = true;
            m_suona.visible = true;
            m_sprite.visible = true;
            m_chatTip.visible = true;
         }
         else
         {
            m_backGround.visible = false;
            m_information.visible = false;
            m_front.visible = false;
            m_scroll.visible = false;
            m_suona.visible = false;
            m_sprite.visible = false;
            m_chatTip.visible = false;
         }
      }
      
      private function sendOtherModules() : void
      {
         Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_PLAYER_DETAIL_DATA",LogOnData.gID));
      }
      
      private function initUI() : void
      {
         m_sprite = new Sprite();
         m_sprite.x = 0;
         m_sprite.y = 190;
         Global.g_SceneManager.addChildToScene(m_sprite,8);
         m_scroll = new ChatScreenScroll();
         m_suona = new ChatSuosa();
         m_suona.mouseEnabled = false;
         m_chatTip = new TipChat();
         m_backGround = new Sprite();
         m_front = new Sprite();
         m_information = new Sprite();
         m_information.addEventListener("click",onMouseClickHandler);
         m_sprite.addChild(m_backGround);
         m_sprite.addChild(m_information);
         m_sprite.addChild(m_front);
         m_outputPanel = new ChatOutput();
         m_chatPanel.replaceOutputPanel(m_outputPanel);
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         closeAllPopup();
         onTextEventSend();
      }
      
      public function addChildToBackGround(param1:DisplayObject) : void
      {
         if(m_backGround)
         {
            m_backGround.addChild(param1);
         }
      }
      
      public function addChildToInformation(param1:DisplayObject) : void
      {
         if(m_information)
         {
            m_information.addChild(param1);
         }
      }
      
      public function addChildToFront(param1:DisplayObject) : void
      {
         if(m_front)
         {
            m_front.addChild(param1);
         }
      }
      
      public function onEnterSend(param1:Boolean, param2:String = "") : void
      {
         if(m_chatPanel)
         {
            m_chatPanel.onEnterSend(param1,param2);
         }
      }
      
      public function makeHintMsg(param1:int) : String
      {
         var _loc2_:HintTextData = HintTextControl.getInstance().getHintTextById(param1);
         if(_loc2_ == null)
         {
            return "";
         }
         return m_replacer.replaceFormat(_loc2_.text,param1.toString());
      }
      
      public function makeUserDefinedMsg(param1:int, param2:Array) : String
      {
         var _loc5_:int = 0;
         var _loc3_:HintTextData = HintTextControl.getInstance().getHintTextById(param1);
         if(_loc3_ == null)
         {
            return "";
         }
         var _loc6_:String = m_replacer.replaceFormat(_loc3_.text,param1.toString());
         var _loc4_:String = "";
         _loc5_ = 0;
         while(_loc5_ < param2.length)
         {
            _loc4_ = "$" + (_loc5_ + 1).toString();
            while(_loc6_.indexOf(_loc4_) != -1)
            {
               _loc6_ = _loc6_.replace(_loc4_,param2[_loc5_]);
            }
            _loc5_++;
         }
         return _loc6_;
      }
      
      public function sendUserDefinedChannelMsg(param1:int, param2:String, param3:PropBaseData) : void
      {
         if(m_chatPanel)
         {
            m_chatPanel.sendUserDefinedChannelMsg(param1,param2,param3);
         }
      }
      
      public function onTextEventSend() : void
      {
         if(m_data)
         {
            OptionsControl.getInstance().showList(4,m_data);
            m_data = null;
         }
      }
      
      public function minOrMaxHandler(param1:int, param2:Boolean = false) : void
      {
         this.isMin = param2;
         if(m_outputPanel)
         {
            m_outputPanel.handlerMinOrMax(param1,!param2);
         }
         if(m_suona)
         {
            m_suona.visible = !param2;
         }
      }
      
      public function addChatMsg(param1:DataChatMsg) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(!m_chatPanel)
         {
            return;
         }
         if(param1.shareId == 0 && param1.channelId == 0 && m_chatPanel.getChannelEnabled(param1.channelId) || param1.shareId > 0 && m_chatPanel.getChannelEnabled(param1.shareId))
         {
            return;
         }
         if(GameData.g_blackList.containsKey(param1.playerName))
         {
            return;
         }
         if(param1.channelId == 5)
         {
            if(param1.msgStr.length <= 15)
            {
               SysRightControl.getInstance().addSysPrompt(param1.msgStr);
               return;
            }
         }
         if(param1.channelId == 8)
         {
            m_scroll.x = 330;
            m_scroll.y = 50;
            m_scroll.addScrollMsg(param1);
            return;
         }
         if(param1.channelId == 9)
         {
            m_suona.clear();
            m_suona.addSuosaMsg(param1);
            m_sprite.addChild(m_suona);
            if(GameData.g_isClassicMode)
            {
               m_suona.x = 28;
               m_suona.y = 216 - m_suona.height;
            }
            else
            {
               m_suona.x = 28;
               m_suona.y = 198;
            }
            TweenControl.getInstance().addTween(m_suona);
            return;
         }
         if(m_outputPanel)
         {
            m_outputPanel.addChatMsg(param1);
         }
      }
      
      public function addChatStrMsg(param1:String, param2:int = 5, param3:Array = null) : void
      {
         if(m_outputPanel)
         {
            m_outputPanel.addSysTipMsg(param1,param2,param3);
         }
      }
      
      public function setOutChannel(param1:int) : void
      {
         if(m_outputPanel)
         {
            m_outputPanel.setOutChannel(param1);
         }
      }
      
      public function addErrorMsg(param1:int) : void
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case 1:
               _loc2_ = "您说的太快了，请先歇歇。";
               break;
            case 2:
               _loc2_ = "你没有加入队伍，无法使用队伍频道";
               break;
            case 3:
               _loc2_ = "发送失败，该用户已下线";
               break;
            case 4:
               _loc2_ = "不可以给自己发消息";
               break;
            case 5:
               _loc2_ = "发送失败，您的精力值不足";
               break;
            case 6:
               _loc2_ = "喇叭发送失败，喇叭队列过长";
               break;
            case 7:
               _loc2_ = "发送失败，您的喇叭数量不足";
               break;
            case 8:
               _loc2_ = "您尚未加入帮会，无法使用帮会频道";
               break;
            case 9:
               _loc2_ = "发送失败，您在对方黑名单中";
               break;
            case 10:
               _loc2_ = "您的消息长度超过限制";
               break;
            case 21:
               PromptControl.getInstance().autoDestroyText("对方不在线，你发送的信息对方无法收到。");
               return;
            case 22:
               return;
            case 210:
               return;
            default:
               throw Error("got unknow chat err code!!!");
         }
         if(m_outputPanel)
         {
            m_outputPanel.addSysTipMsg(_loc2_,5);
         }
      }
      
      public function showGoodsTip(param1:PropBaseData) : void
      {
         if(param1 == null)
         {
            return;
         }
         m_chatTip.update(param1);
         m_chatTip.x = mouseX + 10;
         m_chatTip.y = mouseY - m_chatTip.height - 10;
      }
      
      public function getTipGood() : PropBaseData
      {
         return m_chatTip.getTipData();
      }
      
      public function closeTip() : void
      {
         return m_chatTip.close();
      }
      
      public function addInputGoods(param1:PropBaseData) : void
      {
         if(m_chatPanel)
         {
            m_chatPanel.addGoodsMsg(param1);
         }
      }
      
      public function addInputPrivateStr(param1:String) : void
      {
         if(m_chatPanel)
         {
            m_chatPanel.addPrivateStr(param1);
         }
      }
      
      public function clrInputPrivateStr() : void
      {
         if(m_chatPanel)
         {
            m_chatPanel.clrPrivateStr();
         }
      }
      
      public function addStr(param1:String) : void
      {
         if(m_chatPanel)
         {
            m_chatPanel.addStr(param1);
         }
      }
      
      public function setInputFocus() : void
      {
         if(m_chatPanel)
         {
            m_chatPanel.setInputFocus();
         }
      }
      
      public function isInputFocus() : Boolean
      {
         if(m_chatPanel)
         {
            return m_chatPanel.isInputFocus();
         }
         return false;
      }
      
      public function get outputPanel() : ChatOutput
      {
         return m_outputPanel;
      }
      
      public function clear() : void
      {
         if(m_outputPanel)
         {
            m_outputPanel.clear();
         }
      }
      
      public function closeAllPopup() : void
      {
         m_chatPanel.closeAllPopup();
      }
      
      public function getScroll() : MovieClip
      {
         if(this.m_chatPanel)
         {
            return this.m_chatPanel.mcUI["fla_mcScroll"];
         }
         return null;
      }
      
      public function setChoseBoxVisible(param1:Boolean) : void
      {
         m_chatPanel.setMainBoxVisible(param1);
         m_chatPanel.chatChanelChoseSetBoxVisible(param1);
      }
      
      public function systemSetChannel(param1:int) : void
      {
         m_chatPanel.systemSetChannel(param1);
      }
   }
}

