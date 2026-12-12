package func.secretTreasure
{
   import func.yuandan2015.Yuandan2015Data;
   import func.yuandan2015.Yuandan2015Send;
   
   public class SecretTreasureControl
   {
      
      private static var m_instance:SecretTreasureControl;
      
      private var m_funcData:Yuandan2015Data;
      
      public var isOpen:Boolean = false;
      
      private var m_panel:SecretTreasurePanel;
      
      public var m_showTip:Boolean = false;
      
      private var m_secretTearsureCommit:SecretTreasureItemCommit;
      
      public function SecretTreasureControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         m_funcData = new Yuandan2015Data();
      }
      
      public static function getInstance() : SecretTreasureControl
      {
         if(!m_instance)
         {
            m_instance = new SecretTreasureControl();
         }
         return m_instance;
      }
      
      public function get funcData() : Yuandan2015Data
      {
         return m_funcData;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new SecretTreasurePanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            m_showTip = false;
            Yuandan2015Send.request_eggs_data();
         }
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function receiveCrackRet(param1:Array) : void
      {
         if(m_panel)
         {
            m_panel.receiveCrackRet(param1);
         }
      }
      
      public function openSecretTearsureCommitPanel(param1:int, param2:Yuandan2015Data) : void
      {
         if(!m_secretTearsureCommit)
         {
            m_secretTearsureCommit = new SecretTreasureItemCommit();
         }
         if(!m_secretTearsureCommit.isPopUp)
         {
            m_secretTearsureCommit.show();
         }
         m_secretTearsureCommit.setDate(param1,param2);
         m_secretTearsureCommit.refresh();
      }
      
      public function updateSecretTearsureCommitPanel() : void
      {
         if(m_secretTearsureCommit)
         {
            m_secretTearsureCommit.refresh();
         }
      }
   }
}

