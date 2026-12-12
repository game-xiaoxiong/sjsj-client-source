package func.yecha.ui
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import func.kingdom.KingdomModule;
   import func.yecha.YechaControl;
   import func.yecha.data.YechaData;
   import func.yecha.protocal.YechaSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonAnnounceTabPage;
   import ui.commonComponent.CommonWindow;
   import ui.commonComponent.TabPageClickEvent;
   
   public class YechaAnnouncePanel extends CommonWindow
   {
      
      private var m_ed:MovieClip;
      
      private var m_littleYecha:MovieClip;
      
      private var m_announceTabPage:CommonAnnounceTabPage;
      
      private var m_btn:SimpleButton;
      
      public function YechaAnnouncePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_announceTabPage = new CommonAnnounceTabPage(m_mainView,this,0);
         m_announceTabPage.addEventListener("CLICK",onClickTab);
         m_ed = m_announceTabPage.getSubPage(3)["fla_mcEd"];
         m_littleYecha = m_announceTabPage.getSubPage(3)["fla_mcYecha"];
         m_btn = m_announceTabPage.getSubPage(3)["fla_btn1"];
         pushMovingObject(m_littleYecha);
      }
      
      private function onClickTab(param1:TabPageClickEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc3_:String = null;
         switch(param1.fromIndex)
         {
            case 11:
               KingdomModule.getInstance().openPanel();
               if(!KingdomModule.getInstance().checkIsRecover())
               {
                  _loc3_ = "收复城池后才可以查看最新剧情哦";
                  _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",3);
                  _loc2_.yesLabel = "确认";
                  PromptWindowControl.getInstance().prompt(_loc2_);
               }
               this.hide();
               break;
            case 21:
            case 22:
            case 23:
            case 24:
               this.hide();
               if(KingdomModule.getInstance().checkIsRecover())
               {
                  YechaControl.getInstance().showFuncPanel(1);
               }
               else
               {
                  KingdomModule.getInstance().openPanel();
                  _loc3_ = "收复城池后才可以查看最新剧情哦";
                  _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",3);
                  _loc2_.yesLabel = "确认";
                  PromptWindowControl.getInstance().prompt(_loc2_);
               }
               break;
            case 31:
               YechaSend.request_dream_rewardNormalBag();
               break;
            case 4:
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "YechaAnnounce";
         mainViewClass = "YechaAnnounce_Mainview_Mc";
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
         var _loc1_:YechaData = YechaControl.getInstance().funcData;
         m_ed.visible = _loc1_.myDreamBagData.checkHaveGetBag();
         m_btn.visible = !_loc1_.myDreamBagData.checkHaveGetBag();
         if(_loc1_.myDreamBagData.checkHaveGetBag())
         {
            m_announceTabPage.setTabPageIndex(1);
         }
         else
         {
            m_announceTabPage.setTabPageIndex(3);
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

