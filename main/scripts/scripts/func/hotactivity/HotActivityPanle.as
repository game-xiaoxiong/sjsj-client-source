package func.hotactivity
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.MieMieYear.MieMieYearControl;
   import func.horseactivity.HorseController;
   import func.soulLevelReward.SoulLevelRewardModule;
   import func.specialReward.SpecialRewardControl;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class HotActivityPanle extends F_window
   {
      
      private static const BUTTON_NUM:int = 3;
      
      private static const BUTTON_POSITIONS:Array = [[150,106],[356,180],[663,137]];
      
      private static const BUTTON_SIGN_POSITIONS:Array = [[335,347],[600,427],[837,347]];
      
      private var m_btnsArr:Vector.<F_button>;
      
      private var m_btnSign:Vector.<MovieClip>;
      
      public function HotActivityPanle(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["HotActivity","HotActivityButton"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_HotActivity_MainView") as MovieClip;
         initPanel();
         updateData();
         super.createChildren();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateData();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      private function initPanel() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         m_btnsArr = new Vector.<F_button>();
         m_btnSign = new Vector.<MovieClip>();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = Global.g_ResourcesManager.getResForDisObj("SJ_HotActivity_Button" + (_loc2_ + 1)) as SimpleButton;
            if(_loc1_ == null)
            {
               PromptControl.getInstance().debugText("按钮资源有问题");
               return;
            }
            m_btnsArr.push(new F_button(_loc1_));
            m_btnsArr[_loc2_].name = "btn_" + _loc2_;
            m_btnsArr[_loc2_].x = BUTTON_POSITIONS[_loc2_][0];
            m_btnsArr[_loc2_].y = BUTTON_POSITIONS[_loc2_][1];
            m_mainView.addChild(m_btnsArr[_loc2_].getSelf());
            m_btnSign.push(Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip);
            m_btnSign[_loc2_].x = BUTTON_SIGN_POSITIONS[_loc2_][0];
            m_btnSign[_loc2_].y = BUTTON_SIGN_POSITIONS[_loc2_][1];
            m_btnSign[_loc2_].name = "sign_" + _loc2_;
            m_mainView.addChild(m_btnSign[_loc2_]);
            if(_loc2_ == 0)
            {
               SpecialRewardControl.getInstance().pushMovieClip(m_btnSign[_loc2_],15);
            }
            else
            {
               SpecialRewardControl.getInstance().pushMovieClip(m_btnSign[_loc2_],SpecialRewardControl.HOT_ACTIVITY[_loc2_]);
            }
            m_btnsArr[_loc2_].addEventListener("click",onClick);
            m_btnSign[_loc2_].addEventListener("click",onClickSign);
            _loc2_++;
         }
      }
      
      public function updateData() : void
      {
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         switch(param1.currentTarget.name)
         {
            case "btn_0":
               this.hide();
               SoulLevelRewardModule.getInstance().openPanel();
               break;
            case "btn_1":
               this.hide();
               MieMieYearControl.getInstance().openPanel(1);
               break;
            case "btn_2":
               HorseController.getInstance().openHorsePanel();
         }
      }
      
      private function onClickSign(param1:MouseEvent) : void
      {
         this.hide();
         switch(param1.currentTarget.name)
         {
            case "sign_0":
            case "sign_1":
            case "sign_2":
         }
      }
   }
}

