package func.desperatePass
{
   import control.room.RoomControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.hotBloodFight.HotBloodFightControl;
   import func.theRevenant.TheRevenantControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.tip.F_itemTip;
   
   public class DesperatePassPanel extends CommonWindow
   {
      
      private var m_btnShop:SimpleButton;
      
      private var m_btnRank:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_mc1:DesperateTeamPanel;
      
      private var m_mc2:DesperateFindPanel;
      
      public function DesperatePassPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mc1 = new DesperateTeamPanel(m_mainView["fla_mc1"] as MovieClip);
         m_mc1.visible = false;
         m_mc2 = new DesperateFindPanel(m_mainView["fla_mc2"] as MovieClip);
         m_mc2.visible = true;
         m_btnShop = m_mainView["fla_btnShop"];
         m_btnShop.addEventListener("click",onShop);
         m_btnRank = m_mainView["fla_btnRank"];
         m_btnRank.addEventListener("click",onRank);
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>绝境求生玩法规则：</font>\n<font color=\'#00FF00\'>1.</font>至少拥有3个100级优+品质武魂才可进行绝境挑战；\n<font color=\'#00FF00\'>2.</font>仅可使用已解锁的武魂，未解锁的不可选用；\n<font color=\'#00FF00\'>3.</font>进入游戏后，通过击败怪物获取经验升级；组队模式下，全队共享经验值；\n<font color=\'#00FF00\'>4.</font>每次升级技能时，系统随机提供3个技能或秘籍选项，玩家可任选一项学习或升级；\n<font color=\'#00FF00\'>5.</font>单局限时10分钟，超时或全员战败则挑战结束；限时内击败最终Boss视为通关；\n<font color=\'#00FF00\'>6.</font>每局挑战玩家可以复活一次；每日挑战次数有限，用尽后当日不可再进入，隔天重置次数；\n<font color=\'#00FF00\'>7.</font>挑战结束后可获得积分，积分可用于在商店兑换奖励；\n<font color=\'#00FF00\'>8.</font>根据玩家的累计积分进行排名，达到指定名次可获得限时称号奖励；";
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
         m_mc2.update();
         m_mc1.update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DesperatePassPanel";
         mainViewClass = "SJ_DesperatePass_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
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
         update();
      }
      
      private function onRank(param1:MouseEvent) : void
      {
         HotBloodFightControl.getInstance().openRankPanel();
      }
      
      private function onShop(param1:MouseEvent) : void
      {
         DesperatePassSend.requestExchData();
         TheRevenantControl.getInstance().openShopPanel("DESPERATE_PASS");
      }
   }
}

