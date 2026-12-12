package newFunc.qiHunPass
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.qiHunPass.data.QiHunPassSend;
   import newFunc.teamHall.FindTeamListItem;
   import ui.commonComponent.CommonWindow;
   
   public class QiHunPassFindPanel extends CommonWindow
   {
      
      private var _mcPage:MovieClip;
      
      private var m_mcNoTeam:MovieClip;
      
      private var m_btnRefresh:SimpleButton;
      
      private var m_txtChallengeCount:TextField;
      
      private var m_mcTitle:MovieClip;
      
      private var m_btnSelect:MovieClip;
      
      private var m_mcSelect:MovieClip;
      
      private var m_txtName:TextField;
      
      private var m_mcType:MovieClip;
      
      private var m_mcSelectVec:Vector.<MovieClip>;
      
      private var m_gridVec:Vector.<FindTeamListItem>;
      
      private var m_list:Array;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 6;
      
      private var m_maxPassCnt:int = 3;
      
      private var m_selectIndex:int = 0;
      
      private const MODEL_SELECT:Array = ["全部","普通","精英","冒险","无双","炼狱"];
      
      public function QiHunPassFindPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc5_:FindTeamListItem = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:TextField = null;
         var _loc2_:MovieClip = null;
         super.abs_initChildrenName();
         m_mainView.x = 90;
         m_mainView.y = 80;
         _mcPage = m_mainView["fla_mcPage"];
         m_btnPrePage = _mcPage["fla_btnPrePage"];
         m_btnNextPage = _mcPage["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _mcPage["fla_textPageNum"];
         m_gridVec = new Vector.<FindTeamListItem>();
         _loc4_ = 0;
         while(_loc4_ < m_pageSize)
         {
            _loc5_ = new FindTeamListItem(_loc4_,m_mainView["fla_mcItem" + _loc4_],4);
            m_gridVec.push(_loc5_);
            _loc4_++;
         }
         m_btnRefresh = m_mainView["fla_btnRefreshTeam"];
         m_btnRefresh.addEventListener("click",onRefresh);
         m_txtChallengeCount = m_mainView["fla_mcChallengeCount"];
         m_txtChallengeCount.text = "0/" + m_maxPassCnt;
         m_mcTitle = m_mainView["fla_mcTitle"];
         m_mcTitle.gotoAndStop(1);
         m_btnSelect = m_mainView["fla_btnSelect"];
         m_btnSelect.addEventListener("click",onSelectClick);
         m_btnSelect.buttonMode = true;
         m_txtName = m_btnSelect["fla_txtType"];
         m_txtName.text = "全部";
         m_txtName.mouseEnabled = false;
         m_mcType = m_btnSelect["fla_mcType"];
         m_mcType.gotoAndStop(1);
         m_mcSelect = m_mainView["fla_mcSelect"];
         m_mcSelect.visible = false;
         m_mcSelect.buttonMode = true;
         m_mcSelectVec = new Vector.<MovieClip>();
         _loc3_ = 0;
         while(_loc3_ < 6)
         {
            _loc1_ = m_mcSelect["fla_mcItem" + (_loc3_ + 1)]["fla_txtName"];
            _loc1_.text = MODEL_SELECT[_loc3_];
            _loc1_.mouseEnabled = false;
            _loc2_ = m_mcSelect["fla_mcItem" + (_loc3_ + 1)]["fla_mcState"];
            _loc2_.gotoAndStop(1);
            m_mcSelect["fla_mcItem" + (_loc3_ + 1)].addEventListener("click",onSelectItemClick);
            m_mcSelectVec.push(m_mcSelect["fla_mcItem" + (_loc3_ + 1)]);
            m_mcSelectVec[_loc3_].buttonMode = true;
            _loc3_++;
         }
         m_mcNoTeam = m_mainView["fla_mcNoTeam"];
         m_mcNoTeam.visible = false;
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(this.m_curPage > 1)
         {
            this.m_curPage--;
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(this.m_curPage < this.m_maxPage)
         {
            this.m_curPage++;
            refreshPage();
         }
      }
      
      public function refreshPage() : void
      {
         if(this.m_maxPage == 0)
         {
            this.m_curPage = 0;
         }
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
         this.refreshView();
      }
      
      private function refreshView() : void
      {
         var _loc3_:FindTeamListItem = null;
         var _loc2_:int = 0;
         var _loc1_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc2_ = 0;
         while(_loc2_ < this.m_pageSize)
         {
            _loc3_ = m_gridVec[_loc2_];
            _loc3_.setData(m_list[_loc2_ + _loc1_]);
            _loc2_++;
         }
      }
      
      public function update() : void
      {
         m_list = QiHunPassControl.getInstance().m_teamList;
         var _loc1_:int = int(m_list.length);
         this.m_maxPage = _loc1_ / this.m_pageSize;
         if(_loc1_ % this.m_pageSize != 0)
         {
            this.m_maxPage += 1;
         }
         this.m_curPage = 1;
         this.refreshPage();
         m_txtChallengeCount.text = QiHunPassControl.getInstance().m_chanllengeCount + "/" + m_maxPassCnt;
         _mcPage.visible = _loc1_ > 0;
         m_mcNoTeam.visible = _loc1_ <= 0;
         m_mcTitle.gotoAndStop(QiHunPassControl.getInstance().m_selectPassIndex);
         refreshSelectState();
      }
      
      private function onRefresh(param1:MouseEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         if(m_selectIndex > 0)
         {
            _loc2_ = QiHunPassControl.getInstance().getModelReward(QiHunPassControl.getInstance().m_selectPassIndex,m_selectIndex);
            if(_loc2_)
            {
               _loc3_ = int(_loc2_["AdId"]);
            }
         }
         QiHunPassSend.requestTeamListData(_loc3_);
      }
      
      private function onSelectClick(param1:MouseEvent) : void
      {
         m_mcSelect.visible = !m_mcSelect.visible;
         m_mcType.gotoAndStop(m_mcSelect.visible ? 2 : 1);
      }
      
      private function onSelectItemClick(param1:MouseEvent) : void
      {
         var _loc3_:Object = null;
         var _loc5_:MovieClip = param1.currentTarget as MovieClip;
         var _loc2_:int = m_mcSelectVec.indexOf(_loc5_);
         var _loc4_:int = 0;
         if(_loc2_ < 0)
         {
            return;
         }
         m_selectIndex = _loc2_;
         refreshSelectState();
         if(_loc2_ > 0)
         {
            _loc3_ = QiHunPassControl.getInstance().getModelReward(QiHunPassControl.getInstance().m_selectPassIndex,_loc2_);
            if(_loc3_)
            {
               _loc4_ = int(_loc3_["AdId"]);
            }
         }
         QiHunPassSend.requestTeamListData(_loc4_);
      }
      
      private function refreshSelectState() : void
      {
         var _loc1_:MovieClip = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_mcSelectVec.length)
         {
            _loc1_ = m_mcSelectVec[_loc2_]["fla_mcState"];
            _loc1_.gotoAndStop(_loc2_ == m_selectIndex ? 2 : 1);
            _loc2_++;
         }
         m_txtName.text = MODEL_SELECT[m_selectIndex];
         m_mcSelect.visible = false;
         m_mcType.gotoAndStop(1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "QiHunPassPanel";
         mainViewClass = "SJ_QiHunPass_Team";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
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
   }
}

