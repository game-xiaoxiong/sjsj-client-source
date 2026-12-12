package func.sportGameThird.ui
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportChiBiData;
   import func.sportGameThird.protocal.ChiBiSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   
   public class SportGameChiBiChooseSoul extends CommonWindow
   {
      
      private var m_data:SportChiBiData;
      
      private var m_btnConfirm:SimpleButton;
      
      private var m_vecChooseSoulBtnVec:Vector.<SportGameItemChooseSoul>;
      
      public function SportGameChiBiChooseSoul(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnConfirm = m_mainView["fla_btnConfirm"];
         m_btnConfirm.addEventListener("click",onMouseClick);
         m_vecChooseSoulBtnVec = new Vector.<SportGameItemChooseSoul>();
         _loc1_ = 1;
         while(_loc1_ <= 8)
         {
            m_vecChooseSoulBtnVec.push(new SportGameItemChooseSoul(m_mainView["fla_btnChooseSoul" + _loc1_],this,_loc1_));
            _loc1_++;
         }
         m_data = SportGameThirdControl.getInstance().dataChiBi;
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var evt:MouseEvent = param1;
         var requestSetSoul:* = function():void
         {
            var _loc1_:int = 0;
            var _loc2_:Array = m_data.selectArr;
            var _loc3_:Array = [];
            _loc1_ = 0;
            while(_loc1_ < _loc2_.length)
            {
               if(_loc2_[_loc1_] != null && _loc2_[_loc1_] != "")
               {
                  _loc3_.push(_loc2_[_loc1_]);
               }
               _loc1_++;
            }
            ChiBiSend.request_campaign_set_soul(_loc3_.length,_loc3_);
         };
         var _str:String = "每天只可设置一次出战武魂，你确定以这个阵容出征烽火赤壁吗？";
         var _prompt:PromptMsgCanCallBack = new PromptMsgCanCallBack(_str,"系统提示",4);
         _prompt.yesLabel = "确认";
         _prompt.noLabel = "取消";
         _prompt.yesCallBack = requestSetSoul;
         PromptWindowControl.getInstance().prompt(_prompt);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SportGameChiBi";
         mainViewClass = "SportGameChiBi_ChooseSoul_Mc";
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
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

