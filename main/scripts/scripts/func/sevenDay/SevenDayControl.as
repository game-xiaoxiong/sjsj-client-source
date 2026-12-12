package func.sevenDay
{
   import cfg.Global;
   import func.specialReward.SpecialRewardControl;
   import ui.topButton.TopButtonControl;
   
   public class SevenDayControl
   {
      
      private static var m_instance:SevenDayControl;
      
      private var m_panel:SevenDayPanel;
      
      public var m_signDay:int;
      
      public var m_isUnLock:int;
      
      public var m_lisy:Array;
      
      private var g_rewardArr:Array;
      
      public function SevenDayControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
      }
      
      public static function getInstance() : SevenDayControl
      {
         if(!m_instance)
         {
            m_instance = new SevenDayControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new SevenDayPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         SevenDaySend.requestAllData();
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function updateRedPoint() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_lisy.length)
         {
            if(m_signDay >= _loc2_ + 1)
            {
               _loc3_ = int(m_lisy[_loc2_][0]);
               _loc4_ = int(m_lisy[_loc2_][1]);
               if(_loc3_ == 0)
               {
                  _loc1_ += 1;
               }
               if(_loc4_ == 0 && m_isUnLock)
               {
                  _loc1_ += 1;
               }
            }
            _loc2_++;
         }
         SpecialRewardControl.getInstance().updateCount(123,_loc1_);
         TopButtonControl.getInstance().addDynamicBtn(1067);
         if(m_signDay >= 7)
         {
            if(m_isUnLock && _loc1_ == 0)
            {
               TopButtonControl.getInstance().removeDynamicButton(1067);
            }
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propSevenSign");
         g_rewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_rewardArr.push(_loc2_);
            }
         }
      }
      
      public function getRewardDataById(param1:int) : Object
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

