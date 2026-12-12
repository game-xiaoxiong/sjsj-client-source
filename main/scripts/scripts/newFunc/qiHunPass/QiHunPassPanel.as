package newFunc.qiHunPass
{
   import animation.ITween;
   import control.TweenControl;
   import control.room.RoomControl;
   import control.ui.ChatControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.chat.ChatPanel;
   import ui.commonComponent.CommonWindow;
   import ui.mainUI.MainUIContorl;
   import uiComponent.tip.F_itemTip;
   import wx.core.UIComponent;
   
   public class QiHunPassPanel extends CommonWindow implements ITween
   {
      
      private var m_mc1:QiHunPassTeamPanel;
      
      private var m_mc2:QiHunPassModePanel;
      
      private var m_tip:F_itemTip;
      
      private var m_btnReward:SimpleButton;
      
      private var m_mcBg:MovieClip;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_chatPanel:UIComponent;
      
      public function QiHunPassPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = 486;
         m_mc1 = new QiHunPassTeamPanel(m_mainView["fla_mc1"] as MovieClip);
         m_mc1.visible = false;
         m_mc2 = new QiHunPassModePanel(m_mainView["fla_mc2"] as MovieClip);
         m_mc2.visible = true;
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>器魂遗迹活动说明：</font>\n<font color=\'#00FF00\'>1.</font>副本共开放5档难度：普通、精英、冒险、无双、炼狱\n<font color=\'#00FF00\'>2.</font>精英及以上难度需同时满足两项条件方可解锁：通关上一级难度；进入副本时，所选武魂等级≥100级\n<font color=\'#00FF00\'>3.</font>通关副本可获取固定通关奖励，同时有概率触发额外概率奖励\n<font color=\'#00FF00\'>4.</font>每天拥有3次挑战次数，可挑战任意已解锁副本与难度；通关消耗1次次数，失败不扣除次数；每天凌晨0点重置挑战次数\n<font color=\'#00FF00\'>5.</font>完成指定副本挑战即可领取遗迹悬赏奖励；奖励每周五凌晨1点重置";
         m_btnReward = m_mainView["fla_btnReward"];
         m_btnReward.addEventListener("click",onReward);
         m_mcBg = m_mainView["fla_mcBg"];
         m_mcBg.gotoAndStop(1);
         m_mcRedPoint = m_mainView["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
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
         m_chatPanel.x = -486;
         m_chatPanel.y = 379;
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
      
      private function onReward(param1:MouseEvent) : void
      {
         QiHunPassControl.getInstance().openRewardPanel();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(m_mc1)
         {
            m_mc1.refresh(param1);
         }
         if(m_mc2)
         {
            m_mc2.refresh(param1);
         }
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:Boolean = RoomControl.getInstance().isInRoom;
         m_mc1.visible = _loc1_;
         m_mc2.visible = !_loc1_;
         m_mc1.update();
         m_mc2.update();
         m_mcBg.gotoAndStop(QiHunPassControl.getInstance().m_selectPassIndex);
         m_mcRedPoint.visible = QiHunPassControl.getInstance().hasTaskRewardRedPoint();
      }
      
      public function hideTeamSelectPanel() : void
      {
         if(m_mc1)
         {
            m_mc1.hideSelectPanel();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "QiHunPassPanel";
         mainViewClass = "SJ_QiHunPass_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         if(m_mc2)
         {
            m_mc2.resetDefaultSelection();
         }
         update();
      }
      
      override public function hide() : void
      {
         TweenControl.getInstance().removeTween(this);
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
         TweenControl.getInstance().removeTween(this);
         TweenControl.getInstance().addTween(this);
         addChatPanel();
         update();
      }
   }
}

