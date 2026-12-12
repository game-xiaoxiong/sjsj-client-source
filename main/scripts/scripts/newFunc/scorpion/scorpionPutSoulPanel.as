package newFunc.scorpion
{
   import control.prompt.PromptWindowControl;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.driveYearBeast.DriveYearBeastControl;
   import func.driveYearBeast.DriveYearBeastSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import utils.DateManage;
   
   public class scorpionPutSoulPanel extends CommonWindow
   {
      
      private var m_txtTime:TextField;
      
      private var m_txtLeftTime:TextField;
      
      private var m_btnSure:SimpleButton;
      
      private var m_gridVec:Vector.<SoulRecommendGrid>;
      
      private var m_putVec:Vector.<SoulPutOnItem>;
      
      private var leftTime:int = 45;
      
      private var m_leftTime:int;
      
      private var m_time:int;
      
      private var m_reclist:Array = [];
      
      public function scorpionPutSoulPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         super.abs_initChildrenName();
         m_mainView.x = 380;
         m_mainView.y = 160;
         m_txtTime = m_mainView["fla_txtTime"];
         m_txtLeftTime = m_mainView["fla_txtLeftTime"];
         m_btnSure = m_mainView["fla_btnSure"];
         m_gridVec = new Vector.<SoulRecommendGrid>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            this.m_gridVec.push(new SoulRecommendGrid(m_mainView["fla_mcRecommend" + _loc1_]));
            _loc1_++;
         }
         m_putVec = new Vector.<SoulPutOnItem>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            this.m_putVec.push(new SoulPutOnItem(m_mainView["fla_mcItem" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_btnSure.addEventListener("click",OnBtnSure);
      }
      
      private function OnBtnSure(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         _loc2_ = "当前派遣武魂的探索消耗时长为" + m_leftTime + "分钟";
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"提示",2,onOk);
         _loc3_.yesLabel = "确认派遣";
         _loc3_.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      private function onOk() : void
      {
         DriveYearBeastSend.requestFire();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ScorpionPanel";
         mainViewClass = "SJ_ScorpionPanel_PutSoul_MC";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         refresh();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         refresh();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      public function refresh() : void
      {
         var _loc4_:int = 0;
         _loc4_ = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc7_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc5_:int = DriveYearBeastControl.getInstance().m_finishTime;
         m_time = _loc5_ - _loc7_;
         var _loc2_:Boolean = true;
         if(DriveYearBeastControl.getInstance().m_isFinishExplore)
         {
            m_txtTime.visible = true;
            m_btnSure.visible = false;
            _loc2_ = false;
            this.m_txtTime.htmlText = "今日派遣已完成，请明日再来";
         }
         else if(m_time > 0)
         {
            m_txtTime.visible = true;
            m_btnSure.visible = false;
            _loc2_ = false;
            this.m_txtTime.htmlText = DateManage.getInstance().getTimeEnd(m_time) + "后完成此次派遣";
         }
         else
         {
            m_txtTime.visible = false;
            m_btnSure.visible = true;
            _loc2_ = true;
         }
         var _loc1_:int = DriveYearBeastControl.getInstance().m_day;
         var _loc6_:String = DriveYearBeastControl.getInstance().getSoulCFG(_loc1_);
         var _loc3_:Array = [];
         if(_loc1_ > 0 && _loc6_ != null)
         {
            _loc3_ = _loc6_.split(",");
         }
         _loc4_ = 0;
         while(_loc4_ < 6)
         {
            this.m_gridVec[_loc4_].resetData(_loc3_[_loc4_]);
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            this.m_putVec[_loc4_].update();
            this.m_putVec[_loc4_].isShowCancleBtn(_loc2_);
            _loc4_++;
         }
         m_reclist = _loc3_;
      }
      
      public function refreshLeftTime() : void
      {
         var _loc7_:int = 0;
         var _loc2_:Boolean = false;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         _loc7_ = 0;
         if(!m_mainView || !m_txtLeftTime)
         {
            return;
         }
         var _loc9_:Array = [];
         var _loc6_:Array = m_reclist || [];
         var _loc1_:Array = scorpionControl.getInstance().soulSearchList || [];
         _loc7_ = 1;
         while(_loc7_ <= 3)
         {
            _loc2_ = false;
            _loc5_ = int(_loc1_[_loc7_]);
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               if(_loc5_ == _loc6_[_loc8_])
               {
                  _loc2_ = true;
               }
               _loc8_++;
            }
            _loc9_[_loc7_ - 1] = _loc2_;
            _loc7_++;
         }
         var _loc4_:int = 0;
         var _loc3_:int = 45;
         _loc7_ = 0;
         while(_loc7_ < 3)
         {
            if(_loc9_[_loc7_] == 1)
            {
               _loc4_ += 1;
            }
            _loc7_++;
         }
         _loc3_ = leftTime - 5 * _loc4_;
         m_txtLeftTime.htmlText = "武魂派遣所需时长：" + _loc3_ + "分钟";
         m_leftTime = _loc3_;
      }
   }
}

