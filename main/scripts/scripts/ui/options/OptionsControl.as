package ui.options
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import control.ui.ChatControl;
   import control.ui.ChatMessageControl;
   import control.ui.SocialControl;
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import data.friendData.FriendRoleData;
   import data.soul.SoulModel;
   import data.vip.VipLevelXmlData;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.invite.BarracksInviteModule;
   import func.barracks.protocal.GodCampSend;
   import func.kingdom.PlayerKingdomControl;
   import func.kingdom.other.OtherKingdomModule;
   import net.protocol.chat.Send;
   import net.protocol.handBook.Send;
   import net.protocol.pk.Send;
   import signal.SignalManager;
   import ui.activity.PromptMsgCanCallBack;
   import ui.base.UIFactory;
   import ui.mainUI.MainUIContorl;
   import ui.masterApprentice.MasterApprenticeSend;
   import ui.options.factory.FactoryCityFilter;
   import ui.options.factory.FactoryInstanceFilter;
   import ui.options.factory.FactoryPKFilter;
   import ui.otherPlayerInfo.OtherPlayerInfoControl;
   import ui.prompt.PromptControl;
   import ui.room.pk3.PK3ChannelControler;
   import ui.social.BlacklistDeleteMsgBoxImp;
   import ui.social.FriendDeleteMsgBoxImp;
   
   public final class OptionsControl
   {
      
      public static const KSCAN:uint = 1;
      
      public static const KINVI:uint = 8;
      
      public static const KADDF:uint = 12;
      
      public static const KREFR:uint = 13;
      
      public static const KREBA:uint = 15;
      
      public static const KPRFR:uint = 16;
      
      public static const KSHED:uint = 18;
      
      public static const KINPK:uint = 21;
      
      public static const IVROOM:uint = 26;
      
      public static const HANDBOOK:uint = 27;
      
      public static const KINGDOM:uint = 28;
      
      public static const TEMOJI:uint = 29;
      
      public static const MASTER:uint = 30;
      
      public static const APPRENTICE:uint = 31;
      
      public static const REMOVE_MASTER_APPRENTICE:uint = 32;
      
      public static const FORCE_REMOVE_MASTER_APPRENTICE:uint = 33;
      
      public static const SHOW_RELATION_VIEW:uint = 34;
      
      public static const INTIMACY_RELATION:uint = 35;
      
      public static const REMOVE_FRIEND_RELATION:uint = 39;
      
      public static const GIVE_GIFT:uint = 40;
      
      public static const FILTER_CHAT_MESSAGE:uint = 41;
      
      public static const RECEIVE_CHAT_MESSAGE:uint = 42;
      
      public static const KICK_MEMBER:uint = 101;
      
      public static const SET_POS:uint = 102;
      
      public static const INVITE_MEMBER:int = 103;
      
      private static var g_instance:OptionsControl;
      
      private var m_itemsDic:Dictionary;
      
      private var m_filter:IFilter;
      
      private var m_options:OptionsDisplay;
      
      private var m_region:uint = 0;
      
      private var m_role:IroleData;
      
      private var m_firstClickState:Boolean;
      
      private var m_listState:Boolean;
      
      private var m_friendData:FriendRoleData;
      
      public function OptionsControl()
      {
         super();
         initDic();
         initEvent();
      }
      
      public static function getInstance() : OptionsControl
      {
         if(!g_instance)
         {
            g_instance = new OptionsControl();
         }
         return g_instance;
      }
      
      public function showList(param1:uint, param2:IroleData) : void
      {
         if(!GameData.me)
         {
            return;
         }
         if(param2 == null)
         {
            return;
         }
         if(param2.name == GameData.me.name)
         {
            return;
         }
         if(param2.id <= 0 || param2.name == "忍者猫" || param2.name == "猫猫提示")
         {
            return;
         }
         m_firstClickState = true;
         m_listState = true;
         m_role = param2;
         if(m_role.id == GameData.g_id)
         {
            m_region = 1;
         }
         else
         {
            m_region = param1;
         }
         if(!m_options)
         {
            m_options = new OptionsDisplay();
         }
         m_options.showList(getItems());
         if(!m_options.parent)
         {
            Global.g_SceneManager.addChildToScene(m_options,10);
            Global.g_Stage.addEventListener("click",optionsStageClickHandler,true);
         }
         layoutOptions();
      }
      
      private function initEvent() : void
      {
         SignalManager.siOptionsHideList.add(hideList);
      }
      
      public function hideList() : void
      {
         if(!m_listState)
         {
            return;
         }
         m_listState = false;
         m_options.clearList();
         if(m_options.parent)
         {
            m_options.parent.removeChild(m_options);
         }
         Global.g_Stage.removeEventListener("click",optionsStageClickHandler,true);
         if(!ChatControl.getInstance().isInputFocus())
         {
            Global.g_Stage.focus = null;
         }
      }
      
      private function optionsStageClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.target is TextField && (param1.target as TextField).parent == m_options)
         {
            _loc2_ = int((param1.target as TextField).name);
            hideList();
            selectItemHandler(_loc2_);
         }
         else
         {
            hideList();
         }
      }
      
      private function getItems() : Array
      {
         switch(int(staticCFG.GameArea) - 1)
         {
            case 0:
            case 7:
               this.m_filter = new FactoryCityFilter(m_region);
               break;
            case 1:
               this.m_filter = new FactoryInstanceFilter(m_region);
               break;
            case 2:
               this.m_filter = new FactoryPKFilter(m_region);
         }
         if(m_filter)
         {
            return m_filter.getFilterItems(m_itemsDic,m_role);
         }
         return null;
      }
      
      private function layoutOptions() : void
      {
         if(!m_options.stage)
         {
            return;
         }
         if(m_options.stage.mouseX + m_options.width > 1000)
         {
            m_options.x = 1000 - m_options.width;
         }
         else
         {
            m_options.x = m_options.stage.mouseX;
         }
         if(m_options.stage.mouseY + m_options.height > 560)
         {
            m_options.y = 560 - m_options.height;
         }
         else
         {
            m_options.y = m_options.stage.mouseY;
         }
      }
      
      public function selectItemHandler(param1:int) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         _loc2_ = null;
         switch(param1)
         {
            case 1:
               scanHandler(m_role);
               break;
            case 8:
               inviteTeamHandler(m_role);
               break;
            case 12:
               addFriendHandler(m_role.name,m_role.id);
               break;
            case 13:
               delFriendHandler(m_role);
               break;
            case 15:
               delBlacklistHandler(m_role);
               break;
            case 16:
               privateChatHandler(m_role.name,m_role.id);
               break;
            case 18:
               shieldHandler(m_role);
               break;
            case 21:
               singlePKHandler(m_role.id);
               break;
            case 27:
               if(m_role.id)
               {
                  net.protocol.handBook.Send.requestOthersHandBookInfo(m_role.id);
               }
               break;
            case 28:
               if(m_role.id)
               {
                  PlayerKingdomControl.getInstance().setFriendData(m_role);
                  OtherKingdomModule.getInstance().openView(m_role.id);
               }
               break;
            case 101:
               if(m_role)
               {
                  kickMemberHandler(this.m_role.name);
               }
               break;
            case 102:
               GodCampControl.getInstance().alterPosPanel(m_role as PlayerData);
               break;
            case 103:
               BarracksInviteModule.getInstance().requestEnterTeam(this.m_role.id,this.m_role.account,1);
               break;
            case 29:
               if(MainUIContorl.getInstance().mainUIView)
               {
                  MainUIContorl.getInstance().mainUIView.showFunnyPanel(this.m_role.name);
               }
               break;
            case 30:
               MasterApprenticeSend.sendApply(2,this.m_role.id);
               break;
            case 31:
               MasterApprenticeSend.sendApply(1,this.m_role.id);
               break;
            case 32:
               MasterApprenticeSend.sendDissolveRelation(1,this.m_role.id);
               break;
            case 33:
               _loc2_ = new PromptMsgCanCallBack("是否确认要强制解除师徒关系？(强制解除后你将在<font color=\'#000000\'>七天内</font>无法再建立师徒关系）","提示",3);
               _loc2_.yesLabel = "确定";
               _loc2_.yesCallBack = doForceDissolveRation;
               _loc2_.noLabel = "取消";
               PromptWindowControl.getInstance().prompt(_loc2_);
               break;
            case 34:
               SocialControl.getInstance().openRelationPanel(this.m_role.id);
               break;
            case 35:
               SocialControl.getInstance().openApplyRelationPanel(this.m_role);
               break;
            case 39:
               m_friendData = GameData.g_friendList.getValue(this.m_role.name);
               if(m_friendData)
               {
                  _loc2_ = new PromptMsgCanCallBack("是否确认要和玩家【<font color=\'#ff0000\'>" + this.m_role.name + "</font>】解除<font color=\'#ff0000\'>" + FriendRoleData.RELATION[this.m_friendData.relation] + "关系</font>？","提示",3);
                  _loc2_.yesLabel = "确定";
                  _loc2_.yesCallBack = doDissolveRation;
                  _loc2_.noLabel = "取消";
                  PromptWindowControl.getInstance().prompt(_loc2_);
               }
               break;
            case 40:
               SocialControl.getInstance().openGiveGiftPanel(this.m_role);
               break;
            case 41:
               ChatMessageControl.getInstance().addFilterChatMessage(this.m_role.id);
               break;
            case 42:
               ChatMessageControl.getInstance().removeFilterChatMessage(this.m_role.id);
         }
      }
      
      public function doDissolveRation() : void
      {
         MasterApprenticeSend.sendDissolveRelation(m_friendData.relation,this.m_role.id);
      }
      
      public function doForceDissolveRation() : void
      {
         MasterApprenticeSend.sendDissolveRelation(1,this.m_role.id,1);
      }
      
      public function scanHandler(param1:IroleData) : void
      {
         OtherPlayerInfoControl.getInstance().showPlayerInfo(param1);
      }
      
      public function inviteTeamHandler(param1:IroleData) : void
      {
         if(RoomControl.getInstance().stateData.panelPosition == 1)
         {
            if(GodCampControl.getInstance().checkSomeOneIsInCamp(param1.id) == false)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("只能邀请同一个神军营的好友");
               return;
            }
         }
         else if(PK3ChannelControler.checkIsPK3Room(RoomControl.getInstance().stateData.roomType))
         {
            if((param1 as PlayerData).country != GameData.me.country)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("只能邀请同一个国家的好友");
               return;
            }
         }
         net.protocol.chat.Send.requestInviteToRoom(param1.id);
         trace("邀请",param1.id," 加入房间");
      }
      
      public function addFriendHandler(param1:String, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc6_:VipLevelXmlData = null;
         if(param2 < 0)
         {
            PromptControl.getInstance().autoDestroyText("添加失败，对方不在线");
            return;
         }
         var _loc4_:int = int(GameData.g_friendList.values().length);
         var _loc5_:int = 100;
         if(_loc4_ > 100)
         {
            if(GameData.me.vipStatus == 1)
            {
               _loc3_ = int(GameData.me.vipLevel);
               _loc6_ = GameData.g_vipLvKeyBox.getValue(_loc3_);
               if(_loc6_)
               {
                  _loc5_ = _loc6_.friendMax;
               }
            }
            if(_loc4_ >= _loc5_)
            {
               PromptControl.getInstance().autoDestroyText("添加失败，您的好友人数已经达到上限");
               return;
            }
         }
         if(GameData.g_friendList.containsKey(param1))
         {
            PromptControl.getInstance().autoDestroyText("添加失败，对方已经是您的好友了");
            return;
         }
         net.protocol.chat.Send.addFriend(param2);
      }
      
      public function delFriendHandler(param1:IroleData) : void
      {
         var _loc2_:FriendDeleteMsgBoxImp = new FriendDeleteMsgBoxImp(param1);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function delBlacklistHandler(param1:IroleData) : void
      {
         var _loc2_:BlacklistDeleteMsgBoxImp = new BlacklistDeleteMsgBoxImp(param1);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function kickMemberHandler(param1:String) : void
      {
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack("是否确认要将<font color=\'#FF0000\'>" + param1 + "</font>踢出军营？","提示",3);
         _loc2_.yesLabel = "确定";
         _loc2_.yesCallBack = doKickMemberHandler;
         _loc2_.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function doKickMemberHandler() : void
      {
         GodCampSend.requestKickSoldier(m_role.id);
      }
      
      public function privateChatHandler(param1:String, param2:int) : void
      {
         ChatMessageControl.getInstance().openWindow(param1,param2);
      }
      
      public function shieldHandler(param1:IroleData) : void
      {
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack("是否确认要拉黑<font color=\'#FF0000\'>" + this.m_role.name + "</font>？(拉黑后双方的亲密度被清空）","提示",3);
         _loc2_.yesLabel = "确定";
         _loc2_.yesCallBack = doShieldHandler;
         _loc2_.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function doShieldHandler() : void
      {
         var _loc1_:IroleData = this.m_role;
         if(GameData.g_blackList.containsKey(_loc1_.name))
         {
            PromptControl.getInstance().autoDestroyText("该玩家已在你黑名单中");
            return;
         }
         if(_loc1_.id > 0)
         {
            net.protocol.chat.Send.sendFriendDis(_loc1_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("该玩家不在线");
         }
      }
      
      public function singlePKHandler(param1:int) : void
      {
         if(!GameData.me)
         {
            return;
         }
         if(GameData.me.level < 1)
         {
            PromptControl.getInstance().autoDestroyText("等级低于1级，不能进行切磋");
            return;
         }
         if(staticCFG.GameArea != 1)
         {
            PromptControl.getInstance().autoDestroyText("您所在的区域无法进行切磋");
            return;
         }
         if(staticCFG.GameArea == 3)
         {
            PromptControl.getInstance().autoDestroyText("邀请切磋失败，您正在PK状态");
            return;
         }
         var _loc2_:PlayerData = GameData.g_playerList.getPlayer(param1);
         if(_loc2_ == null)
         {
            PromptControl.getInstance().autoDestroyText("邀请失败，你们距离太远了");
            return;
         }
         if(!SoulModel.getInstance().canPK())
         {
            PromptControl.getInstance().autoDestroyText("最少需要3个不同的武魂才能切磋");
            return;
         }
         net.protocol.pk.Send.sendInvitePK(param1);
      }
      
      private function initDic() : void
      {
         var _loc1_:TextFormat = new TextFormat(null,12,16776960,false);
         _loc1_.align = "center";
         m_itemsDic = new Dictionary();
         m_itemsDic[1] = createItem("查看信息",(1).toString(),_loc1_);
         m_itemsDic[8] = createItem("邀请组队",(8).toString(),_loc1_);
         m_itemsDic[12] = createItem("加为好友",(12).toString(),_loc1_);
         m_itemsDic[13] = createItem("删除好友",(13).toString(),_loc1_);
         m_itemsDic[15] = createItem("删黑名单",(15).toString(),_loc1_);
         m_itemsDic[16] = createItem("私 聊",(16).toString(),_loc1_);
         m_itemsDic[18] = createItem("加黑名单",(18).toString(),_loc1_);
         m_itemsDic[21] = createItem("切 磋",(21).toString(),_loc1_);
         m_itemsDic[27] = createItem("查看图鉴",(27).toString(),_loc1_);
         m_itemsDic[28] = createItem("查看城池",(28).toString(),_loc1_);
         m_itemsDic[29] = createItem("文字表情",(29).toString(),_loc1_);
         m_itemsDic[101] = createItem("踢出军营",(101).toString(),_loc1_);
         m_itemsDic[102] = createItem("设置职位",(102).toString(),_loc1_);
         m_itemsDic[103] = createItem("军营邀请",(103).toString(),_loc1_);
         m_itemsDic[30] = createItem("我要拜师",(30).toString(),_loc1_);
         m_itemsDic[31] = createItem("我要收徒",(31).toString(),_loc1_);
         m_itemsDic[32] = createItem("解除师徒",(32).toString(),_loc1_);
         m_itemsDic[33] = createItem("强制解除",(33).toString(),_loc1_);
         m_itemsDic[34] = createItem("关系谱",(34).toString(),_loc1_);
         m_itemsDic[35] = createItem("亲密关系",(35).toString(),_loc1_);
         m_itemsDic[39] = createItem("解除关系",(39).toString(),_loc1_);
         m_itemsDic[40] = createItem("赠送礼物",(40).toString(),_loc1_);
         m_itemsDic[41] = createItem("屏蔽聊天",(41).toString(),_loc1_);
         m_itemsDic[42] = createItem("接收聊天",(42).toString(),_loc1_);
      }
      
      private function createItem(param1:String, param2:String, param3:TextFormat) : TextField
      {
         var _loc4_:TextField = UIFactory.mkTmpText(60,19,false,true);
         _loc4_.defaultTextFormat = param3;
         _loc4_.selectable = false;
         _loc4_.text = param1;
         _loc4_.name = param2;
         return _loc4_;
      }
      
      private function createTipItem(param1:String, param2:String, param3:TextFormat) : TipTextField
      {
         var _loc4_:TipTextField = new TipTextField();
         _loc4_.width = 55;
         _loc4_.height = 19;
         _loc4_.border = false;
         _loc4_.mouseEnabled = true;
         _loc4_.defaultTextFormat = param3;
         _loc4_.selectable = false;
         _loc4_.text = param1;
         _loc4_.name = param2;
         return _loc4_;
      }
   }
}

