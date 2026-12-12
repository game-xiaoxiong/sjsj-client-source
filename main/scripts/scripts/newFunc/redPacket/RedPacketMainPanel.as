package newFunc.redPacket
{
   import addiction.AddictionCheck;
   import cfg.Global;
   import cfg.staticCFG;
   import control.map.MapControl;
   import control.prompt.PromptWindowControl;
   import data.ButtonLogCfg;
   import data.GameData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.DateManage;
   
   public class RedPacketMainPanel extends CommonWindow
   {
      
      private var m_tip:F_itemTip;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_btnGoto:SimpleButton;
      
      private var m_btnCharge:SimpleButton;
      
      private var m_btnList:SimpleButton;
      
      private var m_btnSend:SimpleButton;
      
      private var m_txtToday:F_label;
      
      private var m_txtTotal:F_label;
      
      private var m_rankVec:Vector.<RedPacketRankGrid>;
      
      private var m_redPacketVec:Vector.<RedPacketGrid>;
      
      private var m_mcRedPacket:MovieClip;
      
      private var m_mcNoRedPacket:MovieClip;
      
      private var m_mcTitle1:MovieClip;
      
      private var m_mcTitle2:MovieClip;
      
      private var m_mcTitle3:MovieClip;
      
      private var m_x:int = 745;
      
      private var m_y:int = 180;
      
      private var _scale:Number = 0.8;
      
      private var m_rankList:Array = [];
      
      private var m_mcLeftTime:MovieClip;
      
      private var m_txtLeftTime:F_label;
      
      private var m_mcLeftTimeType:MovieClip;
      
      private var m_mcState:MovieClip;
      
      private var m_mcHengFu:MovieClip;
      
      private var m_txtTotalYuanBao:F_label;
      
      private var m_txtLeftCount:F_label;
      
      private var m_btnGetFuYun:SimpleButton;
      
      private var m_btnGetCount:SimpleButton;
      
      private var m_txtMyRankId:F_label;
      
      private var m_txtMyName:F_label;
      
      private var m_txtMyYuanBaoCount:F_label;
      
      public function RedPacketMainPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         super.abs_initChildrenName();
         var _loc1_:MovieClip = new MovieClip();
         _loc1_.graphics.beginFill(0,0.6);
         _loc1_.graphics.drawRect(0,0,1000,560);
         _loc1_.graphics.endFill();
         _loc1_.x = 0;
         _loc1_.y = 0;
         m_mainView.addChildAt(_loc1_,0);
         this.m_txtToday = new F_label(this.m_mainView["fla_txtToday"]);
         this.m_txtTotal = new F_label(this.m_mainView["fla_txtTotal"]);
         this.m_mcRedPacket = this.m_mainView["fla_mcRedPacket"];
         this.m_mcNoRedPacket = this.m_mainView["fla_mcNoRedPacket"];
         this.m_mcNoRedPacket.visible = false;
         this.m_rankVec = new Vector.<RedPacketRankGrid>();
         _loc2_ = 1;
         while(_loc2_ < 11)
         {
            m_rankVec.push(new RedPacketRankGrid(_loc2_,this.m_mainView["fla_mcRank" + _loc2_]));
            _loc2_++;
         }
         this.m_redPacketVec = new Vector.<RedPacketGrid>();
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            m_redPacketVec.push(new RedPacketGrid(_loc3_,this.m_mcRedPacket["fla_mcRedPacket" + _loc3_]));
            _loc3_++;
         }
         m_btnHelp = this.m_mainView["fla_btnTips"] as SimpleButton;
         this.m_tip = new F_itemTip(m_btnHelp);
         this.m_tip.tipWidth = 340;
         this.m_tip.tipContent = "<font color=\'#00FF00\'>活动规则：</font>\n<font color=\'#00FF00\'>1.</font>单笔充值达到指定档位，系统会按比例将对应数量的元宝注入聚宝盆中：\n单笔充值50-99元，可累计总额2%的元宝;\n单笔充值100-499元，可累计总额5%的元宝;\n单笔充值500-999元，可累计总额6%的元宝;\n单笔充值1000-5000元，可累计总额7%的元宝;\n单笔充值超过5000元，可累计最高3500元宝;\n\n<font color=\'#00FF00\'>2.</font>每天开放两个抽奖时间段：12:00-14:00 与 20:00-22:00；每轮奖池元宝数量有限，先到先得，抽完即止。\n<font color=\'#00FF00\'>3.</font>完成任务可获得抽元宝次数，每天最多4次，任务每天重置。\n<font color=\'#00FF00\'>4.</font>排行榜根据单笔充值达到指定档位累计在聚宝盆中的元宝数量进行排名，若元宝数量相同，则先达到该数量的玩家排名靠前。榜单前10名可获得称号奖励，称号有效期至365天，榜单30分钟刷新一次。";
         this.m_btnCharge = this.m_mainView["fla_btnCharge"] as SimpleButton;
         this.m_btnList = this.m_mainView["fla_btnList"] as SimpleButton;
         this.m_btnSend = this.m_mainView["fla_btnSend"] as SimpleButton;
         this.m_btnCharge.addEventListener("click",onChargeClick);
         this.m_btnList.addEventListener("click",onListClick);
         this.m_btnSend.addEventListener("click",onSendClick);
         m_mcTitle1 = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_91") as MovieClip;
         m_mcTitle2 = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_92") as MovieClip;
         m_mcTitle3 = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_93") as MovieClip;
         m_mcTitle1.x = m_x;
         m_mcTitle1.y = m_y;
         m_mcTitle2.x = m_x;
         m_mcTitle2.y = m_y + 85;
         m_mcTitle3.x = m_x;
         m_mcTitle3.y = m_y + 170;
         m_mcTitle1.scaleX = _scale;
         m_mcTitle1.scaleY = _scale;
         m_mcTitle2.scaleX = _scale;
         m_mcTitle2.scaleY = _scale;
         m_mcTitle3.scaleX = _scale;
         m_mcTitle3.scaleY = _scale;
         m_mainView.addChild(m_mcTitle1);
         m_mainView.addChild(m_mcTitle2);
         m_mainView.addChild(m_mcTitle3);
         m_mcLeftTime = m_mainView["fla_mcLeftTime"];
         m_txtLeftTime = new F_label(m_mcLeftTime["fla_txtLeftTime"]);
         m_mcLeftTimeType = m_mcLeftTime["fla_mcType"];
         m_mcLeftTimeType.gotoAndStop(1);
         m_mcState = m_mainView["fla_mcState"];
         m_mcState.gotoAndStop(1);
         m_mcHengFu = m_mainView["fla_mcHengFu"];
         m_mcHengFu.gotoAndStop(1);
         m_txtTotalYuanBao = new F_label(this.m_mainView["fla_txtTotalYuanBao"]);
         m_txtLeftCount = new F_label(this.m_mainView["fla_txtTodayLeftCount"]);
         m_txtLeftCount.text = "4";
         m_btnGetFuYun = this.m_mainView["fla_btnGetFuYun"] as SimpleButton;
         m_btnGetFuYun.addEventListener("click",onGetFuYun);
         m_btnGetCount = this.m_mainView["fla_btnGetCount"] as SimpleButton;
         m_btnGetCount.addEventListener("click",onGetTask);
         m_txtMyRankId = new F_label(this.m_mainView["fla_txtMyRankId"]);
         m_txtMyName = new F_label(this.m_mainView["fla_txtMyName"]);
         m_txtMyYuanBaoCount = new F_label(this.m_mainView["fla_txtMyTotalYuanBao"]);
         this.updatePanel();
         this.refreshRedPacketRank(this.m_rankList);
      }
      
      private function onGotoClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(MapControl.getInstance().redPacketStatus == 0)
         {
            PromptControl.getInstance().autoDestroyText("还未到活动开启时间");
            return;
         }
         if(GameData.g_isClassicMode)
         {
            _loc3_ = "参加活动需要切换到新桃源村，是否马上切换并重新登录?";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",1,okCallBack);
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else if(staticCFG.isHideScene())
         {
            this.hide();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("返回到新桃源村才能参加该活动");
         }
      }
      
      private function onChargeClick(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.Charge_MainUI]));
         AddictionCheck.showPayViewCheck();
      }
      
      private function onListClick(param1:MouseEvent) : void
      {
         RedPacketControl.getInstance().openRedPacketListPanel(1);
      }
      
      private function onSendClick(param1:MouseEvent) : void
      {
         RedPacketControl.getInstance().openRedPacketListPanel(2);
      }
      
      private function onGetFuYun(param1:MouseEvent) : void
      {
         RedPacketSend.requestOpenRedPacket();
      }
      
      private function onGetTask(param1:MouseEvent) : void
      {
         RedPacketControl.getInstance().openYuanBaoTaskPanel();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "RedPacket";
         mainViewClass = "RedPacketPanel";
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override public function show() : void
      {
         super.show();
         updatePanel();
      }
      
      public function updatePanel() : void
      {
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc2_:String = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         if(this.m_mainView)
         {
            this.m_txtToday.text = RedPacketControl.getInstance().m_todayGet;
            this.m_txtTotal.text = RedPacketControl.getInstance().m_totalGet;
            this.m_mcNoRedPacket.visible = RedPacketControl.getInstance().redPacketList.length == 0;
            this.m_mcRedPacket.visible = RedPacketControl.getInstance().redPacketList.length > 0;
            if(this.m_mcRedPacket.visible)
            {
               _loc3_ = 0;
               while(_loc3_ < 2)
               {
                  m_redPacketVec[_loc3_].setData(RedPacketControl.getInstance().redPacketList[_loc3_]);
                  _loc3_++;
               }
            }
            m_mcState.gotoAndStop(RedPacketControl.getInstance().m_state);
            m_mcHengFu.gotoAndStop(RedPacketControl.getInstance().m_state);
            m_mcLeftTimeType.gotoAndStop(RedPacketControl.getInstance().m_state);
            if(RedPacketControl.getInstance().m_state == 1)
            {
               m_txtTotalYuanBao.text = RedPacketControl.getInstance().m_totalYuanBaoCount;
            }
            else
            {
               m_txtTotalYuanBao.text = RedPacketControl.getInstance().m_totalYuanBaoCount + "/" + RedPacketControl.getInstance().m_allGold;
            }
            m_txtLeftCount.text = RedPacketControl.getInstance().m_leftCount;
            m_txtMyYuanBaoCount.text = RedPacketControl.getInstance().m_myChargeTotalGoldCount;
            m_txtMyName.text = GameData.me.name;
            m_txtMyRankId.text = "暂无";
            _loc4_ = RedPacketControl.getInstance().m_rankList;
            _loc2_ = GameData.me.name;
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               if(_loc4_[_loc5_]["name"] == _loc2_)
               {
                  m_txtMyRankId.text = _loc5_ + 1;
               }
               _loc5_++;
            }
            _loc6_ = DateManage.getInstance().getTime().time / 1000;
            _loc1_ = RedPacketControl.getInstance().m_leftTime - _loc6_;
            m_txtLeftTime.text = CommonUtils.getChangeTimeFormat(_loc1_,1);
            m_btnGetFuYun.enabled = true;
            m_btnGetFuYun.filters = null;
            if(RedPacketControl.getInstance().m_leftCount <= 0 || RedPacketControl.getInstance().m_state == 1)
            {
               m_btnGetFuYun.enabled = false;
               m_btnGetFuYun.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
      }
      
      public function refreshRedPacketRank(param1:Array) : void
      {
         var _loc2_:int = 0;
         m_rankList = param1;
         if(this.m_mainView)
         {
            _loc2_ = 0;
            while(_loc2_ < m_rankVec.length)
            {
               m_rankVec[_loc2_].setData(param1[_loc2_]);
               _loc2_++;
            }
         }
      }
   }
}

