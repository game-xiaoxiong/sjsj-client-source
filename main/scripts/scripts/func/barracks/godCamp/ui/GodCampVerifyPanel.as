package func.barracks.godCamp.ui
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.barracks.invite.BarracksInviteOnePlayerItem;
   import func.barracks.protocal.GodCampSend;
   import ui.commonComponent.CommonPageControl;
   
   public class GodCampVerifyPanel extends GodCampBasePanel
   {
      
      private var m_txtCampName:TextField;
      
      private var m_btnReject:GodCampFuncBtn;
      
      private var m_pageControl:CommonPageControl;
      
      private var m_txtApplyNum:TextField;
      
      private var m_mcPlayerVec:Vector.<BarracksInviteOnePlayerItem>;
      
      public function GodCampVerifyPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_txtApplyNum = m_mainView["fla_txtApplyList"];
         m_mcPlayerVec = new Vector.<BarracksInviteOnePlayerItem>();
         m_txtCampName = m_mainView["fla_txtCampName"];
         m_btnReject = new GodCampFuncBtn(m_mainView["fla_btnReject"],17);
         m_pageControl = new CommonPageControl(m_mainView,this,0);
         _loc1_ = 1;
         while(_loc1_ <= 10)
         {
            m_mcPlayerVec.push(new BarracksInviteOnePlayerItem(m_mainView["fla_mcPlayer" + _loc1_] as MovieClip,this,_loc1_));
            m_mcPlayerVec[_loc1_ - 1].inviteCallback = requestVerify;
            m_pageControl.pushPageItem(m_mcPlayerVec[_loc1_ - 1]);
            _loc1_++;
         }
      }
      
      private function requestVerify(param1:int, param2:int) : void
      {
         GodCampSend.request_handle_barracks_applicant(param1,param2);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GodCamp_Verify";
         mainViewClass = "GodCamp_Verify_Mc";
         moveable = false;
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
         m_pageControl.dataLength = m_funcData.applicantPlayerVec.length;
         m_pageControl.abs_update();
         m_txtApplyNum.text = m_funcData.applicantPlayerVec.length.toString();
         m_txtCampName.text = m_funcData.godCampName;
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

