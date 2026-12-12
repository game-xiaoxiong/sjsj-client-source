package newFunc.fairRace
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
   
   public class FairRaceHelpPanel extends CommonSubUI
   {
      
      private var m_btnClose:SimpleButton;
      
      private var m_scrollBar:F_scrollBar;
      
      private var m_link:DisplayObjectWithScrollBar;
      
      private var m_txtDesc:F_label;
      
      private var m_mcDesc:MovieClip;
      
      public function FairRaceHelpPanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_FairCompetition_HelpPanel") as MovieClip;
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
         this.m_txtDesc.htmlText = "1.开放时间：每日 10：00-13：00；下午20：00-23：00\n\n2.每月1号至当月月末23：00为一个赛季，竞技积分与称号排行榜每月15号23：00重置；竞技场兑换积分每个赛季清零，未兑换无法补偿\n\n3.玩家出战武魂必须达到100级才能进行匹配\n\n4.镶嵌的星魂技能统一平衡到2级\n\n5.双方下回合出战武魂按照阵容顺序排序，本回合胜利武魂不会继承至下回合\n\n6.每回合对战时间为99秒，如果99秒还没出胜负，则根据双方剩余血量占比（血条）多的一方获胜\n\n7.对战中途一方掉线则终止战斗，掉线方判定为输\n\n8.每天前十把胜利可获得5兑换积分，失败则获得3兑换积分\n\n9.商店兑换武魂、御灵（限时）每4个赛季轮换；其他道具每赛季重置限兑数量\n\n10.同一个ID一天掉线大于等于1次的判定为恶意掉线，下次掉线将受到处罚（每次掉线禁赛10分钟）,1天累积掉线3次，当天不得参与此玩法\n\n11.刷新对局不会获得兑换积分或者计入任务次数";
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

