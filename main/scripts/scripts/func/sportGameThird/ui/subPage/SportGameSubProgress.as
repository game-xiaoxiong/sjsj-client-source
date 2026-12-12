package func.sportGameThird.ui.subPage
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportGameProgressConfigData;
   import func.sportGameThird.ui.SportGameItemProgress;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ImageProcessUtil;
   import wx.core.UIComponent;
   
   public class SportGameSubProgress extends CommonSubUI
   {
      
      private var m_btnScore:SimpleButton;
      
      private var m_mcProgress:MovieClip;
      
      private var m_txtDate:TextField;
      
      private var m_progressItemVec:Vector.<SportGameItemProgress>;
      
      private var m_btnJump:SimpleButton;
      
      private var m_mcStepVec:Vector.<MovieClip>;
      
      public function SportGameSubProgress(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         super.abs_initChildrenName();
         m_progressItemVec = new Vector.<SportGameItemProgress>();
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            m_progressItemVec.push(new SportGameItemProgress(m_content["fla_mcProgress" + _loc2_],m_parentPanel,_loc2_));
            m_progressItemVec[_loc2_ - 1].abs_update();
            ImageProcessUtil.getInstance().brightness(m_progressItemVec[_loc2_ - 1].content,-80);
            _loc2_++;
         }
         m_mcProgress = m_content["fla_mcStep"];
         m_btnScore = m_content["fla_btnScore"];
         m_btnScore.addEventListener("click",onScoreClick);
         m_txtDate = m_content["fla_txtDate"];
         var _loc1_:String = CommonUtils.getChangeTimeFormat(DateManage.getInstance().getTime().time / 1000,3,3);
         m_txtDate.text = "今天是" + _loc1_;
         m_mcProgress.gotoAndStop(SportGameProgressConfigData.getInstance().getTodayProgress());
         m_btnJump = m_content["fla_btnEnter"];
         m_btnJump.addEventListener("click",onUIClick);
         m_mcStepVec = new Vector.<MovieClip>();
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            m_mcStepVec.push(m_content["fla_mcStep" + (_loc3_ + 1)]);
            m_mcStepVec[_loc3_].gotoAndStop(1);
            _loc3_++;
         }
      }
      
      private function onUIClick(param1:MouseEvent) : void
      {
         switch(SportGameThirdControl.getInstance().nowStep - 1)
         {
            case 0:
               SportGameThirdControl.getInstance().openPanel(1,{"PARAM_SELECT_INDEX":1});
               break;
            case 1:
               SportGameThirdControl.getInstance().openPanel(5);
               m_parentPanel.hide();
               break;
            case 2:
               SportGameThirdControl.getInstance().openPanel(5);
               m_parentPanel.hide();
               break;
            case 3:
               SportGameThirdControl.getInstance().openPanel(1,{"PARAM_SELECT_INDEX":7});
               break;
            case 4:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("武运会已结束");
         }
      }
      
      private function onScoreClick(param1:MouseEvent) : void
      {
         SportGameThirdControl.getInstance().openSocrePanel();
      }
      
      override public function abs_update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         super.abs_update();
         m_mcProgress.gotoAndStop(SportGameThirdControl.getInstance().nowStep);
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            m_mcStepVec[_loc2_].gotoAndStop(1);
            m_mcStepVec[_loc2_].filters = null;
            if(_loc2_ + 1 < SportGameThirdControl.getInstance().nowStep)
            {
               m_mcStepVec[_loc2_].filters = ColorTool.FILTER_GREY_COLOR;
            }
            ImageProcessUtil.getInstance().brightness(m_progressItemVec[_loc2_].content,-80);
            _loc2_++;
         }
         if(SportGameThirdControl.getInstance().nowStep > 0)
         {
            _loc1_ = SportGameThirdControl.getInstance().nowStep - 1;
            m_mcStepVec[_loc1_].gotoAndStop(2);
            ImageProcessUtil.getInstance().brightness(m_progressItemVec[_loc1_].content,0);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_className = "SportGameThirdProgress_Mc";
         m_resourceName = "SportGameThirdProgress";
      }
   }
}

