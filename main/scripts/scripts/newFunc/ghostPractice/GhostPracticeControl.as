package newFunc.ghostPractice
{
   import cfg.Global;
   
   public class GhostPracticeControl
   {
      
      private static var m_instance:GhostPracticeControl;
      
      public static var BAR_MAX_VALUE:int = 10000;
      
      public var ghostPracticeXml:Object;
      
      public var ghostSoulId:int;
      
      public var ghostSpecId:String;
      
      public var soulSpecId:String;
      
      public var status:int;
      
      public var practiceProgressList:Array = [];
      
      public var practiceItemList:Array = [];
      
      public var m_hasGetData:Boolean = false;
      
      private var m_panel:GhostPracticePanel;
      
      private var m_soulInputPanel:GhostPracticeInputSoul;
      
      public function GhostPracticeControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : GhostPracticeControl
      {
         if(!m_instance)
         {
            m_instance = new GhostPracticeControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new GhostPracticePanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         GhostPracticeSend.requestData();
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function openSoulInputPanel(param1:int, param2:int) : void
      {
         if(!m_soulInputPanel)
         {
            m_soulInputPanel = new GhostPracticeInputSoul();
         }
         m_soulInputPanel.show();
         m_soulInputPanel.updatePanel(param1,param2);
      }
      
      public function closeSoulInputPanel() : void
      {
         if(m_soulInputPanel && m_soulInputPanel.isPopUp)
         {
            m_soulInputPanel.hide();
         }
      }
      
      public function updateGhostPractice() : void
      {
         if(!this.ghostPracticeXml)
         {
            this.getPracticeXml();
         }
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.update();
         }
      }
      
      public function updateGhostPracticeStatus() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateStatus();
         }
      }
      
      public function openUseItem(param1:int, param2:Boolean = false) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.openUseItem(param1,param2);
         }
      }
      
      public function getPracticeXml() : void
      {
         var _loc2_:Object = null;
         var _loc1_:Object = null;
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propGhostPractice");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               if(ghostSoulId == int(_loc2_["GhostId"]))
               {
                  ghostPracticeXml = _loc2_;
                  break;
               }
            }
         }
      }
      
      public function getPracticeLvl() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.practiceProgressList.length)
         {
            if(this.practiceProgressList[_loc1_] >= BAR_MAX_VALUE)
            {
               _loc2_++;
            }
            _loc1_++;
         }
         return _loc2_;
      }
   }
}

