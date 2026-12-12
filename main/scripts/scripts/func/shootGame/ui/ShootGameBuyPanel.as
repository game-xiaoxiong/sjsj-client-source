package func.shootGame.ui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.shootGame.ShootGameControl;
   import func.shootGame.data.ShootGameData;
   import func.shootGame.protocal.ShootGameSend;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   
   public class ShootGameBuyPanel extends CommonWindow
   {
      
      private var m_buyItemVec:Vector.<ShootGameBuyItem>;
      
      private var m_btnStartGame:SimpleButton;
      
      private var m_txtScore:F_label;
      
      private var m_funcData:ShootGameData;
      
      private var m_txtFreeTime:F_label;
      
      private var m_txtScoreTime:F_label;
      
      public function ShootGameBuyPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_funcData = ShootGameControl.getInstance().funcData;
         m_buyItemVec = new Vector.<ShootGameBuyItem>();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_buyItemVec.push(new ShootGameBuyItem(m_mainView["fla_mcBuy" + _loc1_],this,_loc1_));
            m_buyItemVec[_loc1_ - 1].abs_update();
            _loc1_++;
         }
         m_btnStartGame = m_mainView["fla_btnStartGame"];
         m_btnStartGame.addEventListener("click",onMouseClick);
         m_txtScore = new F_label(m_mainView["fla_txtScore"]);
         m_txtScore.bold = true;
         m_txtFreeTime = new F_label(m_mainView["fla_txtFreeTime"]);
         m_txtScoreTime = new F_label(m_mainView["fla_txtScoreTime"]);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         this.hide();
         ShootGameControl.getInstance().openPanel(1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ShootGame";
         mainViewClass = "ShootGame_Buy_Panel";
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
         m_txtScore.text = m_funcData.scoreLeaveTime.toString();
         m_txtFreeTime.text = m_funcData.freeTimeLeave.toString();
         m_txtScoreTime.text = m_funcData.scoreLeaveTime.toString();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         ShootGameSend.request_shoot_data();
         ShootGameSend.request_shoot_reward_record();
      }
   }
}

