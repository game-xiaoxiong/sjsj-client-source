package func.barracks.godCamp.ui.subPage
{
   import event.LocalEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class GodCampActivity extends CommonSubUI
   {
      
      private var m_activityInfo:Array;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 2;
      
      private var m_pageSize:int = 4;
      
      private var m_btnPre:SimpleButton;
      
      private var m_btnNext:SimpleButton;
      
      private var m_txtPageNum:F_label;
      
      private var m_activityVec:Vector.<GodCampActivityItem>;
      
      public function GodCampActivity(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initialize();
         m_btnPre = m_content["fla_btnPrePage"] as SimpleButton;
         m_btnNext = m_content["fla_btnNextPage"] as SimpleButton;
         m_txtPageNum = new F_label(m_content["fla_textPageNum"] as TextField);
         m_btnPre.addEventListener("click",onPrePage);
         m_btnNext.addEventListener("click",onNextPage);
         m_btnPre.visible = false;
         m_btnNext.visible = false;
         m_txtPageNum.visible = false;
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
         var _loc3_:GodCampActivityItem = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= this.m_pageSize)
         {
            _loc2_ = (this.m_curPage - 1) * this.m_pageSize + _loc1_ - 1;
            _loc3_ = m_activityVec[_loc1_ - 1];
            _loc3_.resetData(m_activityInfo[_loc2_] as Object);
            _loc1_++;
         }
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         this.refreshPage();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_className = "GodCamp_SubPage_Activity";
         m_resourceName = "GodCamp";
      }
      
      protected function initialize() : void
      {
         initInfo();
         initItem();
      }
      
      private function initInfo() : void
      {
         m_activityInfo = [];
         m_activityInfo.push({
            "bitmapName":"SJ_GodCamp_Activity_Pass",
            "callback":click_TeamPass
         });
         m_activityInfo.push({
            "bitmapName":"SJ_GodCamp_Activity_Bless",
            "callback":click_Bless
         });
         m_activityInfo.push({
            "bitmapName":"SJ_GodCamp_Activity_Military",
            "callback":click_Military
         });
         m_activityInfo.push({
            "bitmapName":"SJ_GodCamp_Activity_Auction",
            "callback":click_Auction
         });
      }
      
      private function click_Bless() : void
      {
         this.dispatchEvent(new LocalEvent("GODCAMP_ACTIVITY_CLICK",3));
      }
      
      private function click_Auction() : void
      {
         this.dispatchEvent(new LocalEvent("GODCAMP_ACTIVITY_CLICK",4));
      }
      
      private function click_TeamPass() : void
      {
         this.dispatchEvent(new LocalEvent("GODCAMP_ACTIVITY_CLICK",5));
      }
      
      private function click_2v2() : void
      {
         PromptControl.getInstance().autoDestroyTextAtMousePosition("军营2v2功能正在优化中，敬请期待");
      }
      
      private function click_MentalMethod() : void
      {
         this.dispatchEvent(new LocalEvent("GODCAMP_ACTIVITY_CLICK",1));
      }
      
      private function click_Military() : void
      {
         this.dispatchEvent(new LocalEvent("GODCAMP_ACTIVITY_CLICK",2));
      }
      
      private function click_3v3() : void
      {
         this.dispatchEvent(new LocalEvent("GODCAMP_ACTIVITY_CLICK",2));
      }
      
      private function initItem() : void
      {
         var _loc1_:int = 0;
         var _loc2_:GodCampActivityItem = null;
         m_activityVec = new Vector.<GodCampActivityItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            _loc2_ = new GodCampActivityItem(m_content["fla_activityItem" + (_loc1_ + 1)] as MovieClip,m_parentPanel,_loc1_ + 1);
            m_activityVec.push(_loc2_);
            _loc1_++;
         }
      }
   }
}

