package func.PKRace
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonSubUI;
   import ui.vip.DisplayObjectWithScrollBar;
   import uiComponent.scrollBar.F_scrollBar;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class PKRaceHelpPanel extends CommonSubUI
   {
      
      private var m_btnClose:SimpleButton;
      
      private var m_scrollBar:F_scrollBar;
      
      private var m_link:DisplayObjectWithScrollBar;
      
      private var m_txtDesc:F_label;
      
      private var m_mcDesc:MovieClip;
      
      public function PKRaceHelpPanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_PKRace_HelpPanel") as MovieClip;
         super(param1,param2,0);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnClose = m_content["fla_btnComeBack"] as SimpleButton;
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_mcDesc = m_content["fla_content"]["fla_mcDescribeContent"] as MovieClip;
         m_txtDesc = new F_label(m_mcDesc["fla_textRightDescribe"] as TextField);
         m_scrollBar = new F_scrollBar(m_content["fla_content"]["fla_mcScrollBar"],"vertical",Global.g_Stage);
         m_scrollBar.pageSize = 326;
         m_link = new DisplayObjectWithScrollBar(m_mcDesc,m_scrollBar);
         m_link.setEdge(0,true);
         m_link.resetCrollBar();
         m_link.toEdge();
         resetAfterLoad();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      public function refresh() : void
      {
         if(PKRaceControl.getInstance().channel == 2)
         {
            this.m_txtDesc.htmlText = "1.比武大会每月开放2次，比赛持续1周，比赛完休赛1周\n\n2.休赛周可以报名下一周的比赛，报名后获得参赛资格，邮件通知报名成功\n\n3.比武分为3种比武模式，每次比武时轮流替换模式\n\n1）乱世枭雄（这个模式下，除了禁用武魂，所有武魂可参与比武）\n\n2）巾帼英雄：（这个模式下，除了禁用武魂，只有女性武魂可以参与比武）\n\n3）龙争虎斗：（这个模式下，除了禁用武魂，只有男性武魂可以参与比武）\n\n4）天命之争：（这个模式下，除了禁用武魂，带天命兽的武魂都可以参与比武，战斗中可释放天命兽技能）\n\n4.比赛周每天晚上20:00~22:00内开始比武\n\n5.有参赛资格的玩家才能参与比武比赛\n\n6.比武赛用三军对垒战斗模式，共分为3个阶段进行\n\n第一阶段（海选赛）周一至周三 20点~22点\n\n1）海选赛采用积分制，报名的选手相互匹配打积分赛，胜利获得3积分，失败2积分，挂机获得0积分，每人每天前10场根据比赛胜负情况获得积分，10场之后将不再获得积分。\n\n2）周三23点59分，根据积分高低删选出积分最高的前144人（积分相同的取击杀武魂数多，如果击杀武魂数量一样则取最先到达分数的人），这144人将分成16个小组进入第2阶段的比赛队伍，每个小组9人；\n\n第二阶段（小组赛）周四至周五 20点~22点\n\n1）小组赛采用积分制，小组赛小组赛积分重新计算，胜利获得3积分，失败2积分，挂机获得0积分，小组按积分排名（积分相同的取击杀武魂数多，如果击杀武魂数量一样则取最先到达分数的人）\n\n2）小组赛会分配好对手和比赛时间，每10分钟安排1场战斗，每人每天打4场，每场持续10分钟，前99秒为准备时间，准备时间未上线的视为弃权判输，若单场比赛进入战斗过程出现异常则在21点后安排重新打1次比赛，同场比赛最多重新安排1场\n\n3）周五23点59分，每个小组排名前2的选手获得参与32强比武资格，32强分成4个小组，每组8人，进行比武总决赛\n\n第三阶段（总决赛）周六至周日 20点~22点\n\n1）总赛采用淘汰机制，1场决胜负，胜利晋级，失败淘汰出局，每10分钟安排1场战斗，周六决出16强、8强、4强，周日决出冠军、亚军、季军\n\n2）决赛如果出现异常则在5分钟后安排1场比赛，同1场战斗最多安排重新安排3场，超过安排场次则判比赛期间击杀武魂数量最多的人获胜，如果击杀数量1样则取最先达成击杀数的人获胜。\n\n6.参与的玩家根据所在不同阶段和排名，在比武结束后领取对应奖励\n\n<font color=\'#ff0000\'>(注:休赛季可以领取对应奖励)<font>";
         }
         else
         {
            this.m_txtDesc.htmlText = "1.对战双方选择3个符合选择等级的武魂出战，按顺序逐个出战，决出单场胜负（称之为一回合）\n\n2.每回合对战时间为99秒，如果99秒还没决出胜负，则根据双方剩余血量占比（血条）多的一方获胜\n\n3.胜利的武魂进入到下一作战回合，进入下一回合胜利武魂恢复一定的血量，并且保留当前的蓝量（怒气）\n\n4.对战双方一轮一轮战斗下去，直到将一方所有武魂打败，另一方取得胜利\n\n5.对战中途一方掉线则终止战斗，掉线方判定为输\n\n6.同一个ID一天掉线大于等于3次的判定为恶意掉线，下次掉线将受到处罚（每次掉线禁赛5分钟）,1天累积掉线5次，当天不得参与此玩法\n\n7.战斗结算时有几率获得宝箱，每天最多5个";
         }
         this.m_txtDesc.textField.height = this.m_txtDesc.textField.textHeight + 10;
         this.m_link.resetCrollBar();
         this.m_link.toEdge();
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
   }
}

