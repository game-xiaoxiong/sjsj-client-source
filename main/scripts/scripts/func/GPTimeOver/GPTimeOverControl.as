package func.GPTimeOver
{
   import cfg.Global;
   import control.gp.GPControl;
   import data.GameData;
   import flash.events.MouseEvent;
   import utils.DateManage;
   
   public class GPTimeOverControl
   {
      
      private static var g_instance:GPTimeOverControl;
      
      private var m_isListening:Boolean;
      
      private var m_isListening2:Boolean;
      
      public var expireDay:int;
      
      private var m_panel:GPTimeOverPanel;
      
      private var m_researchPanel:GPResearchPanel;
      
      public function GPTimeOverControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : GPTimeOverControl
      {
         if(g_instance == null)
         {
            g_instance = new GPTimeOverControl();
         }
         return g_instance;
      }
      
      public function tryOpen() : void
      {
         var _loc2_:int = GameData.me.lastLogoutTime / 86400;
         if(_loc2_ <= 0)
         {
            if(!m_isListening2)
            {
               m_isListening2 = true;
               Global.g_LocalEvents.addEventListener("LAST_LOGIN_REFRESH",onrefreshTime);
            }
            return;
         }
         var _loc1_:int = GPControl.getInstance().myGPData.vipDays;
         var _loc3_:int = DateManage.getInstance().getCheckedTime().time / 86400000;
         if(_loc3_ - _loc2_ < 1)
         {
            return;
         }
         switch(_loc1_ - 1)
         {
            case 0:
            case 1:
            case 2:
            case 6:
               openPanel();
               break;
            case 3:
            case 4:
            case 5:
               if(_loc3_ - _loc2_ > 7 - _loc1_)
               {
                  openPanel();
               }
         }
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new GPTimeOverPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            m_panel.move(250,120);
         }
      }
      
      public function tryOpenResearch() : void
      {
         if(expireDay < 7)
         {
            return;
         }
         var _loc1_:int = GameData.me.lastLogoutTime / 86400;
         if(_loc1_ <= 0)
         {
            if(!m_isListening)
            {
               m_isListening = true;
               Global.g_LocalEvents.addEventListener("LAST_LOGIN_REFRESH",onrefreshTime);
            }
            return;
         }
         var _loc2_:int = DateManage.getInstance().getCheckedTime().time / 86400000;
         if(_loc2_ - _loc1_ < 1)
         {
            return;
         }
         GPControl.getInstance().openGPTimeOverPanel(true);
      }
      
      private function onrefreshTime(param1:MouseEvent) : void
      {
         if(m_isListening)
         {
            m_isListening = false;
            Global.g_LocalEvents.removeEventListener("LAST_LOGIN_REFRESH",onrefreshTime);
            tryOpenResearch();
         }
         if(m_isListening2)
         {
            m_isListening2 = false;
            Global.g_LocalEvents.removeEventListener("LAST_LOGIN_REFRESH",onrefreshTime);
            tryOpen();
         }
      }
      
      public function openResearchPanel() : void
      {
         if(!m_researchPanel)
         {
            m_researchPanel = new GPResearchPanel();
         }
         if(!m_researchPanel.isPopUp)
         {
            m_researchPanel.show();
            m_researchPanel.move(360,40);
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel.isPopUp)
         {
            m_panel.show();
         }
      }
   }
}

