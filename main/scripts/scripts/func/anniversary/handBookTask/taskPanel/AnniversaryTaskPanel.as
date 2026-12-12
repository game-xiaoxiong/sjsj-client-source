package func.anniversary.handBookTask.taskPanel
{
   import cfg.Global;
   import control.load.ResetBitmap;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.anniversary.AnniversaryModule;
   import func.anniversary.handBookTask.AnniversaryHandBookControl;
   import func.anniversary.handBookTask.AnniversaryHandBookTaskData;
   import func.handBook.HandBookModule;
   import net.protocol.anniversary.Send;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class AnniversaryTaskPanel extends F_window
   {
      
      private var m_btnGo:SimpleButton;
      
      private var m_btnGet:SimpleButton;
      
      private var m_btnGoPuzzle:SimpleButton;
      
      private var m_txtDescribe:F_label;
      
      private var m_mcRewardHolder:MovieClip;
      
      private var m_bitmapReward:ResetBitmap;
      
      private var m_data:AnniversaryHandBookTaskData;
      
      private var m_dataControl:AnniversaryHandBookControl;
      
      public function AnniversaryTaskPanel()
      {
         super();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         refresh();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["AnniversaryPanel"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_HandBookTask_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.refresh();
      }
      
      private function initName() : void
      {
         m_dataControl = AnniversaryHandBookControl.getInstance();
         m_btnGo = m_mainView["fla_btnGoNow"] as SimpleButton;
         m_btnGo.addEventListener("click",onGoNow);
         m_btnGet = m_mainView["fla_btnGetReward"] as SimpleButton;
         m_btnGet.addEventListener("click",onGetReward);
         m_btnGoPuzzle = m_mainView["fla_btnGoPuzzle"] as SimpleButton;
         m_btnGoPuzzle.addEventListener("click",onGoPuzzle);
         m_txtDescribe = new F_label(m_mainView["fla_textDescribe"] as TextField);
         m_mcRewardHolder = m_mainView["fla_mcRewardHolder"] as MovieClip;
         m_bitmapReward = new ResetBitmap();
         m_mcRewardHolder.addChild(m_bitmapReward);
      }
      
      private function onGoPuzzle(param1:MouseEvent) : void
      {
         this.hide();
         AnniversaryModule.getInstance().openToPage(3);
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         this.hide();
         if(m_data)
         {
            Send.requestGetTaskRewardHandler(m_data.taskId);
         }
      }
      
      private function onGoNow(param1:MouseEvent) : void
      {
         this.hide();
         if(m_data)
         {
            switch(m_data.subTask.id - 201)
            {
               case 0:
                  HandBookModule.getInstance().openPanel();
                  break;
               case 1:
                  HandBookModule.getInstance().openToSoul(GameData.me.soulID);
                  break;
               case 2:
               case 10:
                  HandBookModule.getInstance().switchTab(1);
                  break;
               case 3:
                  HandBookModule.getInstance().openToSoul(10089);
                  break;
               case 4:
                  HandBookModule.getInstance().openToSoul(10088);
                  break;
               case 5:
               case 6:
               case 7:
               case 9:
                  HandBookModule.getInstance().switchTab(2);
                  break;
               case 8:
                  HandBookModule.getInstance().openToSoul(10019);
                  break;
               case 11:
                  HandBookModule.getInstance().openToSoul(10032);
            }
         }
      }
      
      public function setData(param1:AnniversaryHandBookTaskData) : void
      {
         m_data = param1;
      }
      
      public function refresh() : void
      {
         var _loc1_:String = null;
         if(m_data)
         {
            m_txtDescribe.text = m_data.subTask.describe;
            _loc1_ = m_dataControl.puzzlePieceName;
            _loc1_ += m_data.getRewardByIndex(0).itemId - 30032;
            m_bitmapReward.getBitmapDataByStr(_loc1_);
            switch(m_data.subTask.state)
            {
               case 0:
                  m_btnGo.visible = true;
                  m_btnGet.visible = false;
                  m_btnGoPuzzle.visible = false;
                  break;
               case 1:
                  m_btnGo.visible = false;
                  m_btnGet.visible = true;
                  m_btnGoPuzzle.visible = false;
                  break;
               default:
                  m_btnGo.visible = false;
                  m_btnGet.visible = false;
                  m_btnGoPuzzle.visible = true;
            }
         }
         else
         {
            PromptControl.getInstance().debugText("有什么地方出错了");
            this.hide();
         }
      }
   }
}

