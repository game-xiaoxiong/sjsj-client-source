package func.rechargeQuestion
{
   import cfg.Global;
   import flash.display.SimpleButton;
   import func.Poster.ChargeACData;
   import func.Poster.FirstRechargeControl;
   import func.springSoulBack.QuestionBtnControl;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class RechargeQuestionModule
   {
      
      private static var m_instance:RechargeQuestionModule;
      
      private var m_questionButton:SimpleButton;
      
      private var m_panel:RechargeQuestionPanel;
      
      private var m_soulArr:Array;
      
      public function RechargeQuestionModule()
      {
         super();
         if(m_instance)
         {
            throw new Error("RechargeQuestionModule是单例");
         }
      }
      
      public static function getInstance() : RechargeQuestionModule
      {
         if(m_instance == null)
         {
            m_instance = new RechargeQuestionModule();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         m_questionButton = null;
         if(!m_panel)
         {
            m_panel = new RechargeQuestionPanel();
         }
         m_panel.show();
      }
      
      public function closePanel(param1:Boolean) : void
      {
         this.m_panel.hide();
         if(param1)
         {
            this.showButton();
         }
      }
      
      public function showButton() : void
      {
         if(!m_questionButton)
         {
            m_questionButton = Global.g_ResourcesManager.getResForDisObj("Fla_FirstRechargeQuestion_Btn") as SimpleButton;
            QuestionBtnControl.getInstance().pushBtn(m_questionButton,openPanel);
         }
      }
      
      public function receiveSurveyInfo(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:int = int(DateManage.getInstance().getCheckedTime().fullYearUTC);
         var _loc6_:int = int(DateManage.getInstance().getCheckedTime().monthUTC);
         var _loc5_:Date = new Date(_loc4_,_loc6_,1,0);
         _loc5_.time -= 28800000;
         if(param1 > _loc5_.time / 1000 || param2 > _loc5_.time / 1000)
         {
            if(param3 < _loc5_.time / 1000)
            {
               this.showButton();
            }
         }
      }
      
      public function getSoulIdByIndex(param1:int) : int
      {
         var _loc3_:Date = null;
         var _loc2_:ChargeACData = null;
         if(!m_soulArr)
         {
            _loc3_ = DateManage.getInstance().getCheckedTime();
            _loc2_ = FirstRechargeControl.getInstance().getRewardDataByIndex(_loc3_.fullYearUTC * 100 + _loc3_.monthUTC + 1);
            if(!_loc2_)
            {
               PromptControl.getInstance().debugText("首充调查配置不存在");
               return 0;
            }
            m_soulArr = _loc2_.researchList;
         }
         return m_soulArr[param1];
      }
   }
}

