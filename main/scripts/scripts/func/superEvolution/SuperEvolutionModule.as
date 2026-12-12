package func.superEvolution
{
   import cfg.Global;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import ui.prompt.PromptControl;
   
   public class SuperEvolutionModule
   {
      
      private static var g_instance:SuperEvolutionModule;
      
      private var m_cfgArr:Array;
      
      private var m_panelGroupArr:Array;
      
      private var m_curSlotID:int;
      
      private var m_resArr:Array = [];
      
      private var m_passArr:Array = [];
      
      public var EvolutionSoulList:Array = [10014,10182,10405];
      
      public function SuperEvolutionModule()
      {
         super();
         initCFG();
         Global.g_LocalEvents.addEventListener("SOUL_LIST_CHANGED",onSoulChange);
         Global.g_LocalEvents.addEventListener("Soul_Skill_Change",onSoulChange);
      }
      
      public static function getInstance() : SuperEvolutionModule
      {
         if(!g_instance)
         {
            g_instance = new SuperEvolutionModule();
         }
         return g_instance;
      }
      
      private function onSoulChange(param1:LocalEvent) : void
      {
         this.update();
      }
      
      public function update() : void
      {
         if(m_panelGroupArr)
         {
            for each(var _loc1_:OneEvolutionPanelGroup in m_panelGroupArr)
            {
               _loc1_.update();
            }
         }
      }
      
      public function closeAll() : void
      {
         if(m_panelGroupArr)
         {
            for each(var _loc1_:OneEvolutionPanelGroup in m_panelGroupArr)
            {
               _loc1_.closeAll();
            }
         }
      }
      
      private function initCFG() : void
      {
         m_cfgArr = [];
         m_panelGroupArr = [];
         for each(var _loc1_:int in EvolutionSoulList)
         {
            m_cfgArr[_loc1_] = new SuperEvolutionCFG(_loc1_);
         }
      }
      
      public function getCFGByID(param1:int) : SuperEvolutionCFG
      {
         return m_cfgArr[param1];
      }
      
      public function checkIsEvolutionSoul(param1:int) : Boolean
      {
         return EvolutionSoulList.indexOf(param1) >= 0;
      }
      
      private function getPanelGroupById(param1:int) : OneEvolutionPanelGroup
      {
         if(!m_cfgArr[param1])
         {
            return null;
         }
         if(!m_panelGroupArr[param1])
         {
            m_panelGroupArr[param1] = new OneEvolutionPanelGroup(param1);
         }
         return m_panelGroupArr[param1];
      }
      
      public function openHintPanel(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:OneEvolutionPanelGroup = this.getPanelGroupById(param1);
         if(_loc4_)
         {
            _loc4_.openHintPanel(param2,param3);
         }
      }
      
      public function openSkillPanel(param1:int, param2:int) : void
      {
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(this.m_curSlotID);
         if(_loc3_.ball.superEvolutionType == 0)
         {
            PromptControl.getInstance().autoDestroyText("武魂进行超进化之后才能进化技能！");
            return;
         }
         var _loc4_:OneEvolutionPanelGroup = this.getPanelGroupById(param1);
         if(_loc4_)
         {
            _loc4_.openSkillPanel(param2);
         }
      }
      
      public function openSelectPanel(param1:int = 10014) : void
      {
         var _loc2_:OneEvolutionPanelGroup = this.getPanelGroupById(param1);
         if(_loc2_)
         {
            _loc2_.openSelectPanel();
         }
      }
      
      public function openPassPanel(param1:int) : void
      {
         var _loc2_:OneEvolutionPanelGroup = this.getPanelGroupById(param1);
         if(_loc2_)
         {
            _loc2_.openPassPanel();
         }
      }
      
      public function receivePlayerInfo(param1:Array, param2:Array) : void
      {
         m_resArr = param1;
         m_passArr = param2;
      }
      
      public function getResById(param1:int) : int
      {
         return m_resArr[param1];
      }
      
      public function getPassById(param1:int) : int
      {
         return m_passArr[param1];
      }
      
      public function get currentSlotId() : int
      {
         return this.m_curSlotID;
      }
      
      public function set currentSlotId(param1:int) : void
      {
         this.m_curSlotID = param1;
      }
      
      public function checkAndOpenPanel(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(param1);
         if(_loc3_ && checkIsEvolutionSoul(_loc3_.itemId))
         {
            this.currentSlotId = param1;
            _loc2_ = int(_loc3_.ball.superEvolutionType);
            if(_loc2_ == 0)
            {
               this.openSelectPanel(_loc3_.ball.itemId);
            }
            else
            {
               this.openSkillPanel(_loc3_.ball.itemId,_loc2_);
            }
         }
      }
   }
}

