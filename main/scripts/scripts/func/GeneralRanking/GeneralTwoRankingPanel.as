package func.GeneralRanking
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.VeteranReturn.VeteranReturnCallback;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.tip.F_itemTip;
   
   public class GeneralTwoRankingPanel extends CommonWindow
   {
      
      private static const RANK_TWO_NUM:int = 15;
      
      private var m_showList:Array = [];
      
      private var m_rankItemVec:Vector.<GeneralRankingItem>;
      
      private var m_tip:F_itemTip;
      
      private var m_txt1:TextField;
      
      private var m_txt2:TextField;
      
      private var m_help:SimpleButton;
      
      private var m_mc1:MovieClip;
      
      private var m_mc1Close:SimpleButton;
      
      private var vecBtn:Vector.<F_button>;
      
      private var vecMC:Vector.<RankingRewardItem>;
      
      public function GeneralTwoRankingPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:GeneralRankingItem = null;
         super.abs_initChildrenName();
         m_rankItemVec = new Vector.<GeneralRankingItem>();
         vecBtn = new Vector.<F_button>();
         vecMC = new Vector.<RankingRewardItem>();
         m_mc1 = m_mainView["fla_mc1"];
         m_mc1Close = m_mainView["fla_mc1"]["fla_btnClose"];
         m_mc1Close.addEventListener("click",onmc1Close);
         m_mc1.visible = false;
         _loc1_ = 0;
         while(_loc1_ < 15)
         {
            if(_loc1_ < 5)
            {
               vecBtn.push(new F_button(m_mainView["fla_mc1"]["fla_btn" + (_loc1_ + 1)]));
               vecBtn[_loc1_].index = _loc1_ + 1;
               vecBtn[_loc1_].addEventListener("click",onClickReward);
               vecMC.push(new RankingRewardItem(m_mainView["fla_mc1"]["fla_mcReward" + _loc1_],_loc1_));
            }
            _loc2_ = new GeneralRankingItem(m_mainView["fla_mcRankItem" + _loc1_]);
            m_rankItemVec.push(_loc2_);
            _loc1_++;
         }
         m_txt1 = m_mainView["fla_txt1"];
         m_txt2 = m_mainView["fla_txt2"];
         m_help = m_mainView["fla_btnReward"];
         m_help.addEventListener("click",onOpen);
         m_tip = new F_itemTip(m_mainView["fla_help"]);
         m_tip.tipWidth = 200;
         m_tip.tipContent = "通过与回归玩家组队通关副本即可获得侠义值，具体规则如下：\n1.通关剧情副本单次可获得1点\n2.通关时空漩涡单次可获得3点\n3.通关秣马厉兵、兵贵神速、剑冢、天命兽组队副本、精英讨伐单次可获得3点\n4.通关黄沙百战、碧血丹心组队活动副本单次可获得3点\n5.通关三阶战魂殿组队副本单次可获得3点\n6.与邀请绑定好友的回归玩家组队可获得双倍侠义值\n7.与同一个回归玩家（<font color=\'#FFFF00\'>非邀请绑定好友</font>）组队一天的侠义值上限为<font color=\'#FFFF00\'>150</font>点，与同一个回归玩家（<font color=\'#FFFF00\'>邀请绑定好友</font>）组队一天侠义值上限为<font color=\'#FFFF00\'>300</font>点\n\n请注意单次获得侠义点数量不会因队伍中回归玩家的数量而叠加\n\n侠义值排行榜将在<font color=\'#FF0000\'>2024年3月7日23:00</font>结算，排名前十的玩家将分别获得特殊称号奖励，侠义值同分者按先到达排先\n\n当没有副本挑战次数时不会增加侠义值";
         update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GeneralRanking";
         mainViewClass = "GeneralRanking_MainViewTwo";
      }
      
      private function onmc1Close(param1:MouseEvent) : void
      {
         m_mc1.visible = false;
      }
      
      private function onOpen(param1:MouseEvent) : void
      {
         m_mc1.visible = true;
      }
      
      private function onClickReward(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         GeneralRankingSend.requestReward(_loc2_.index);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_txt1.htmlText = "今日获得侠义值：<font color=\'#ff0000\'>" + VeteranReturnCallback.nowDaychi + "</font>";
         m_txt2.htmlText = "本期累计获得侠义值：<font color=\'#00ff00\'>" + VeteranReturnCallback.chivalrous + "</font>";
         m_showList = GeneralRankingControl.getInstance().nowRank;
         if(m_showList)
         {
            _loc1_ = 0;
            while(_loc1_ < 15)
            {
               m_rankItemVec[_loc1_].updateData(_loc1_,m_showList[_loc1_]);
               _loc1_++;
            }
         }
      }
   }
}

