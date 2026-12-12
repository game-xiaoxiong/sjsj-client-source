package func.barracks.godCamp.ui
{
   import control.TimeManage;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.protocal.GodCampSend;
   import ui.commonComponent.CommonInputText;
   import ui.commonComponent.CommonPageControl;
   import ui.prompt.PromptControl;
   
   public class GodCampSearchPanel extends GodCampBasePanel
   {
      
      private var m_txtCd:TextField;
      
      private var m_cdTime:int = 0;
      
      private var m_txtSearchContent:CommonInputText;
      
      private var m_btnSearch:GodCampFuncBtn;
      
      private var m_searchItemVec:Vector.<GodCampSearchItem>;
      
      private var m_pageControl:CommonPageControl;
      
      private var m_btnApplyed:SimpleButton;
      
      private var m_btnRecommend:SimpleButton;
      
      public function GodCampSearchPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public function get cdTime() : int
      {
         return m_cdTime;
      }
      
      public function set cdTime(param1:int) : void
      {
         var value:int = param1;
         var checkCD:* = function():void
         {
            _leaveTime -= 1000;
            m_txtCd.text = (_leaveTime / 1000).toString();
            if(_leaveTime <= 0)
            {
               m_txtCd.text = "";
               m_btnSearch.visible = true;
               TimeManage.getInstance().remove(checkCD);
            }
         };
         m_cdTime = value;
         var _leaveTime:int = m_cdTime;
         if(m_cdTime > 0)
         {
            m_btnSearch.visible = false;
            TimeManage.getInstance().add(1000,checkCD);
         }
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_txtCd = m_mainView["fla_txtCd"];
         m_txtCd.text = "";
         m_btnApplyed = m_mainView["fla_btnApplyEd"];
         m_btnRecommend = m_mainView["fla_btnRecommended"];
         m_btnRecommend.addEventListener("click",onRecommendClick);
         m_btnApplyed.addEventListener("click",onApplyedClick);
         m_btnSearch = new GodCampFuncBtn(m_mainView["fla_btnSearch"],20);
         m_txtSearchContent = new CommonInputText(m_mainView["fla_txtSearch"],this,0,"搜索...");
         m_txtSearchContent.onEnterCallBack = requestSearch;
         m_pageControl = new CommonPageControl(m_mainView,this,0);
         m_searchItemVec = new Vector.<GodCampSearchItem>();
         _loc1_ = 1;
         while(_loc1_ <= 10)
         {
            m_searchItemVec.push(new GodCampSearchItem(m_mainView["fla_mcCampItem" + _loc1_],this,_loc1_));
            m_pageControl.pushPageItem(m_searchItemVec[_loc1_ - 1]);
            _loc1_++;
         }
         m_btnSearch.updateParamArr(m_txtSearchContent,this);
      }
      
      private function onRecommendClick(param1:MouseEvent) : void
      {
         GodCampControl.getInstance().updateGodCampPanel("Search",10);
      }
      
      private function onApplyedClick(param1:MouseEvent) : void
      {
         GodCampControl.getInstance().updateGodCampPanel("Search",12);
      }
      
      private function requestSearch() : void
      {
         GodCampSend.request_search_barracks(m_txtSearchContent.getContentStr());
      }
      
      private function onSearchClick(param1:MouseEvent) : void
      {
         if(m_txtSearchContent.getContentStr() == "")
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("请输入精确的军营名字");
            m_txtSearchContent.getFocus();
            return;
         }
         requestSearch();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GodCamp_Search";
         mainViewClass = "GodCamp_Search_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         switch(m_refreshType - 10)
         {
            case 0:
               m_pageControl.dataLength = m_funcData.recommendItemVec.length;
               m_pageControl.abs_update();
               break;
            case 1:
               m_pageControl.dataLength = 1;
               m_pageControl.abs_update();
               break;
            case 2:
               m_pageControl.dataLength = m_funcData.applicantGodCampIdArr.length;
               m_pageControl.abs_update();
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         GodCampSend.request_recommended_barracks_list();
      }
   }
}

