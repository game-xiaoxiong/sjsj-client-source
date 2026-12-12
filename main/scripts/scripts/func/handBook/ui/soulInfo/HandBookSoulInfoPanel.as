package func.handBook.ui.soulInfo
{
   import cfg.Global;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import func.handBook.HandBookModule;
   import func.handBook.ui.soulCollect.HandBookCollectControl;
   import func.handBook.ui.soulCollect.HandBookCollectData;
   import ui.prompt.PromptControl;
   import uiComponent.window.F_window;
   
   public class HandBookSoulInfoPanel extends F_window
   {
      
      private var m_mcTaskList:HandBookSoulInfoTasklist;
      
      private var m_mcSoulAvatar:HandBookSoulInfoAvatar;
      
      private var m_mcSoulAttr:HandBookSoulInfoAttr;
      
      private var m_mcSoulSecret:HandBookSoulSecret;
      
      private var m_shouldRefresh:Boolean;
      
      public function HandBookSoulInfoPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["HandBookSoulInfoPanel"];
      }
      
      override public function show() : void
      {
         this.addEventListener("exitFrame",onFrame);
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.secretVisible = false;
         this.requestSoulInfo();
      }
      
      override public function hide() : void
      {
         this.removeEventListener("exitFrame",onFrame);
         super.hide();
      }
      
      private function onFrame(param1:Event) : void
      {
         if(m_shouldRefresh)
         {
            refreshPanel();
         }
      }
      
      override protected function pushAllMovingObjects() : void
      {
         this.pushMovingObject(m_mainView["fla_mcSoulAvatar"]["fla_mcShining"] as MovieClip);
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_HandBookSoulInfo_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.requestSoulInfo();
      }
      
      private function initName() : void
      {
         m_mcTaskList = new HandBookSoulInfoTasklist(m_mainView["fla_mcTaskList"] as MovieClip);
         m_mcSoulAvatar = new HandBookSoulInfoAvatar(m_mainView["fla_mcSoulAvatar"] as MovieClip);
         m_mcSoulAttr = new HandBookSoulInfoAttr(m_mainView["fla_mcSoulAttr"] as MovieClip);
         m_mcSoulSecret = new HandBookSoulSecret(m_mainView["fla_mcSoulSecret"] as MovieClip);
         m_mcSoulSecret.visible = false;
      }
      
      public function refresh() : void
      {
         m_shouldRefresh = true;
      }
      
      private function refreshPanel() : void
      {
         var _loc1_:HandBookCollectData = HandBookCollectControl.getInstance().show_soul;
         if(_loc1_)
         {
            resetData();
         }
         else
         {
            HandBookModule.getInstance().closeSoulInfoPanel();
            PromptControl.getInstance().autoDestroyText("有什么地方出错了，联系客服吧");
         }
      }
      
      private function requestSoulInfo() : void
      {
         var _loc1_:HandBookCollectData = HandBookCollectControl.getInstance().show_soul;
         if(_loc1_)
         {
            resetData();
         }
         else
         {
            HandBookModule.getInstance().closeSoulInfoPanel();
            PromptControl.getInstance().autoDestroyText("有什么地方出错了，联系客服吧");
         }
      }
      
      private function resetData() : void
      {
         m_shouldRefresh = false;
         var _loc1_:HandBookCollectData = HandBookCollectControl.getInstance().show_soul;
         m_mcTaskList.refresh(_loc1_);
         m_mcSoulAvatar.refresh(_loc1_);
         m_mcSoulAttr.refresh(_loc1_);
         m_mcSoulSecret.data = _loc1_;
         if(GameData.g_goodsList.getItem(_loc1_.specId) == null)
         {
            if(_loc1_.specId != null)
            {
               PromptControl.getInstance().autoDestroyText("小武将，你之前选中的武魂可能被丢弃了");
            }
            HandBookModule.getInstance().ChooseSoulFromAllGoods(_loc1_.itemId);
         }
      }
      
      public function set secretVisible(param1:Boolean) : void
      {
         m_mcSoulSecret.visible = param1;
         m_mcTaskList.visible = !param1;
      }
   }
}

