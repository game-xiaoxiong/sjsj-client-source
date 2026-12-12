package control.data
{
   public class DataSoulPalace
   {
      
      private static var m_instance:DataSoulPalace;
      
      public static const PANEL_NULL:int = 0;
      
      public static const PANEL_CATCH_SOUL:int = 1;
      
      public static const PANEL_LEVEL_UP:int = 2;
      
      public static const PANEL_SKILL:int = 3;
      
      public static const PANEL_SOUL_FORCE:int = 4;
      
      public static const PANEL_ORBMENT:int = 5;
      
      public static const PANEL_WEAPON_GHOST:int = 6;
      
      public static const PANEL_MENTAL_METHOD:int = 7;
      
      public static const PANEL_QIHUN:int = 8;
      
      private var m_soulId:int;
      
      private var m_currentOpenPanel:int;
      
      private var m_isChangedSoulId:Boolean;
      
      private var m_isPassive:Boolean;
      
      private var m_currentSlotId:int;
      
      public var m_qiHunStone1:int;
      
      public var m_qiHunStone2:int;
      
      public var m_qiHunSand:int;
      
      private var m_fromTask:int = -1;
      
      public function DataSoulPalace()
      {
         super();
      }
      
      public static function getInstance() : DataSoulPalace
      {
         if(!m_instance)
         {
            m_instance = new DataSoulPalace();
         }
         return m_instance;
      }
      
      public function set fromTask(param1:int) : void
      {
         this.m_fromTask = param1;
      }
      
      public function get fromTask() : int
      {
         return this.m_fromTask;
      }
      
      public function set SoulId(param1:int) : void
      {
         this.m_soulId = param1;
      }
      
      public function get SoulId() : int
      {
         return this.m_soulId;
      }
      
      public function set isChangedSoulId(param1:Boolean) : void
      {
         this.m_isChangedSoulId = param1;
      }
      
      public function get isChangedSoulId() : Boolean
      {
         return this.m_isChangedSoulId;
      }
      
      public function get isPassive() : Boolean
      {
         return this.m_isPassive;
      }
      
      public function openCatchSoul(param1:int = 0) : void
      {
         if(param1 != 0)
         {
            this.m_soulId = param1;
            this.m_isChangedSoulId = true;
         }
         this.m_currentOpenPanel = PANEL_CATCH_SOUL;
      }
      
      public function openSkill(param1:Boolean = false, param2:int = -1) : void
      {
         this.m_fromTask = param2;
         this.m_isPassive = param1;
         this.m_currentOpenPanel = PANEL_SKILL;
      }
      
      public function openLevelUp(param1:int = 0) : void
      {
         this.m_currentSlotId = param1;
         this.m_currentOpenPanel = PANEL_LEVEL_UP;
      }
      
      public function get currentOpenPanel() : int
      {
         return this.m_currentOpenPanel;
      }
      
      public function get currentSlotId() : int
      {
         return this.m_currentSlotId;
      }
      
      public function set currentSlotId(param1:int) : void
      {
         this.m_currentSlotId = param1;
      }
      
      public function resetOpenPanel() : void
      {
         this.m_currentOpenPanel = PANEL_NULL;
      }
   }
}

