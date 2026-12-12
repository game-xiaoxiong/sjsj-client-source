package newFunc.thousandTower
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.StringUtil;
   
   public class ThousandTowerRankPanel extends CommonWindow
   {
      
      private var m_scoreVec:Vector.<ThousandTowerRankGrid>;
      
      private var m_btnPre:SimpleButton;
      
      private var m_btnNext:SimpleButton;
      
      private var m_txtPageNum:F_label;
      
      private var m_txtMyRank:F_label;
      
      private var m_pageSize:int = 5;
      
      private var m_maxPage:int = 0;
      
      private var m_curPage:int = 0;
      
      private var m_list:Array = [];
      
      private var m_tip:F_itemTip;
      
      private var m_btnHelp:SimpleButton;
      
      public function ThousandTowerRankPanel()
      {
         super();
      }
      
      private function initListener() : void
      {
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:ThousandTowerRankGrid = null;
         var _loc3_:int = 0;
         m_mainView.x += 165;
         m_mainView.y += 20;
         super.abs_initChildrenName();
         m_scoreVec = new Vector.<ThousandTowerRankGrid>();
         _loc3_ = 1;
         while(_loc3_ <= m_pageSize)
         {
            _loc1_ = new ThousandTowerRankGrid(m_mainView["fla_mcRank" + _loc3_],1);
            m_scoreVec.push(_loc1_);
            _loc3_++;
         }
         var _loc2_:MovieClip = m_mainView["fla_mcPage"] as MovieClip;
         m_btnPre = _loc2_["fla_btnPrePage"] as SimpleButton;
         m_btnNext = _loc2_["fla_btnNextPage"] as SimpleButton;
         m_txtPageNum = new F_label(_loc2_["fla_textPageNum"] as TextField);
         m_txtMyRank = new F_label(m_mainView["fla_txtRank"] as TextField);
         m_btnPre.addEventListener("click",onPrePage);
         m_btnNext.addEventListener("click",onNextPage);
         m_btnHelp = this.m_mainView["fla_btnHelp"] as SimpleButton;
         this.m_tip = new F_itemTip(m_btnHelp);
         this.m_tip.tipWidth = 420;
         this.m_tip.tipContent = "1、玩家以通关的最高层数为准进行排名，若有多名玩家的通关层数相同，则以最高层的用时为准进行排名，用时越短则排名越靠前\n2、排行榜每10分钟刷新一次数据\n3、每期轮回莲台结束时，排行榜也会一起重置并结算奖励\n4、前100名的玩家在结算时会获得邮件发送的排名奖励，具体奖励如下：\n   第1名：橙心法三选一+高级洗魂珠*3+魂力突破丹*1\n   第2名：黄阶纹章*20+中级黄玉*5+高级洗魂珠*2+魂力突破丹*1\n   第3名：黄阶纹章*20+中级黄玉*5+高级洗魂珠*1+魂力突破丹*1\n   第4~10名：黄阶纹章*20+初级白玉*10+神军石*3+彩星魂碎片箱(大)*2\n   第11~20名：黄阶纹章*10+初级白玉*5+神军石*2+彩星魂碎片箱(大)*1\n   第21~50名：凡阶纹章*20+初级白玉*10+彩星魂碎片包(小)*3\n   第51~100名：凡阶纹章*10+初级白玉*5+彩星魂碎片包(小)*2";
      }
      
      private function getRankRewardDesc() : String
      {
         var _loc7_:Array = null;
         var _loc2_:Array = null;
         var _loc1_:Array = null;
         var _loc3_:PropBaseData = null;
         var _loc6_:int = 0;
         var _loc8_:String = "\n\n排行榜奖励:\n";
         var _loc4_:Object = Global.g_ResourcesManager.getResXMLObject("propTowerRankReward");
         for each(var _loc5_:Object in _loc4_)
         {
            if(_loc5_ && !(_loc5_ is String))
            {
               _loc7_ = StringUtil.extractStringToIntArray(_loc5_["Rank"]);
               if(_loc7_[0] == _loc7_[1])
               {
                  _loc8_ += "第" + _loc7_[0] + "名: ";
               }
               else
               {
                  _loc8_ += "第" + _loc7_[0] + "-" + _loc7_[1] + "名: ";
               }
               _loc2_ = StringUtil.extractStringToArrayInArray(_loc5_["RewardList"]);
               _loc6_ = 0;
               while(_loc6_ < _loc2_.length)
               {
                  _loc1_ = _loc2_[_loc6_];
                  _loc3_ = GameData.g_propList.getProp(_loc1_[0]);
                  if(_loc6_ == _loc2_.length - 1)
                  {
                     _loc8_ += _loc3_.name + "x" + _loc1_[1] + "\n";
                  }
                  else
                  {
                     _loc8_ += _loc3_.name + "x" + _loc1_[1] + "、";
                  }
                  _loc6_++;
               }
            }
         }
         return _loc8_;
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            refreshPage();
         }
      }
      
      private function refreshPage() : void
      {
         m_txtPageNum.text = m_curPage + "/" + m_maxPage;
         refreshData();
      }
      
      public function refreshData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = (m_curPage - 1) * m_pageSize;
         _loc2_ = 0;
         while(_loc2_ < m_pageSize)
         {
            m_scoreVec[_loc2_].setData(m_list[_loc1_ + _loc2_]);
            _loc2_++;
         }
      }
      
      public function refresh(param1:*) : void
      {
         m_curPage = 1;
         m_list = param1;
         var _loc2_:int = int(m_list.length);
         this.m_maxPage = 0;
         if(_loc2_ % this.m_pageSize == 0)
         {
            this.m_maxPage = _loc2_ / this.m_pageSize;
         }
         else
         {
            this.m_maxPage = int(_loc2_ / this.m_pageSize) + 1;
         }
         refreshPage();
         if(ThousandTowerControl.getInstance().myRank > 0)
         {
            m_txtMyRank.text = ThousandTowerControl.getInstance().myRank.toString();
         }
         else
         {
            m_txtMyRank.text = "未上榜";
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         if(initialized)
         {
            return;
         }
         resourceName = "ThousandTower";
         mainViewClass = "FlaClassThousandTowerRank";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         this.windowClose();
      }
   }
}

