package ui.messageWindow.chat
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.data.DataActionControl;
   import control.room.RoomControl;
   import control.ui.ChatMessageControl;
   import data.DataChatMsg;
   import data.GameData;
   import data.RoleData;
   import data.hunterSoul.HunterData;
   import data.hunterSoul.HunterDataModel;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import func.barracks.invite.BarracksInviteModule;
   import net.protocol.chat.Send;
   import render.IRenderItem;
   import ui.adventure.AdventureMapContorl;
   import ui.chat.ChatFace;
   import ui.chat.ChatUtils;
   import ui.commonComponent.ChatMsgStyle;
   import ui.mainUI.MainUIContorl;
   import ui.options.OptionsControl;
   import ui.prompt.PromptControl;
   import utils.StringUtil;
   
   public class FriendMsgItem extends Sprite implements IRenderItem
   {
      
      public static const SPECIAL_MESSAGE_SEND:String = "Send";
      
      public static const SPECIAL_MESSAGE_INVITE:String = "invite";
      
      public static const SPECIAL_TEAM_INVITE:String = "team_invite";
      
      public static const SPECIAL_MESSAGE_REJECT_INVITE:String = "reject_invite";
      
      public static const SPECIAL_MESSAGE_INVITE_BARRACKS:String = "invite_barracks";
      
      public static const SPECIAL_MESSAGE_CONFIRM_BARRACKS:String = "confirm_barracks";
      
      public static const SPECIAL_MESSAGE_REJECT_BARRACKS:String = "reject_barracks";
      
      public static const SPECIAL_MESSAGE_CONFIRM_GET_MEMBER:String = "confirm_get_member";
      
      public static const SPECIAL_MESSAGE_REJECT_GET_MEMBER:String = "reject_get_member";
      
      public static const SPECIAL_MESSAGE_RED_PACKET:String = "red_packet";
      
      public static const SPECIAL_MESSAGE_HELP_ENDURANCE_RACE:String = "help_enduranceRace";
      
      public static const REPLAY_IS_USEFULL:String = "usefull";
      
      public static const REPLAY_IS_NOTUSEFULL:String = "nusefull";
      
      public static const LEFT:int = -1;
      
      public static const RIGHT:int = 1;
      
      public var isRenderFace:Boolean;
      
      public var m_text:TextField;
      
      private var m_faceLayer:Sprite;
      
      private var m_chatMsgData:DataChatMsg;
      
      private var m_message:String;
      
      private var m_faceList:Array = [];
      
      private var stopRender:Boolean;
      
      private var _align:int;
      
      private var m_timeMessage:String;
      
      private var m_time:TextField;
      
      private var m_tip:TextField;
      
      private var m_chatMsgStyle:ChatMsgStyle;
      
      private var m_sign:Boolean;
      
      private var m_curRole:RoleData;
      
      public function FriendMsgItem()
      {
         super();
         this.init();
         mouseChildren = true;
         mouseEnabled = false;
         tabEnabled = false;
      }
      
      public function get chatMsgStyle() : ChatMsgStyle
      {
         return m_chatMsgStyle;
      }
      
      public function set chatMsgStyle(param1:ChatMsgStyle) : void
      {
         m_chatMsgStyle = param1;
      }
      
      private function init() : void
      {
         m_chatMsgStyle = new ChatMsgStyle();
         m_chatMsgStyle.contentColor = "000000";
         m_chatMsgStyle.textWidth = 170;
         m_chatMsgStyle.titleColor = "0033ff";
         this.m_text = new TextField();
         this.m_text.x = 16;
         this.m_text.y = 14;
         this.m_text.width = m_chatMsgStyle.textWidth;
         this.m_text.wordWrap = true;
         this.m_text.multiline = true;
         this.m_text.mouseEnabled = true;
         this.m_text.textColor = 0;
         this.m_text.autoSize = "none";
         m_text.type = "dynamic";
         m_text.addEventListener("link",onTextLinkHandler);
         addChild(this.m_text);
         this.m_time = new TextField();
         this.m_time.textColor = 16776960;
         m_time.addEventListener("click",onTextClick);
         m_time.addEventListener("link",onTextLinkHandler);
         this.addChild(this.m_time);
         this.m_tip = new TextField();
         this.m_tip.textColor = 16711680;
         this.addChild(m_tip);
         this.m_faceLayer = new Sprite();
         this.m_faceLayer.x = 16;
         this.m_faceLayer.y = 14;
         addChild(this.m_faceLayer);
      }
      
      private function onTextClick(param1:MouseEvent) : void
      {
         if(!m_sign)
         {
            return;
         }
         m_sign = false;
         param1.stopPropagation();
         OptionsControl.getInstance().showList(4,m_curRole);
         m_curRole = null;
      }
      
      private function clearLink() : void
      {
         this.m_text.htmlText = "<font color=\'#" + m_chatMsgStyle.contentColor + "\'>" + this.m_text.text + "</font>";
      }
      
      private function onTextLinkHandler(param1:TextEvent) : void
      {
         var _loc7_:DataChatMsg = null;
         var _loc3_:int = 0;
         var _loc13_:int = 0;
         var _loc12_:String = null;
         var _loc4_:int = 0;
         var _loc5_:HunterData = null;
         var _loc9_:int = 0;
         var _loc8_:String = null;
         var _loc11_:int = 0;
         var _loc2_:int = 0;
         var _loc10_:RoleData = null;
         m_sign = true;
         var _loc6_:Array = param1.text.split(/,/);
         if(_loc6_[0] == "Send")
         {
            Send.torchReq(int(_loc6_[1]));
         }
         else if(_loc6_[0] == "invite")
         {
            if(staticCFG.currentFightArea != 0)
            {
               PromptControl.getInstance().autoDestroyText("你正在战斗中，无法加入房间。");
               return;
            }
            if(RoomControl.getInstance().isInRoom)
            {
               PromptControl.getInstance().autoDestroyText("你已经在房间中，无法再次加入房间。");
               return;
            }
            _loc3_ = int(_loc6_[1]);
            if(!RoomControl.getInstance().checkGPEnough(_loc3_))
            {
               return;
            }
            if(this.isPumpkinAdventure(_loc3_))
            {
               AdventureMapContorl.ADVENTURE_MAP_TYPE = 1;
            }
            _loc13_ = int(_loc6_[2]);
            _loc12_ = _loc6_[3];
            _loc4_ = int(_loc6_[4]);
            PromptControl.getInstance().autoDestroyText("已发送加入房间申请");
            trace("从聊天中请求加入房间:",_loc13_,"pw:",_loc12_);
            _loc5_ = HunterDataModel.getInstance().getHunterDataByPassId(_loc3_);
            if(_loc5_ && _loc5_.palaceID != 2)
            {
               RoomControl.getInstance().openHunterSoulRoom(_loc5_.itemId);
            }
            RoomControl.getInstance().requestEnterRoom(_loc13_,_loc12_,_loc4_);
            MainUIContorl.getInstance().openPanel();
         }
         else if(_loc6_[0] == "reject_invite")
         {
            _loc7_ = new DataChatMsg();
            _loc7_.msgStr = GameData.me.name + "正在忙碌，无法加入你的船队。";
            _loc7_.playerName = GameData.me.name;
            ChatMessageControl.getInstance().sendChatMsg_Private(this.m_chatMsgData.playerName,_loc7_);
            _loc7_ = new DataChatMsg();
            _loc7_.msgStr = GameData.me.name + "拒绝了对方的邀请。";
            _loc7_.playerName = GameData.me.name;
            ChatMessageControl.getInstance().addMessage(this.m_chatMsgData.playerName,_loc7_);
         }
         else if(_loc6_[0] == "reject_barracks")
         {
            _loc7_ = new DataChatMsg();
            _loc7_.msgStr = GameData.me.name + "目前还不想加入你的神军营，赶紧邀请其他人加入吧。";
            _loc7_.playerName = GameData.me.name;
            ChatMessageControl.getInstance().sendChatMsg_Private(this.m_chatMsgData.playerName,_loc7_);
            _loc7_ = new DataChatMsg();
            _loc7_.msgStr = GameData.me.name + "拒绝了对方的邀请。";
            _loc7_.playerName = GameData.me.name;
            ChatMessageControl.getInstance().addMessage(this.m_chatMsgData.playerName,_loc7_);
         }
         else if(_loc6_[0] == "confirm_barracks")
         {
            _loc9_ = int(_loc6_[1]);
            _loc8_ = _loc6_[2];
            _loc11_ = int(_loc6_[3]);
            _loc2_ = int(_loc6_[4]);
            BarracksInviteModule.getInstance().answerEnterTeam(_loc9_,_loc8_,true,_loc11_,_loc2_);
         }
         else if(_loc6_[0] == "confirm_get_member")
         {
            _loc9_ = int(_loc6_[1]);
            _loc8_ = _loc6_[2];
            _loc11_ = int(_loc6_[3]);
            BarracksInviteModule.getInstance().answerIntoTeam(_loc9_,_loc8_,true,_loc11_);
         }
         else if(_loc6_[0] == "reject_get_member")
         {
            _loc7_ = new DataChatMsg();
            _loc7_.msgStr = GameData.me.name + "不想让你加入他的神军营，去寻找其他将军吧。";
            _loc7_.playerName = GameData.me.name;
            ChatMessageControl.getInstance().sendChatMsg_Private(this.m_chatMsgData.playerName,_loc7_);
            _loc7_ = new DataChatMsg();
            _loc7_.msgStr = GameData.me.name + "拒绝了对方的入营申请。";
            _loc7_.playerName = GameData.me.name;
            ChatMessageControl.getInstance().addMessage(this.m_chatMsgData.playerName,_loc7_);
         }
         else if(_loc6_.length == 2)
         {
            _loc10_ = new RoleData();
            _loc10_.id = _loc6_[0];
            _loc10_.name = _loc6_[1];
            m_curRole = _loc10_;
         }
         else
         {
            Send.getLingqu(int(_loc6_[1]));
         }
         dispatchEvent(param1);
         this.clearLink();
      }
      
      public function checkIsDangerous(param1:String) : Boolean
      {
         var _loc3_:int = 0;
         if(param1.indexOf("<a ") != -1)
         {
            return false;
         }
         var _loc2_:Array = ["借","换","账","密","码","号","卖"];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(param1.indexOf(_loc2_[_loc3_]) != -1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      private function getPlayerLink(param1:DataChatMsg) : String
      {
         return ChatUtils.getPlayerLink(param1);
      }
      
      private function getColorStr(param1:String, param2:String) : String
      {
         return StringUtil.format("<font color=\'#{0}\'>{1}</font>",param2,param1);
      }
      
      public function updataMsgItem(param1:DataChatMsg) : void
      {
         this.clearFace();
         this.m_chatMsgData = param1;
         ChatUtils.parseFaceInfo(this.m_chatMsgData);
         this.parseInfo();
         this.m_text.width = m_chatMsgStyle.textWidth;
         var _loc2_:String = ChatUtils.analysisMsg(this.m_message,m_chatMsgStyle.contentColor);
         this.m_text.htmlText = "<font size=\'12\' color=\'#" + m_chatMsgStyle.contentColor + "\'>" + _loc2_ + "</font>";
         if(m_chatMsgStyle.haveTime == false)
         {
            this.m_time.htmlText = getColorStr(getPlayerLink(m_chatMsgData) + "  ",m_chatMsgStyle.titleColor);
         }
         else
         {
            this.m_time.htmlText = getColorStr(getPlayerLink(m_chatMsgData) + "  " + this.m_timeMessage,m_chatMsgStyle.titleColor);
         }
         this.m_time.height = this.m_time.textHeight + 3;
         this.m_time.width = this.m_time.textWidth + 50;
         this.m_text.height = this.m_text.textHeight + 5;
         if(checkIsDangerous(this.m_message) && m_chatMsgData.playerName != GameData.me.name)
         {
            m_tip.width = 250;
            m_tip.htmlText = "<font size=\'12\' color=\'#FF0000\'>纯猫猫提醒你：\n不要轻信任何借号、换号、卖号的信息</font>";
            m_tip.y = m_text.y + m_text.textHeight + 3;
            m_tip.height = m_tip.textHeight + 3;
         }
         else
         {
            m_tip.htmlText = "";
            m_tip.height = 0;
         }
         if(this.m_chatMsgData.faceID.length > 0)
         {
            this.stopRender = false;
            this.isRenderFace = true;
            this.parseFace();
         }
         m_text.filters = m_chatMsgStyle.filter;
         if(m_chatMsgStyle.haveTime == false)
         {
            m_text.x = m_time.x + m_time.textWidth;
            m_text.y = m_time.y;
            m_faceLayer.x = m_time.x + m_time.textWidth;
            m_faceLayer.y = m_time.y;
            if(m_faceLayer.height > 0)
            {
               m_time.y = m_faceLayer.height - m_time.height;
               m_text.y = 0;
            }
            m_time.filters = m_chatMsgStyle.filter;
         }
      }
      
      private function parseInfo() : void
      {
         var _loc1_:Number = NaN;
         var _loc4_:String = null;
         var _loc5_:Date = null;
         var _loc3_:String = this.m_chatMsgData.msgStr;
         var _loc2_:Number = _loc3_.lastIndexOf("|");
         if(_loc2_ != -1)
         {
            _loc1_ = Number(Number(_loc3_.substr(_loc2_ + 1)) || new Date().getTime());
            _loc3_ = _loc3_.substr(0,_loc2_);
         }
         else
         {
            _loc1_ = new Date().getTime();
         }
         _loc5_ = new Date();
         _loc5_.setTime(_loc1_);
         _loc4_ = _loc5_.hours + ":" + (_loc5_.minutes > 9 ? _loc5_.minutes : "0" + _loc5_.minutes) + ":" + (_loc5_.seconds > 9 ? _loc5_.seconds : "0" + _loc5_.seconds);
         this.m_timeMessage = "<font size=\'13\'>" + _loc4_ + "</font>";
         this.m_message = _loc3_;
      }
      
      private function parseBackGround() : void
      {
         this.m_time.x = 12;
         this.m_time.y = 1;
         this.m_text.x = 23;
         this.m_text.y = 23;
         this.m_tip.x = 12;
         this.m_tip.y = 45;
         this.m_faceLayer.x = 23;
         this.m_faceLayer.y = 23;
      }
      
      private function parseFace() : void
      {
         var _loc3_:ChatFace = null;
         var _loc2_:Rectangle = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.m_chatMsgData.faceID.length)
         {
            _loc3_ = new ChatFace(Global.g_ResourcesManager,DataActionControl.getInstance(),this.m_chatMsgData.faceID[_loc1_]);
            _loc2_ = this.m_text.getCharBoundaries(int(this.m_chatMsgData.faceIndex[_loc1_]));
            if(_loc2_)
            {
               _loc3_.x = _loc2_.x + 13;
               _loc3_.y = _loc2_.y + 27;
            }
            this.m_faceLayer.addChild(_loc3_);
            this.m_faceList.push(_loc3_);
            _loc1_++;
         }
      }
      
      private function parseFaceNew() : void
      {
      }
      
      private function getSpaceNum(param1:int, param2:int, param3:String = " ") : String
      {
         var _loc8_:int = 0;
         var _loc11_:String = param3;
         var _loc10_:TextField = new TextField();
         _loc10_.text = _loc11_;
         var _loc6_:TextFormat = new TextFormat();
         _loc6_.size = param2;
         _loc6_.letterSpacing = null;
         _loc10_.setTextFormat(_loc6_);
         var _loc4_:Rectangle = _loc10_.getCharBoundaries(0);
         var _loc5_:int = _loc4_.width;
         var _loc9_:int = Math.ceil(param1 / _loc5_);
         var _loc7_:String = "";
         _loc8_ = 0;
         while(_loc8_ < _loc9_)
         {
            _loc7_ += _loc11_;
            _loc8_++;
         }
         return _loc7_;
      }
      
      public function set align(param1:int) : void
      {
         this._align = param1;
         this.parseBackGround();
      }
      
      public function get align() : int
      {
         return this._align;
      }
      
      private function clearFace() : void
      {
         var _loc1_:ChatFace = null;
         this.isRenderFace = false;
         this.stopRender = true;
         for each(_loc1_ in this.m_faceList)
         {
            this.m_faceLayer.removeChild(_loc1_);
            _loc1_.destroy();
         }
         this.m_faceList.length = 0;
         this.m_faceList = [];
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:ChatFace = null;
         if(this.stopRender)
         {
            return;
         }
         for each(_loc2_ in this.m_faceList)
         {
            _loc2_.refresh(param1);
         }
      }
      
      public function destroy() : void
      {
      }
      
      public function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void
      {
      }
      
      public function removeEffect(param1:int) : void
      {
      }
      
      public function get h() : Number
      {
         return 0;
      }
      
      public function get self() : DisplayObjectContainer
      {
         return null;
      }
      
      public function set h(param1:Number) : void
      {
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function isPumpkinAdventure(param1:int) : Boolean
      {
         if(param1 > 200000)
         {
            return true;
         }
         return false;
      }
   }
}

