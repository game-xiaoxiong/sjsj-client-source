package func.sportGameThird.ui
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.sportGameThird.protocal.SportSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import utils.DisplayObjectUtils;
   
   public class SportGameResetNationPanel extends CommonWindow
   {
      
      private var m_vecNationBtn:Vector.<F_button>;
      
      private var m_vecLevelBtn:Vector.<F_button>;
      
      private var m_btnConfirm:SimpleButton;
      
      private var m_iSelNation:int;
      
      private var m_arrSelLevel:Array = [0,0,0,0];
      
      private const LEVEL_POINT:Array = [0,63000,69000,81000,102000,102999];
      
      public function SportGameResetNationPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:F_button = null;
         super.abs_initChildrenName();
         m_mainView.x = 100;
         m_mainView.y = 10;
         m_vecNationBtn = new Vector.<F_button>();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            _loc2_ = new F_button(m_mainView["fla_btnNation" + _loc1_]);
            _loc2_.index = _loc1_;
            m_vecNationBtn.push(_loc2_);
            _loc1_++;
         }
         m_vecLevelBtn = new Vector.<F_button>();
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            _loc2_ = new F_button(m_mainView["fla_btnLevel" + _loc1_]);
            _loc2_.index = _loc1_;
            m_vecLevelBtn.push(_loc2_);
            _loc1_++;
         }
         m_btnConfirm = m_mainView["fla_btnConfirm"];
         RegisterEvent();
      }
      
      private function RegisterEvent() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_vecNationBtn.length)
         {
            m_vecNationBtn[_loc1_].addEventListener("click",OnBtnNationClicked);
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < m_vecLevelBtn.length)
         {
            m_vecLevelBtn[_loc1_].addEventListener("click",OnBtnLevelClicked);
            _loc1_++;
         }
         m_btnConfirm.addEventListener("click",OnBtnConfirmClicked);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SportGameThirdResetNation";
         mainViewClass = "SportGameResetNationPanel";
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
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      private function OnBtnNationClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         SelectedNation(_loc2_.index);
      }
      
      private function OnBtnLevelClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         SelectedLevel(_loc2_.index);
      }
      
      private function OnBtnConfirmClicked(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc5_:String = null;
         var _loc4_:PromptMsgCanCallBack = null;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            if(m_arrSelLevel[_loc3_] == 0)
            {
               _loc5_ = "还有国家的声望值没有选择";
               _loc4_ = new PromptMsgCanCallBack(_loc5_,"系统提示",3);
               _loc4_.yesLabel = "确认";
               PromptWindowControl.getInstance().prompt(_loc4_);
               return;
            }
            _loc2_.push(LEVEL_POINT[m_arrSelLevel[_loc3_]]);
            _loc3_++;
         }
         SportSend.requestNationCompensateGet(_loc2_);
         this.hide();
      }
      
      private function SelectedNation(param1:int) : void
      {
         var _loc2_:int = 0;
         if(param1 == m_iSelNation || param1 < 1 || param1 > m_vecNationBtn.length)
         {
            return;
         }
         if(m_iSelNation != 0)
         {
            m_vecNationBtn[m_iSelNation - 1].selected = false;
            _loc2_ = int(m_arrSelLevel[m_iSelNation - 1]);
            if(_loc2_ != 0)
            {
               m_vecLevelBtn[_loc2_ - 1].selected = false;
            }
         }
         m_iSelNation = param1;
         m_vecNationBtn[m_iSelNation - 1].selected = true;
         _loc2_ = int(m_arrSelLevel[m_iSelNation - 1]);
         if(_loc2_ != 0)
         {
            m_vecLevelBtn[_loc2_ - 1].selected = true;
         }
      }
      
      private function SelectedLevel(param1:int) : void
      {
         var _loc4_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(m_iSelNation == 0)
         {
            _loc4_ = "请先选择国家";
            _loc2_ = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
            _loc2_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         var _loc3_:int = int(m_arrSelLevel[m_iSelNation - 1]);
         if(param1 == _loc3_ || param1 < 1 || param1 > m_vecLevelBtn.length)
         {
            return;
         }
         if(_loc3_ != 0)
         {
            m_vecLevelBtn[_loc3_ - 1].selected = false;
         }
         m_vecLevelBtn[param1 - 1].selected = true;
         m_arrSelLevel[m_iSelNation - 1] = param1;
      }
   }
}

