package func.OldPlayerBack.ui
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.OldPlayerBack.OldPlayerBackControl;
   import func.OldPlayerBack.data.OldPlayerBackConfigData;
   import func.OldPlayerBack.data.OldPlayerBackConfigDataItem;
   import func.OldPlayerBack.data.OldPlayerBackData;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import utils.DisplayObjectUtils;
   
   public class OldPlayerBackSignInPanel extends CommonWindow
   {
      
      private static const STAR_NUM:int = 8;
      
      private var m_mcSignInEd:MovieClip;
      
      private var m_btnSign:SimpleButton;
      
      private var m_starVec:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var m_mcStarAnimation:MovieClip;
      
      private var m_funcData:OldPlayerBackData;
      
      private var m_btnHide:SimpleButton;
      
      public function OldPlayerBackSignInPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnSign = m_mainView["fla_btnSign"];
         m_btnSign.addEventListener("click",onSignClick);
         _loc1_ = 1;
         while(_loc1_ <= 8)
         {
            m_starVec.push(m_mainView["fla_mcStar" + _loc1_]);
            _loc1_++;
         }
         m_mcSignInEd = m_mainView["fla_mcSignInEd"];
         m_mcSignInEd.visible = false;
         m_mcStarAnimation = Global.g_ResourcesManager.getResForDisObj("OldPlayerBack_Animation_Mc") as MovieClip;
         DisplayObjectUtils.stopMovieClip(m_mcStarAnimation);
         m_funcData = OldPlayerBackControl.getInstance().funcData;
         updateStar(0);
         m_btnHide = m_mainView["fla_btnHide"];
         m_btnHide.addEventListener("click",onHideClick);
         m_btnHide.visible = false;
         pushMovingObject(m_mcStarAnimation);
      }
      
      private function updateByIfSignIn() : void
      {
      }
      
      private function onHideClick(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      private function onSignClick(param1:MouseEvent) : void
      {
         if(m_funcData.isSignIn)
         {
            PromptControl.getInstance().autoDestroyText("已签到，请明天再来");
         }
         else
         {
            OldPlayerBackControl.getInstance().requestSignIn();
         }
      }
      
      public function updateStar(param1:int = -1) : void
      {
         var _loc2_:int = 0;
         if(param1 == -1)
         {
            param1 = m_funcData.signDayNum;
         }
         _loc2_ = 0;
         while(_loc2_ < 8)
         {
            if(_loc2_ < param1)
            {
               m_starVec[_loc2_].gotoAndStop(2);
            }
            else
            {
               m_starVec[_loc2_].gotoAndStop(1);
            }
            _loc2_++;
         }
      }
      
      public function playStarAnimation(param1:int = -1) : void
      {
         if(param1 == -1)
         {
            param1 = m_funcData.signDayNum;
         }
         if(param1 >= m_starVec.length || param1 < 1)
         {
            PromptControl.getInstance().debugText("签到天数错了:" + param1,1);
            return;
         }
         m_mcStarAnimation.x = m_starVec[param1 - 1].x;
         m_mcStarAnimation.y = m_starVec[param1 - 1].y;
         m_mainView.addChild(m_mcStarAnimation);
         m_mcStarAnimation.gotoAndPlay(1);
         m_mcStarAnimation.addEventListener("enterFrame",onAnimationEnterFrame);
      }
      
      private function onAnimationEnterFrame(param1:Event) : void
      {
         if(m_mcStarAnimation.currentFrame == m_mcStarAnimation.totalFrames)
         {
            m_mainView.removeChild(m_mcStarAnimation);
            m_mcStarAnimation.removeEventListener("enterFrame",onAnimationEnterFrame);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "OldPlayerBack";
         mainViewClass = "OldPlayerBack_Roll_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         updateGrid();
         updateStar();
      }
      
      private function updateGrid() : void
      {
         var _loc2_:OldPlayerBackConfigDataItem = null;
         var _loc1_:PropBaseData = null;
         if(m_funcData.isSignIn)
         {
            _loc2_ = OldPlayerBackConfigData.getInstance().getItem(m_funcData.signDayNum);
            m_mcSignInEd.visible = true;
            m_btnSign.visible = false;
            m_btnSign.mouseEnabled = false;
            m_btnHide.visible = true;
         }
         else if(m_funcData.signDayNum + 1 <= OldPlayerBackConfigData.getInstance().getDicLength())
         {
            _loc2_ = OldPlayerBackConfigData.getInstance().getItem(m_funcData.signDayNum + 1);
            m_mcSignInEd.visible = false;
            m_btnSign.visible = true;
            m_btnSign.mouseEnabled = true;
            m_btnHide.visible = false;
         }
         if(_loc2_ && _loc2_.rewardList.length > 0)
         {
            _loc1_ = _loc2_.rewardList[0];
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

