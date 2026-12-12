package newFunc.bookAppoint
{
   import cfg.Global;
   import func.specialReward.SpecialRewardControl;
   import newFunc.fiveYear.FiverYearSend;
   
   public class BookAppointPanelControl
   {
      
      private static var m_instance:BookAppointPanelControl;
      
      private var m_panel:BookAppointPanel;
      
      public var m_leftTime:int;
      
      public var m_progress:int;
      
      public var m_taskList:Array;
      
      public var m_rewardList:Array;
      
      public var m_bookState:int;
      
      public var m_bookNum:int;
      
      private var taskCFGList:Object;
      
      public function BookAppointPanelControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initCFG();
      }
      
      public static function getInstance() : BookAppointPanelControl
      {
         if(!m_instance)
         {
            m_instance = new BookAppointPanelControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new BookAppointPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         FiverYearSend.requestAllData(1);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(m_panel)
         {
            m_panel.update();
         }
         if(this.m_bookState == 0)
         {
            _loc1_ = getTaskRewardRedCount() + getProgressRewardRedCount();
            SpecialRewardControl.getInstance().updateCount(128,_loc1_);
         }
         if(this.m_bookState == 1)
         {
            _loc1_ = 1 - this.m_bookNum;
            SpecialRewardControl.getInstance().updateCount(128,_loc1_);
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel)
         {
            m_panel.hide();
         }
      }
      
      public function receiveData(param1:int, param2:int) : void
      {
         m_bookState = param1;
         m_bookNum = param2;
         this.update();
      }
      
      private function initCFG() : void
      {
         taskCFGList = Global.g_ResourcesManager.getResXMLObject("propDrawLotsTask");
      }
      
      public function getRewardDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!taskCFGList)
         {
            initCFG();
         }
         for each(var _loc2_:Object in taskCFGList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["SN"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      private function getTaskRewardRedCount() : int
      {
         var _loc3_:Object = null;
         var _loc2_:Array = null;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         if(!taskCFGList)
         {
            initCFG();
         }
         if(!m_taskList)
         {
            return 0;
         }
         for each(_loc3_ in taskCFGList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc7_ = 0;
               _loc6_ = 0;
               _loc5_ = 0;
               while(_loc5_ < m_taskList.length)
               {
                  _loc2_ = m_taskList[_loc5_];
                  if(_loc2_ && int(_loc2_[0]) == int(_loc3_["SN"]))
                  {
                     _loc7_ = int(_loc2_[1]);
                     _loc6_ = int(_loc2_[2]);
                     break;
                  }
                  _loc5_++;
               }
               if(!_loc6_ && _loc7_ >= int(_loc3_["Progress"]))
               {
                  _loc1_++;
               }
            }
         }
         return _loc1_;
      }
      
      private function getProgressRewardRedCount() : int
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:Object = getRewardDataById(1);
         var _loc1_:int = 0;
         if(!_loc2_)
         {
            return 0;
         }
         _loc3_ = String(_loc2_["ProArr"]).split(",");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(m_progress >= int(_loc3_[_loc4_]))
            {
               _loc1_++;
            }
            _loc4_++;
         }
         _loc1_ -= m_rewardList ? m_rewardList.length : 0;
         return _loc1_ > 0 ? _loc1_ : 0;
      }
   }
}

