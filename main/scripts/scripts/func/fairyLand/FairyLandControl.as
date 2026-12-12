package func.fairyLand
{
   import cfg.Global;
   import func.fireWork.FireWorkControl;
   
   public class FairyLandControl
   {
      
      private static var m_instance:FairyLandControl;
      
      private var m_panel:FairyLandPanel;
      
      public var m_bigReward:int;
      
      private var m_findPanel:SuiXuFindPanel;
      
      private var m_passPanel:SuiXuFindPass;
      
      public var m_adventureList:Array = [];
      
      private var _redPointsNum:Array = [0,0,0,0];
      
      private var g_rewardArr:Array;
      
      public function FairyLandControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
      }
      
      public static function getInstance() : FairyLandControl
      {
         if(!m_instance)
         {
            m_instance = new FairyLandControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new FairyLandPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         FairyLandSend.requestAllData();
      }
      
      public function updatePanel() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         if(m_panel)
         {
            m_panel.update();
         }
         var _loc1_:Array = this.m_adventureList;
         var _loc3_:int = 0;
         if(_loc1_.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc1_.length)
            {
               _loc2_ = this.getAdventureDataById(_loc4_ + 1);
               if(_loc1_[_loc4_][3] == 0 && _loc1_[_loc4_][2] >= int(_loc2_["Cnt"]))
               {
                  _loc3_ += 1;
               }
               _loc4_++;
            }
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function openSuiXuFindPanel() : void
      {
         if(!m_findPanel)
         {
            m_findPanel = new SuiXuFindPanel();
         }
         if(!m_findPanel.isPopUp)
         {
            m_findPanel.show();
         }
         FairyLandSend.requestAllData();
      }
      
      public function updateSuiXuFindPanel() : void
      {
         var _loc4_:int = 0;
         if(m_findPanel)
         {
            m_findPanel.update();
         }
         var _loc1_:Array = this.m_adventureList;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(_loc1_.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc1_.length)
            {
               if(_loc1_[_loc4_][1])
               {
                  _loc2_ += 1;
               }
               _loc4_++;
            }
         }
         if(_loc2_ >= 10 && m_bigReward == 0)
         {
            _loc3_ = 1;
         }
         FireWorkControl.getInstance().updateRedPointInEnter(3,_loc3_);
      }
      
      public function closeXunXuFindPanel() : void
      {
         if(m_findPanel && m_findPanel.isPopUp)
         {
            m_findPanel.hide();
         }
      }
      
      public function openPass(param1:int, param2:Boolean) : void
      {
         if(!m_passPanel)
         {
            m_passPanel = new SuiXuFindPass();
         }
         m_passPanel.setDate(param1,param2);
         if(!m_passPanel.isPopUp)
         {
            m_passPanel.show();
         }
      }
      
      public function closePass() : void
      {
         if(m_passPanel && m_passPanel.isPopUp)
         {
            m_passPanel.hide();
         }
      }
      
      public function updateRedPoints(param1:int, param2:int) : void
      {
         var _loc4_:int = 0;
         _redPointsNum[param1] = param2;
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            if(_redPointsNum[_loc4_] == 1)
            {
               _loc3_ += 1;
            }
            _loc4_++;
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propFiveYearAdventure");
         g_rewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_rewardArr.push(_loc2_);
            }
         }
      }
      
      public function getAdventureDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_rewardArr)
         {
            initConfig();
         }
         for each(var _loc2_:Object in g_rewardArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
   }
}

