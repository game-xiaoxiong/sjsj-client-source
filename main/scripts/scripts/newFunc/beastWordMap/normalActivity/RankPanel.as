package newFunc.beastWordMap.normalActivity
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.beastWordMap.BeastWorldControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class RankPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      private var m_rankList:Array;
      
      private var m_btnGo:SimpleButton;
      
      private var m_txtScore:TextField;
      
      private var m_tip:F_itemTip;
      
      public function RankPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:TextField = null;
         var _loc4_:TextField = null;
         var _loc5_:F_absGrid = null;
         m_btnPageUp = m_content["fla_btnPrePage"] as SimpleButton;
         m_btnPageDown = m_content["fla_btnNextPage"] as SimpleButton;
         m_textPage = new F_label(m_content["fla_textPageNum"] as TextField);
         m_txtScore = m_content["fla_textScore"];
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
         m_curPage = 1;
         m_rankList = [];
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            _loc2_ = m_content["fla_taskItem" + _loc3_];
            _loc1_ = _loc2_["fla_textName"];
            _loc4_ = _loc2_["fla_textScore"];
            _loc5_ = new F_absGrid(0,_loc2_["fla_grid"]);
            m_rankList.push([_loc2_,_loc1_,_loc4_,_loc5_]);
            _loc3_++;
         }
         m_btnGo = m_content["fla_btnGO"] as SimpleButton;
         m_btnGo.addEventListener("click",onGo);
         m_tip = new F_itemTip(m_content["fla_btnHelp"]);
         m_tip.tipWidth = 400;
         m_tip.tipContent = "一、攻坚分数排行榜在活动期内、每周四23点结算\n二、排名奖励将自动发放至邮件，请注意查收\n三、计分规则：\n1.固定通关分数：\n（1）精英级：10分  （2）史诗级：20分  （3）传说级：30分\n2.通关额外奖励分数（仅传说级有效）：\n起始额外奖励分数为116分，根据通关所使用时间逐步扣除\n（1）通关时间4分钟以下时：每过3秒扣1分\n（2）通关时间4-6分钟时：每过5秒扣1分\n（3）通关时间6-8分钟时：每过10秒扣1分\n（4）通关时间超过8分钟时：额外加分完全扣除\n四、排行榜每10分钟刷新一次\n五、奖励：\n1.第1-3名（可并列）：兔兔蛋(橙)*1(必能开出16-20资质晨曦兔)\n2.第4-6名（可并列）：兔兔蛋(紫)*1(必能开出11-20资质晨曦兔)\n3.第7-10名（可并列）：兔兔蛋(蓝)*1(必能开出6-20资质晨曦兔)\n4.第11-15名（可并列）：兔兔蛋*2";
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         BeastWorldControl.getInstance().closeActivityPanel();
         BeastWorldControl.getInstance().openPanel();
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            update();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            update();
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:Array = BeastWorldControl.getInstance().m_rankArr;
         m_txtScore.text = BeastWorldControl.getInstance().m_score;
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            _loc2_ = (m_curPage - 1) * 5 + _loc3_;
            if(_loc1_ && _loc1_[_loc2_])
            {
               m_rankList[_loc3_][0].visible = true;
               m_rankList[_loc3_][1].text = _loc1_[_loc2_][1];
               m_rankList[_loc3_][2].text = _loc1_[_loc2_][2];
               m_rankList[_loc3_][3].addOrUpdateIcon(BeastWorldControl.getInstance().getRandCFG(_loc1_[_loc2_][3]));
            }
            else
            {
               m_rankList[_loc3_][0].visible = false;
            }
            _loc3_++;
         }
         if(_loc1_)
         {
            m_maxPage = (_loc1_.length + 5 - 1) / 5;
            if(m_curPage > m_maxPage)
            {
               m_curPage = m_maxPage;
            }
            m_textPage.text = m_curPage + "/" + m_maxPage;
         }
         if(m_maxPage <= 0)
         {
            m_maxPage = 1;
         }
         if(m_maxPage == 1)
         {
            m_btnPageUp.visible = false;
            m_btnPageDown.visible = false;
            m_textPage.visible = false;
         }
         else
         {
            m_btnPageUp.visible = true;
            m_btnPageDown.visible = true;
            m_textPage.visible = true;
         }
      }
   }
}

