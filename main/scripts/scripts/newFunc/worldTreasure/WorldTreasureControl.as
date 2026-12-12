package newFunc.worldTreasure
{
   import cfg.Global;
   import data.Adventure.AdventureModel;
   import newFunc.deityWeapon.DeityWeaponSend;
   import ui.prompt.PromptControl;
   
   public class WorldTreasureControl
   {
      
      private static var m_instance:WorldTreasureControl;
      
      public static const WEAPON_PASS_COUNT:int = 10;
      
      public static const WEAPON_PASS_REWARD:int = 22240;
      
      public static const WEAPON_PASS_ID:int = 171001;
      
      public static const LingWu_PASS_ID:int = 181082;
      
      public var searchCount:int;
      
      public var adventureId:int = 0;
      
      public var showStory:int = -1;
      
      public var playStory:Boolean = false;
      
      public var weaponPassCount:int = 0;
      
      public var weaponPassReward:int = 0;
      
      private var m_buffPanel:BuffSelectPanel;
      
      private var m_skillPanel:SkillSelectPanel;
      
      private var m_panel:WorldTreasurePanel;
      
      private var g_descArr:Array;
      
      public function WorldTreasureControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
      }
      
      public static function getInstance() : WorldTreasureControl
      {
         if(!m_instance)
         {
            m_instance = new WorldTreasureControl();
         }
         return m_instance;
      }
      
      public function openBuffSelectPanel(param1:Array) : void
      {
         if(!this.m_buffPanel)
         {
            this.m_buffPanel = new BuffSelectPanel();
         }
         if(!m_buffPanel.isPopUp)
         {
            m_buffPanel.show();
         }
         m_buffPanel.update(param1);
      }
      
      public function closeBuffSelectPanel() : void
      {
         if(m_buffPanel && m_buffPanel.isPopUp)
         {
            m_buffPanel.hide();
         }
      }
      
      public function selectBuff(param1:int, param2:int) : void
      {
         if(this.m_buffPanel && this.m_buffPanel.isPopUp)
         {
            this.m_buffPanel.selectBuff(param1);
            m_buffPanel.selectIndex = param2;
         }
      }
      
      public function checkSelectBuffStatus() : Boolean
      {
         return this.m_buffPanel && this.m_buffPanel.isPopUp;
      }
      
      public function selectBuffByKeyCode(param1:int) : void
      {
         this.m_buffPanel.selectBuffByKeyCode(param1);
      }
      
      public function openSkillSelectPanel(param1:Array, param2:int, param3:String) : void
      {
         if(!this.m_skillPanel)
         {
            this.m_skillPanel = new SkillSelectPanel();
         }
         if(!m_skillPanel.isPopUp)
         {
            m_skillPanel.show();
         }
         m_skillPanel.update(param1,param2,param3);
      }
      
      public function closeSkillSelectPanel() : void
      {
         if(m_skillPanel && m_skillPanel.isPopUp)
         {
            m_skillPanel.hide();
         }
      }
      
      public function selectSkill(param1:int, param2:int) : void
      {
         if(this.m_skillPanel && this.m_skillPanel.isPopUp)
         {
            this.m_skillPanel.selectSkill(param1);
            m_skillPanel.selectIndex = param2;
         }
      }
      
      public function checkSelectSkillStatus() : Boolean
      {
         return this.m_skillPanel && this.m_skillPanel.isPopUp;
      }
      
      public function selectSkillByKeyCode(param1:int) : void
      {
         this.m_skillPanel.selectSkillByKeyCode(param1);
      }
      
      public function openPanel() : void
      {
         if(!AdventureModel.getInstance().checkAdventureOpenStatus(160841))
         {
            PromptControl.getInstance().autoDestroyText("通关远航剧情副本“大漠孤烟”-“神兵之谜”后才能进入");
            return;
         }
         if(!m_panel)
         {
            m_panel = new WorldTreasurePanel();
            m_panel.x = -205;
            m_panel.y = -90;
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         DeityWeaponSend.sendWorldTreasureInfo();
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function updatePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            this.m_panel.update();
         }
      }
      
      public function getAdventurePoint() : int
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propRandomAdventure");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               if(this.adventureId == int(_loc2_["AdventureId"]))
               {
                  return int(_loc2_["Piont"]);
               }
            }
         }
         return 0;
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propRandomAdventure");
         g_descArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_descArr.push(_loc2_);
            }
         }
      }
      
      public function getPassDesc() : String
      {
         var _loc2_:String = "";
         if(!g_descArr)
         {
            initConfig();
         }
         for each(var _loc1_:Object in g_descArr)
         {
            if(_loc1_ && !(_loc1_ is String))
            {
               _loc2_ = _loc2_ + "\n   " + _loc1_["Desc"];
            }
         }
         return _loc2_;
      }
   }
}

