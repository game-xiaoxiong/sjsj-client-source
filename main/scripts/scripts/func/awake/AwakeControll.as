package func.awake
{
   import cfg.Global;
   import event.LocalEvent;
   import flash.display.SimpleButton;
   import func.driveYearBeast.DriveYearBeastSend;
   import func.springSoulBack.QuestionBtnControl;
   import net.protocol.adventure.Send;
   import net.protocol.fool.FoolSend;
   
   public class AwakeControll
   {
      
      private static var m_instance:AwakeControll;
      
      private var m_awakePanel:AwakePanel;
      
      private var m_awakeWeaponPanel:AwakeWeapon;
      
      private var m_btnMessage:SimpleButton;
      
      public function AwakeControll()
      {
         super();
         Global.g_LocalEvents.addEventListener("ADVENTURE_UPDATE_LISET",updateAdventureList);
      }
      
      public static function get instance() : AwakeControll
      {
         if(m_instance == null)
         {
            m_instance = new AwakeControll();
         }
         return m_instance;
      }
      
      public function onOpenAwakePanel() : void
      {
         AwakeData.instance.onLoginRequestData();
         FoolSend.requestThreeData();
         if(m_awakePanel == null)
         {
            m_awakePanel = new AwakePanel();
         }
         if(!m_awakePanel.isPopUp)
         {
            m_awakePanel.show();
            DriveYearBeastSend.requestAllData();
         }
         ongetAdventureList();
      }
      
      public function onOpenAwakePanelByTag(param1:int) : void
      {
         if(m_awakePanel == null)
         {
            return;
         }
         if(m_awakePanel.isPopUp)
         {
            m_awakePanel.changeTag(param1);
         }
      }
      
      public function onUpdate() : void
      {
         if(m_awakePanel == null)
         {
            return;
         }
         m_awakePanel.onUpdate();
      }
      
      public function onClosePanle() : void
      {
         if(m_awakePanel == null)
         {
            return;
         }
         m_awakePanel.hide();
      }
      
      public function onOpenAwakeWeaponPanel() : void
      {
         if(m_awakeWeaponPanel == null)
         {
            m_awakeWeaponPanel = new AwakeWeapon();
         }
         if(!m_awakeWeaponPanel.isPopUp)
         {
            m_awakeWeaponPanel.show();
         }
      }
      
      public function onUpdateAwakeWeapon() : void
      {
         if(m_awakeWeaponPanel == null)
         {
            return;
         }
         m_awakeWeaponPanel.onUpdate();
      }
      
      public function onCloseAwakeWeapon() : void
      {
         if(m_awakeWeaponPanel == null)
         {
            return;
         }
         m_awakeWeaponPanel.hide();
      }
      
      private function ongetAdventureList() : void
      {
         Send.getAdventureList();
      }
      
      private function updateAdventureList(param1:LocalEvent) : void
      {
         onUpdate();
      }
      
      public function testNewSec() : void
      {
      }
      
      public function showButton(param1:Boolean) : void
      {
         if(!param1)
         {
            if(m_btnMessage)
            {
               QuestionBtnControl.getInstance().removeBtn(m_btnMessage);
            }
            return;
         }
         if(!m_btnMessage)
         {
            m_btnMessage = Global.g_ResourcesManager.getResForDisObj("NewInterface_MessageSunRuAwake_Btn") as SimpleButton;
            if(m_btnMessage == null)
            {
               return;
            }
            QuestionBtnControl.getInstance().pushBtn(m_btnMessage,onOpenAwakePanel,true);
         }
         else if(!QuestionBtnControl.getInstance().checkQuestionHasBtn(m_btnMessage))
         {
            QuestionBtnControl.getInstance().pushBtn(m_btnMessage,onOpenAwakePanel,true);
         }
      }
   }
}

