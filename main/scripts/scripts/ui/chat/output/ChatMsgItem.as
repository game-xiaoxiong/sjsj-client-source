package ui.chat.output
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.data.DataActionControl;
   import control.gp.GPControl;
   import control.room.RoomControl;
   import control.ui.ChatControl;
   import data.DataChatMsg;
   import data.RoleData;
   import data.hunterSoul.HunterData;
   import data.hunterSoul.HunterDataModel;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import func.kingdom.KingdomModule;
   import func.kingdom.PlayerKingdomControl;
   import func.kingdom.other.OtherKingdomModule;
   import func.shootGame.ShootGameControl;
   import func.testQuestion.LiuShanQuestionModule;
   import newFunc.redPacket.RedPacketControl;
   import newFunc.scorpion.scorpionControl;
   import render.IRenderItem;
   import ui.adventure.AdventureMapContorl;
   import ui.chat.ChatFace;
   import ui.chat.ChatUtils;
   import ui.mainUI.MainUIContorl;
   import ui.options.OptionsControl;
   import ui.prompt.PromptControl;
   import utils.ColorTool;
   
   public final class ChatMsgItem extends Sprite implements IRenderItem
   {
      
      private var m_tf:TextField;
      
      public var isUser:Boolean;
      
      public var isRenderFace:Boolean;
      
      private var m_chatData:DataChatMsg;
      
      private var m_faceLayer:Sprite;
      
      private var m_faceList:Array;
      
      private var m_sign:Boolean;
      
      public function ChatMsgItem()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         mouseEnabled = false;
         tabChildren = false;
         m_faceList = [];
         m_tf = new TextField();
         m_tf.type = "dynamic";
         m_tf.width = 250;
         m_tf.textColor = 16777215;
         m_tf.multiline = true;
         m_tf.wordWrap = true;
         m_tf.filters = ColorTool.BLACK_BORDER;
         addChild(m_tf);
         m_tf.addEventListener("click",stopProgro);
         m_tf.addEventListener("link",onTextLinkHandler);
         m_tf.height = 10;
         m_faceLayer = new Sprite();
         addChild(m_faceLayer);
      }
      
      private function stopProgro(param1:MouseEvent) : void
      {
         if(!m_sign)
         {
            return;
         }
         m_sign = false;
         param1.stopPropagation();
         OptionsControl.getInstance().showList(4,ChatControl.getInstance().m_data);
         ChatControl.getInstance().m_data = null;
      }
      
      private function onTextLinkHandler(param1:TextEvent) : void
      {
         var _loc2_:RoleData = null;
         var _loc3_:PropBaseData = null;
         m_sign = true;
         var _loc4_:Array = param1.text.split(/,/);
         trace("textArr[ 0 ]:" + _loc4_[0]);
         if(_loc4_[0] == "GAMETEXT")
         {
            switch(int(_loc4_[1]))
            {
               case 3401:
               case 3402:
               case 3403:
               case 3404:
                  GPControl.getInstance().openQuickPayPanel();
                  break;
               case 3701:
               case 3702:
               case 3703:
               case 3704:
                  break;
               case 3801:
                  LiuShanQuestionModule.getInstance().openPanel();
                  break;
               case 3802:
                  _loc2_ = m_chatData.playerArr[0];
                  PlayerKingdomControl.getInstance().setFriendData(_loc2_);
                  OtherKingdomModule.getInstance().openView(_loc2_.id);
                  break;
               case 4001:
                  KingdomModule.getInstance().openPanel();
                  break;
               case 4020:
               case 4021:
               case 4022:
               case 4023:
               case 4024:
               case 4035:
                  break;
               case 4061:
               case 4062:
                  ShootGameControl.getInstance().openPanel(1);
            }
         }
         else if(_loc4_.length == 2 && _loc4_[0] != "red_packet")
         {
            _loc2_ = new RoleData();
            _loc2_.id = _loc4_[0];
            _loc2_.name = _loc4_[1];
            ChatControl.getInstance().m_data = _loc2_;
         }
         else if(_loc4_[0] == "team_invite")
         {
            onEnterTeam(_loc4_);
         }
         else if(_loc4_[0] == "red_packet")
         {
            RedPacketControl.getInstance().openRedPacketMainPanel();
         }
         else if(_loc4_[0] == "help_enduranceRace")
         {
            scorpionControl.getInstance().openEnduranceRacePanel(100);
         }
         else
         {
            _loc3_ = ChatControl.getInstance().getTipGood();
            if(_loc3_ != m_chatData.goodsArr[param1.text])
            {
               ChatControl.getInstance().showGoodsTip(m_chatData.goodsArr[param1.text]);
            }
            else
            {
               ChatControl.getInstance().closeTip();
            }
         }
         ChatControl.getInstance().outputPanel.stopMouseEvent = true;
      }
      
      private function onEnterTeam(param1:Array) : void
      {
         if(staticCFG.currentFightArea != 0)
         {
            PromptControl.getInstance().autoDestroyText("你正在战斗中，无法加入房间");
            return;
         }
         if(RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("你已经在房间中，无法再次加入房间");
            return;
         }
         var _loc2_:int = int(param1[1]);
         if(!RoomControl.getInstance().checkGPEnough(_loc2_))
         {
            return;
         }
         if(this.isPumpkinAdventure(_loc2_))
         {
            AdventureMapContorl.ADVENTURE_MAP_TYPE = 1;
         }
         var _loc6_:int = int(param1[2]);
         var _loc5_:String = param1[3];
         var _loc3_:int = int(param1[4]);
         PromptControl.getInstance().autoDestroyText("已发送加入房间申请");
         trace("从聊天中请求加入房间:",_loc6_,"pw:",_loc5_);
         var _loc4_:HunterData = HunterDataModel.getInstance().getHunterDataByPassId(_loc2_);
         if(_loc4_ && _loc4_.palaceID != 2)
         {
            RoomControl.getInstance().openHunterSoulRoom(_loc4_.itemId);
         }
         RoomControl.getInstance().requestEnterRoom(_loc6_,_loc5_,_loc3_);
         MainUIContorl.getInstance().openPanel();
      }
      
      public function isPumpkinAdventure(param1:int) : Boolean
      {
         if(param1 > 200000)
         {
            return true;
         }
         return false;
      }
      
      public function updataMsgData(param1:DataChatMsg) : void
      {
         var _loc2_:String = null;
         var _loc4_:int = 0;
         var _loc3_:String = null;
         clearFace();
         m_chatData = param1;
         isUser = true;
         ChatUtils.checkGoodsMsg(m_chatData);
         ChatUtils.checkPlayerMsg(m_chatData);
         ChatUtils.parseFaceInfo(m_chatData);
         _loc2_ = ChatUtils.getPrefixStr(m_chatData);
         m_tf.htmlText = _loc2_;
         _loc4_ = m_tf.text.length;
         _loc3_ = _loc2_ + ChatUtils.analysisMsg(m_chatData.msgStr);
         m_tf.htmlText = "<font size=\'12\'>.";
         m_tf.htmlText = _loc3_;
         m_tf.height = m_tf.textHeight + 4;
         adjustFace(_loc4_);
      }
      
      protected function adjustFace(param1:uint) : void
      {
         var _loc3_:ChatFace = null;
         var _loc2_:Rectangle = null;
         if(m_chatData.faceID.length > 0)
         {
            isRenderFace = true;
         }
         var _loc4_:int = 0;
         while(_loc4_ < m_chatData.faceID.length)
         {
            _loc3_ = new ChatFace(Global.g_ResourcesManager,DataActionControl.getInstance(),m_chatData.faceID[_loc4_]);
            _loc2_ = m_tf.getCharBoundaries(param1 + int(m_chatData.faceIndex[_loc4_]));
            if(_loc2_)
            {
               _loc3_.x = _loc2_.x + 13;
               _loc3_.y = _loc2_.y + 32;
            }
            m_faceLayer.addChild(_loc3_);
            m_faceList.push(_loc3_);
            _loc4_++;
         }
      }
      
      private function clearFace() : void
      {
         var _loc1_:ChatFace = null;
         isRenderFace = false;
         for each(_loc1_ in m_faceList)
         {
            m_faceLayer.removeChild(_loc1_);
            _loc1_.destroy();
         }
         if(m_chatData)
         {
            m_chatData.destroy();
            m_chatData = null;
         }
         m_faceList.length = 0;
         m_faceList = null;
         m_faceList = [];
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:ChatFace = null;
         for each(_loc2_ in m_faceList)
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
      
      public function getTextH() : Number
      {
         return this.m_tf.textHeight;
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
   }
}

