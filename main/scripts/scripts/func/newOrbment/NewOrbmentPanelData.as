package func.newOrbment
{
   import func.orbment.OneOrbmentStone;
   import func.orbment.OrbmentConfig;
   import func.orbment.OrbmentModule;
   
   public class NewOrbmentPanelData
   {
      
      public static const SYNTH_PAGE_SIZE:int = 9;
      
      public static const UPGRADE_PAGE_SIZE:int = 10;
      
      public static const SKILL_PAGE_SIZE:int = 6;
      
      public var slotId:int;
      
      public var description:String = "";
      
      private var m_currentShowType:int = 2;
      
      private var m_synthCurrentPage:int;
      
      private var m_synthMaxPage:int;
      
      private var m_synthSelected:int;
      
      private var m_synthKind:int;
      
      private var m_upgradeCurrentPage:int;
      
      private var m_upgradeMaxPage:int;
      
      private var m_upgradeSelected:int;
      
      private var m_skillCurrentPage:int;
      
      private var m_skillMaxPage:int;
      
      private var m_skillSelected:int;
      
      private var m_canLearnSkill:Array;
      
      private var m_skillKind:int;
      
      private var m_selectedOrbmentSlot:int;
      
      private var m_tobeChangeSlotId:int;
      
      private var m_tobeChangeStoneId:int;
      
      private var m_resolveCurrentPage:int;
      
      private var m_resolveMaxPage:int;
      
      public function NewOrbmentPanelData()
      {
         super();
         initData();
      }
      
      private function initData() : void
      {
         var _loc1_:OneOrbmentStone = OrbmentConfig.getInstance().getStoneById(1001);
         description = _loc1_.describe;
         m_synthKind = -1;
         m_canLearnSkill = [];
      }
      
      public function set currentShowType(param1:int) : void
      {
         if(m_currentShowType != param1)
         {
            m_currentShowType = param1;
            m_synthSelected = 0;
            m_upgradeSelected = 0;
            m_skillSelected = 0;
         }
      }
      
      public function get currentShowType() : int
      {
         return m_currentShowType;
      }
      
      public function changeSynthPage(param1:int) : Boolean
      {
         if(param1 < 1)
         {
            param1 = 1;
         }
         else if(param1 > m_synthMaxPage)
         {
            param1 = m_synthMaxPage;
         }
         if(param1 == m_synthCurrentPage)
         {
            return false;
         }
         m_synthCurrentPage = param1;
         return true;
      }
      
      public function checkSynthMaxPage() : void
      {
         var _loc1_:int = OrbmentConfig.getInstance().getLv1SynthLengthByType(m_synthKind);
         m_synthMaxPage = (_loc1_ + 9 - 1) / 9;
         if(m_synthMaxPage == 0)
         {
            m_synthMaxPage = 1;
         }
         changeSynthPage(m_synthCurrentPage);
      }
      
      public function get synthCurrentPage() : int
      {
         return m_synthCurrentPage;
      }
      
      public function get synthMaxPage() : int
      {
         return m_synthMaxPage;
      }
      
      public function get synthSelected() : int
      {
         return m_synthSelected;
      }
      
      public function set synthSelected(param1:int) : void
      {
         m_synthSelected = param1;
      }
      
      public function get synthKind() : int
      {
         return m_synthKind;
      }
      
      public function set synthKind(param1:int) : void
      {
         if(m_synthKind == param1)
         {
            return;
         }
         m_synthKind = param1;
         m_synthCurrentPage = 1;
         checkSynthMaxPage();
         checkUpgradeMaxPage();
         checkResolveMaxPage();
      }
      
      public function changeUpgradePage(param1:int) : Boolean
      {
         if(param1 < 1)
         {
            param1 = 1;
         }
         else if(param1 > m_upgradeMaxPage)
         {
            param1 = m_upgradeMaxPage;
         }
         if(param1 == m_upgradeCurrentPage)
         {
            return false;
         }
         m_upgradeCurrentPage = param1;
         return true;
      }
      
      public function checkUpgradeMaxPage() : void
      {
         var _loc1_:int = OrbmentModule.getInstance().getStoneCountByType(m_synthKind);
         m_upgradeMaxPage = (_loc1_ + 10 - 1) / 10;
         if(m_upgradeMaxPage == 0)
         {
            m_upgradeMaxPage = 1;
         }
         changeUpgradePage(m_upgradeCurrentPage);
      }
      
      public function get upgradeCurrentPage() : int
      {
         return m_upgradeCurrentPage;
      }
      
      public function get upgradeMaxPage() : int
      {
         return m_upgradeMaxPage;
      }
      
      public function get upgradeSelected() : int
      {
         return m_upgradeSelected;
      }
      
      public function set upgradeSelected(param1:int) : void
      {
         m_upgradeSelected = param1;
      }
      
      public function changeSkillPage(param1:int) : Boolean
      {
         if(param1 < 1)
         {
            param1 = 1;
         }
         else if(param1 > m_skillMaxPage)
         {
            param1 = m_skillMaxPage;
         }
         if(param1 == m_skillCurrentPage)
         {
            return false;
         }
         m_skillCurrentPage = param1;
         return true;
      }
      
      public function checkSkillMaxPage() : void
      {
         var _loc1_:int = int(m_canLearnSkill.length);
         m_skillMaxPage = (_loc1_ + 6 - 1) / 6;
         if(m_skillMaxPage == 0)
         {
            m_skillMaxPage = 1;
         }
         changeSkillPage(m_skillCurrentPage);
      }
      
      public function get skillCurrentPage() : int
      {
         return m_skillCurrentPage;
      }
      
      public function get skillMaxPage() : int
      {
         return m_skillMaxPage;
      }
      
      public function get skillSelected() : int
      {
         return m_skillSelected;
      }
      
      public function set skillSelected(param1:int) : void
      {
         m_skillSelected = param1;
      }
      
      public function get can_learn_skill() : Array
      {
         return m_canLearnSkill;
      }
      
      public function set can_learn_skill(param1:Array) : void
      {
         m_canLearnSkill = param1;
         m_skillCurrentPage = 1;
         checkSkillMaxPage();
      }
      
      public function get skillKind() : int
      {
         return m_skillKind;
      }
      
      public function set skillKind(param1:int) : void
      {
         if(m_skillKind == param1)
         {
            return;
         }
         m_skillKind = param1;
         m_skillCurrentPage = 1;
         checkSkillMaxPage();
      }
      
      public function set selectedOrbmentSlot(param1:int) : void
      {
         this.m_selectedOrbmentSlot = param1;
      }
      
      public function get selectedOrbmentSlot() : int
      {
         return this.m_selectedOrbmentSlot;
      }
      
      public function get tobeChangeSlotId() : int
      {
         return m_tobeChangeSlotId;
      }
      
      public function set tobeChangeSlotId(param1:int) : void
      {
         m_tobeChangeSlotId = param1;
      }
      
      public function get tobeChangeStoneId() : int
      {
         return m_tobeChangeStoneId;
      }
      
      public function set tobeChangeStoneId(param1:int) : void
      {
         m_tobeChangeStoneId = param1;
      }
      
      public function changeResolvePage(param1:int) : Boolean
      {
         if(param1 < 1)
         {
            param1 = 1;
         }
         else if(param1 > m_resolveMaxPage)
         {
            param1 = m_resolveMaxPage;
         }
         if(param1 == m_resolveCurrentPage)
         {
            return false;
         }
         m_resolveCurrentPage = param1;
         return true;
      }
      
      public function checkResolveMaxPage() : void
      {
         var _loc1_:int = OrbmentModule.getInstance().getResolveStoneCountByType(m_synthKind);
         m_resolveMaxPage = (_loc1_ + 10 - 1) / 10;
         if(m_resolveMaxPage == 0)
         {
            m_resolveMaxPage = 1;
         }
         changeResolvePage(m_resolveCurrentPage);
      }
      
      public function get resolveCurrentPage() : int
      {
         return m_resolveCurrentPage;
      }
      
      public function get resolveMaxPage() : int
      {
         return m_resolveMaxPage;
      }
   }
}

