package control
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.ButtonLogCfg;
   import event.LocalEvent;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.gradualOpen.GradualOpenModule;
   import func.mission.MissionModule;
   import module.ModuleWithProgressBar;
   import net.protocol.achieve.Send;
   import ui.PopUpControl;
   import ui.achieve.PanelAchieve;
   import ui.achieve.base.AchieveCheck;
   import ui.achieve.base.AchieveInfo;
   import ui.activity.PromptMsgCanCallBack;
   
   public class AchieveControl extends ModuleWithProgressBar
   {
      
      private static var m_instance:AchieveControl;
      
      private var m_panelAchieve:PanelAchieve;
      
      private var m_achieveCheck:AchieveCheck;
      
      private var m_achieveInfo:AchieveInfo;
      
      private var m_openType:int;
      
      private var m_activityBtn:SimpleButton;
      
      public var openPage:int;
      
      public var red:int;
      
      private var m_alert:Boolean;
      
      public function AchieveControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         m_barType = 2;
      }
      
      public static function getInstance() : AchieveControl
      {
         if(!m_instance)
         {
            m_instance = new AchieveControl();
         }
         return m_instance;
      }
      
      override public function init() : void
      {
         super.init();
         loadSwf("Achieve_Res",false);
         loadSwf("Achieve_Prompt_Res",true);
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         m_panelAchieve = new PanelAchieve();
         m_achieveCheck = new AchieveCheck();
         m_achieveInfo = new AchieveInfo();
         openPanel();
      }
      
      public function showButton() : void
      {
      }
      
      protected function onActivityBtnClick(param1:MouseEvent) : void
      {
         getInstance().openPanel();
      }
      
      override public function openPanel() : void
      {
         super.openPanel();
         if(!m_isComplete)
         {
            if(!m_isLoading)
            {
               init();
            }
            return;
         }
         if(!m_panelAchieve.isPopUp)
         {
            if(m_openType == 1)
            {
               m_panelAchieve.openInit(1);
               m_openType = 0;
            }
            else if(m_openType == 2)
            {
               m_panelAchieve.openInit(2);
               m_openType = 0;
            }
            else
            {
               m_panelAchieve.openInit(0);
            }
            PopUpControl.addPopUp(m_panelAchieve);
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.Daily]));
            MissionModule.getInstance().openOrCloseTaskList(false);
            GradualOpenModule.getInstance().setPreOpenVisible(false);
         }
      }
      
      override public function closePanel() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(m_panelAchieve.isPopUp)
         {
            PopUpControl.removePopUp(m_panelAchieve);
         }
      }
      
      public function openAchieveCheckPanel() : void
      {
         if(!m_achieveCheck.isPopUp)
         {
            m_achieveCheck.openInit();
            m_achieveCheck.move(182,91);
            PopUpControl.addPopUp(m_achieveCheck,null,true);
         }
      }
      
      public function closeAchieveCheckPanel() : void
      {
         if(m_achieveCheck.isPopUp)
         {
            PopUpControl.removePopUp(m_achieveCheck);
         }
      }
      
      public function openInfoPanel(param1:Array) : void
      {
         if(!m_achieveInfo.isPopUp)
         {
            m_achieveInfo.openInit(param1);
            m_achieveInfo.move(360,182);
            PopUpControl.addPopUp(m_achieveInfo,null,true);
         }
      }
      
      public function openPanelByType(param1:int) : void
      {
         this.m_openType = param1;
         this.openPanel();
      }
      
      override public function openOrClosePanel() : void
      {
         if(!m_isComplete)
         {
            openPanel();
            return;
         }
         if(!m_panelAchieve.isPopUp)
         {
            openPanel();
         }
         else
         {
            closePanel();
         }
      }
      
      public function updateBack() : void
      {
         if(m_achieveInfo)
         {
            m_panelAchieve.updateBack();
         }
      }
      
      public function requestPassMissRetrieve(param1:int, param2:int, param3:int) : void
      {
         var _msg:String;
         var _prompt:PromptMsgCanCallBack;
         var _passId:int = param1;
         var _type:int = param2;
         var _price:int = param3;
         var onCheckBoxCallBack:* = function(param1:Boolean):void
         {
            m_alert = param1;
         };
         var confirmRequest:* = function():void
         {
            Send.getPassMissRetrieve(_passId,_type);
         };
         if(_type == 1)
         {
            if(!m_alert)
            {
               _msg = "确定用" + _price + "银两高级找回一次吗？";
               _prompt = new PromptMsgCanCallBack(_msg,"系统提示",4,confirmRequest);
               _prompt.checkLabel = "本次登录不再提示";
               _prompt.checkBoxCallBack = onCheckBoxCallBack;
               PromptWindowControl.getInstance().prompt(_prompt);
            }
            else
            {
               Send.getPassMissRetrieve(_passId,_type);
            }
         }
         else
         {
            Send.getPassMissRetrieve(_passId,_type);
         }
      }
   }
}

