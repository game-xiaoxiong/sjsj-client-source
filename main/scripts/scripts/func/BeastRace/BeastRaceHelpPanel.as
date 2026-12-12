package func.BeastRace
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
   
   public class BeastRaceHelpPanel extends CommonSubUI
   {
      
      private var m_btnClose:SimpleButton;
      
      private var m_scrollBar:F_scrollBar;
      
      private var m_link:DisplayObjectWithScrollBar;
      
      private var m_txtDesc:F_label;
      
      private var m_mcDesc:MovieClip;
      
      public function BeastRaceHelpPanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_BeastRace_HelpPanel") as MovieClip;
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
         this.m_txtDesc.htmlText = "1.开放时间：每周二、四、六 10：00-13：00；下午20：00-23：00\n\n2.玩家出战武魂必须携带至少一个天命兽才能进行匹配\n\n3.每回合对战时间为99秒，如果99秒还没出胜负，则根据双方剩余血量占比（血条）多的一方获胜\n\n4.对战中途一方掉线则终止战斗，掉线方判定为输\n\n5.同一个ID一天掉线大于等于3次的判定为恶意掉线，下次掉线将受到处罚（每次掉线禁赛5分钟）,1天累积掉线5次，当天不得参与此玩法\n\n6.驭兽之王排位赛分为小赛季（一周）与大赛季（28日），玩家排位积分每个小赛季进行一次清零和段位结算，结算时驭兽榜上的12位玩家将获得限时荣誉称号\n\n7.大赛季分为四类轮转，均具有特殊的积分规则；具体如下：\n\n逆流：逆克制对局的结算系数*1.2；使用【挡】天命兽获得胜利会使结算积分+1，逆克制获得胜利时结算积分额外+2；\n\n奔雷：顺克制对局的结算系数*1.1；使用【闪】天命兽获得胜利会使结算积分+1，顺克制获得胜利时结算积分额外+1\n\n业火：使用【投】天命兽获得胜利会使结算积分+2，顺克制失败时积分额外-2；\n\n流风：所有天命兽技能cd减少50%，顺克制胜利积分额外+3，失败积分额外-4；逆克制胜利积分额外+4，失败-1；\n\n8.每局除胜利失败的分数变动外，顺克制胜利，逆克制胜利，成功克制敌人技能，施放天命兽技能会产生额外排位积分加成";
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

