package newFunc.animalCamp
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.tip.F_itemTip;
   import utils.DisplayObjectUtils;
   
   public class AnimalCampExchange extends CommonWindow
   {
      
      private var m_points:TextField;
      
      private var m_tip:F_itemTip;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 6;
      
      private var m_rewardVec:Vector.<AnimalCampExchangeItem>;
      
      private var m_list:Array = [[620011,1],[620021,1],[620031,1],[620012,1],[620033,1],[620022,1],[620013,1],[620032,1],[620023,1]];
      
      private var m_pd:PropBaseData;
      
      public function AnimalCampExchange()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:AnimalCampExchangeItem = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnPrePage = m_mainView["fla_mcPage"]["fla_btnPrePage"];
         m_btnNextPage = m_mainView["fla_mcPage"]["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = m_mainView["fla_mcPage"]["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
         m_rewardVec = new Vector.<AnimalCampExchangeItem>();
         _loc1_ = 0;
         while(_loc1_ < this.m_pageSize)
         {
            _loc2_ = new AnimalCampExchangeItem(_loc1_,m_mainView["fla_mcExchange"]["fla_mcItem" + _loc1_]);
            m_rewardVec.push(_loc2_);
            _loc1_++;
         }
         m_points = m_mainView["fla_txtPoints"];
         m_tip = new F_itemTip(m_mainView["fla_btnTip"]);
         m_tip.tipWidth = 300;
         m_tip.tipContent = "<font color=\'#00FF00\'>异兽核心获取途径:</font>\n1.每丢弃或放生资质为20的天命兽（仅限火麒麟、神鳌、鲮龙、神鹿、巴蛇、九尾狐、夔牛、千年蜈蚣、蛊雕），即可获得异兽核心*100。\n2.元宝购买。";
         this.update();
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
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
         this.refreshView();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "AnimalCampExchange";
         mainViewClass = "AnimalCampExchangePanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         DisplayObjectUtils.stopMovieClip(m_mainView);
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         this.update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.update();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(this.m_mainView)
         {
            _loc1_ = int(m_list.length);
            this.m_maxPage = 0;
            if(_loc1_ % this.m_pageSize == 0)
            {
               this.m_maxPage = _loc1_ / this.m_pageSize;
            }
            else
            {
               this.m_maxPage = int(_loc1_ / this.m_pageSize) + 1;
            }
            if(this.m_maxPage == 0)
            {
               this.m_curPage = 0;
            }
            this.m_pd = GameData.g_propList.getProp(630038);
            this.m_pd.curHeapNum = AnimalCampDataControl.getInstance().getBeastMaterialCount(630038);
            m_points.text = this.m_pd.curHeapNum;
            this.refreshPage();
         }
      }
      
      private function refreshView() : void
      {
         var _loc3_:AnimalCampExchangeItem = null;
         var _loc4_:Array = null;
         var _loc2_:int = 0;
         var _loc1_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc2_ = 0;
         while(_loc2_ < this.m_pageSize)
         {
            _loc3_ = m_rewardVec[_loc2_];
            _loc4_ = m_list[_loc2_ + _loc1_];
            _loc3_.setData(_loc4_);
            _loc2_++;
         }
      }
   }
}

