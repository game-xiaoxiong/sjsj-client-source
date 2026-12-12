package func.mizang
{
   import cfg.Global;
   import func.specialReward.SpecialRewardControl;
   
   public class MiZangControl
   {
      
      private static var m_instance:MiZangControl;
      
      private var m_panel:MiZangPanel;
      
      public var m_signCount:int;
      
      public var m_startTime:int;
      
      public var m_endTime:int;
      
      public var m_isBuy1:int;
      
      public var m_isBuy2:int;
      
      public var m_rewardList:Array = [];
      
      private var g_rewardArr:Array;
      
      public function MiZangControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
      }
      
      public static function getInstance() : MiZangControl
      {
         if(!m_instance)
         {
            m_instance = new MiZangControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new MiZangPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         MiZangSend.requestAllData();
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function updateRedPoint() : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Array = this.m_rewardList;
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            if(_loc2_[_loc6_][0] == 1 && _loc2_[_loc6_][2] == 1)
            {
               _loc4_ += 1;
            }
            if(this.m_isBuy1)
            {
               if(_loc2_[_loc6_][0] == 2 && _loc2_[_loc6_][2] == 1)
               {
                  _loc1_ += 1;
               }
            }
            if(this.m_isBuy2)
            {
               if(_loc2_[_loc6_][0] == 3 && _loc2_[_loc6_][2] == 1)
               {
                  _loc3_ += 1;
               }
            }
            _loc6_++;
         }
         _loc4_ = m_signCount - _loc4_;
         if(this.m_isBuy1)
         {
            _loc1_ = m_signCount - _loc1_;
         }
         if(this.m_isBuy2)
         {
            _loc3_ = m_signCount - _loc3_;
         }
         _loc5_ = _loc4_ + _loc1_ + _loc3_;
         SpecialRewardControl.getInstance().updateCount(127,_loc5_);
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propEnhanceTreasure");
         g_rewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_rewardArr.push(_loc2_);
            }
         }
      }
      
      public function getRewardDataById(param1:int, param2:int) : Object
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(!g_rewardArr)
         {
            initConfig();
         }
         for each(var _loc3_:Object in g_rewardArr)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = int(_loc3_["Id"]);
               _loc5_ = int(_loc3_["Type"]);
               if(param1 == _loc4_ && param2 == _loc5_)
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
   }
}

