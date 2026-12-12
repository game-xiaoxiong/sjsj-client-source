package func.barracks.godCamp.teamRank
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class RewardPreviewSubPanel
   {
      
      private static const PASS_ID:Array = [0,217922,122902,217942];
      
      private var m_mainView:MovieClip;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 3;
      
      private var m_gridVec:Vector.<RewardPreviewGrid>;
      
      private var m_txtCampValue:F_label;
      
      private var m_vecTabBtn:Vector.<F_button>;
      
      private var m_tabIndex:int = 1;
      
      private var m_list:Array;
      
      public function RewardPreviewSubPanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         abs_initChildrenName();
      }
      
      private function abs_initChildrenName() : void
      {
         var _loc3_:RewardPreviewGrid = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         m_txtCampValue = new F_label(m_mainView["fla_txtCampValue"]);
         var _loc2_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc2_["fla_btnPrePage"];
         m_btnNextPage = _loc2_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc2_["fla_textPageNum"];
         m_gridVec = new Vector.<RewardPreviewGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            _loc3_ = new RewardPreviewGrid(_loc1_,m_mainView["fla_mcItem" + _loc1_]);
            m_gridVec.push(_loc3_);
            _loc1_++;
         }
         m_vecTabBtn = new Vector.<F_button>();
         _loc1_ = 1;
         while(_loc1_ < 4)
         {
            m_vecTabBtn.push(new F_button(m_mainView["fla_btn" + _loc1_]));
            m_vecTabBtn[_loc1_ - 1].index = _loc1_;
            m_vecTabBtn[_loc1_ - 1].addEventListener("click",OnBtnTabClicked);
            _loc1_++;
         }
      }
      
      private function OnBtnTabClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         if(this.m_tabIndex != _loc2_.index)
         {
            switchTab(_loc2_.index);
         }
      }
      
      public function switchTab(param1:int) : void
      {
         for each(var _loc2_:F_button in m_vecTabBtn)
         {
            _loc2_.selected = false;
         }
         if(this.m_tabIndex != param1)
         {
            this.m_tabIndex = param1;
         }
         m_vecTabBtn[this.m_tabIndex - 1].selected = true;
         this.refreshView();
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
         var _loc3_:RewardPreviewGrid = null;
         var _loc2_:int = 0;
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
         var _loc1_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc2_ = 0;
         while(_loc2_ < this.m_pageSize)
         {
            _loc3_ = m_gridVec[_loc2_];
            _loc3_.setData(m_list[_loc2_ + _loc1_]);
            _loc2_++;
         }
      }
      
      private function refreshView() : void
      {
         m_list = CampRankControl.getInstance().passRewardCfgList(PASS_ID[this.m_tabIndex]);
         var _loc1_:int = int(m_list.length);
         this.m_maxPage = _loc1_ / this.m_pageSize;
         if(_loc1_ % this.m_pageSize != 0)
         {
            this.m_maxPage += 1;
         }
         this.m_curPage = 1;
         refreshPage();
      }
      
      private function compare(param1:Object, param2:Object) : int
      {
         return undefined;
      }
      
      public function update() : void
      {
         this.m_txtCampValue.text = CampRankControl.getInstance().campValue.toString();
         switchTab(this.m_tabIndex);
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
   }
}

