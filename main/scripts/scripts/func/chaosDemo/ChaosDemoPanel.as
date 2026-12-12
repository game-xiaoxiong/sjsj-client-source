package func.chaosDemo
{
   import control.room.RoomControl;
   import control.ui.ChatControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.chat.ChatPanel;
   import ui.commonComponent.CommonWindow;
   import ui.mainUI.MainUIContorl;
   import ui.topButton.TopButtonControl;
   import uiComponent.tip.F_itemTip;
   import wx.core.UIComponent;
   
   public class ChaosDemoPanel extends CommonWindow
   {
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_txtRedPoint:TextField;
      
      private var m_btnShop:SimpleButton;
      
      private var m_btnRankReward:SimpleButton;
      
      private var m_btnLog:SimpleButton;
      
      private var m_txtTotalDmg:TextField;
      
      private var m_tip:F_itemTip;
      
      private var m_txtDateTime:TextField;
      
      private var m_mc1:ChaosDemoTeamPanel;
      
      private var m_mc2:ChaosDemoFindPanel;
      
      private var m_chatPanel:UIComponent;
      
      public function ChaosDemoPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         super.abs_initChildrenName();
         m_mainView.x = 420;
         m_mainView.y = 570;
         m_mc1 = new ChaosDemoTeamPanel(m_mainView["fla_mc1"] as MovieClip);
         m_mc1.visible = false;
         m_mc2 = new ChaosDemoFindPanel(m_mainView["fla_mc2"] as MovieClip);
         m_mc2.visible = true;
         m_mcRedPoint = m_mainView["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         m_btnShop = m_mainView["fla_btnShop"];
         m_btnShop.addEventListener("click",onShop);
         m_btnRankReward = m_mainView["fla_btnRankReward"];
         m_btnRankReward.addEventListener("click",onRankReward);
         m_btnLog = m_mainView["fla_mcLog"];
         m_btnLog.addEventListener("click",onLog);
         m_txtTotalDmg = m_mainView["fla_txtTodayTotalDmg"];
         m_txtTotalDmg.text = "0";
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>混世魔王玩法规则：</font>\n<font color=\'#00FF00\'>1.</font>基础玩法：可单人挑战或组队挑战，结算伤害时默认以队伍总伤害为准，每次挑战限时90秒，入场即扣除1次挑战次数；\n<font color=\'#00FF00\'>2.</font>特殊情况：若某次挑战中，小武将个人造成的伤害 ≤ 10,000，则该次挑战的伤害仅按个人伤害计算，不计入队伍总伤害；\n<font color=\'#00FF00\'>3.</font>挑战次数：<font color=\'#FFFF00\'>每日凌晨1:00 和 13:00</font> 各自动回复3次挑战次数；挑战次数最多存储3次，超出不累计；\n<font color=\'#00FF00\'>4.</font>今日有效累计伤害：取今日个人当日最高的3次伤害之和；\n<font color=\'#00FF00\'>5.</font>挑战奖励（按队伍）：队伍每日最高3次累计伤害达到指定档位，即可领取对应奖励；奖励每周可领取一次，<font color=\'#FFFF00\'>每周五凌晨1:00 </font>重置，未领取的奖励届时将清除，请小武将及时领取~\n<font color=\'#00FF00\'>6.</font>排行奖励（按个人）：排行以每日个人最高的3次伤害之和为累计伤害依据；奖励在活动结束后通过邮件统一发放；\n<font color=\'#00FF00\'>7.</font>注意事项：挑战中途主动退出或网络异常掉线，则该次伤害不纳入统计，且不返还已扣除的挑战次数。";
         m_txtDateTime = m_mainView["fla_txtDateTime"];
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByEvent("CHAOS_DEMON");
         var _loc5_:String = _loc1_["Param2"];
         var _loc4_:Array = _loc5_.split(";");
         _loc2_ = [];
         _loc3_ = [];
         _loc2_ = _loc4_[0].split(",");
         _loc3_ = _loc4_[1].split(",");
         m_txtDateTime.text = _loc2_[0] + "." + _loc2_[1] + "~" + _loc3_[0] + "." + _loc3_[1];
      }
      
      private function addChatPanel() : void
      {
         var _loc1_:ChatPanel = ChatControl.getInstance().chatPanel;
         if(!_loc1_ || !m_mainView)
         {
            return;
         }
         m_chatPanel = _loc1_;
         if(m_chatPanel.parent)
         {
            m_chatPanel.parent.removeChild(m_chatPanel);
         }
         m_chatPanel.x = -420;
         m_chatPanel.y = -191;
         m_mainView.addChild(m_chatPanel);
      }
      
      private function removeChatPanel() : void
      {
         if(!m_chatPanel)
         {
            return;
         }
         if(m_chatPanel.parent)
         {
            m_chatPanel.parent.removeChild(m_chatPanel);
         }
         m_chatPanel.x = 0;
         MainUIContorl.getInstance().addChatPanel(m_chatPanel);
         m_chatPanel = null;
      }
      
      public function updateRedPoint(param1:int) : void
      {
         var _loc2_:TextField = null;
         if(m_mcRedPoint != null)
         {
            m_mcRedPoint.visible = param1 > 0;
            _loc2_ = m_mcRedPoint["fla_txtRedPointCounts"];
            _loc2_.text = param1;
         }
      }
      
      public function update() : void
      {
         var _loc1_:String = null;
         if(!m_mainView)
         {
            return;
         }
         var _loc2_:Boolean = RoomControl.getInstance().isInRoom;
         m_mc1.visible = _loc2_;
         m_mc2.visible = !_loc2_;
         m_mc2.update();
         m_mc1.update();
         if(m_txtTotalDmg.text)
         {
            _loc1_ = ChaosDemoControl.getInstance().m_totalSelfDmgToday;
            m_txtTotalDmg.text = _loc1_ ? _loc1_ : "0";
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ChaosDemoPanel";
         mainViewClass = "SJ_ChaosDemo_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         removeChatPanel();
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         addChatPanel();
         update();
      }
      
      private function onShop(param1:MouseEvent) : void
      {
         ChaosDemoControl.getInstance().openChanllengRewardPanel();
      }
      
      private function onRankReward(param1:MouseEvent) : void
      {
         ChaosDemoControl.getInstance().openRankPanel();
      }
      
      private function onLog(param1:MouseEvent) : void
      {
         ChaosDemoControl.getInstance().openChanllengLogPanel();
      }
   }
}

