package func.VeteranReturn.Vnew
{
   import cfg.Global;
   import func.VeteranReturn.VeteranReturnSend;
   import func.VeteranReturn.Vnew.jiJing.VnewJJData;
   import func.VeteranReturn.Vnew.sign.VnewSignData;
   import func.VeteranReturn.Vnew.yangcheng.VnewYangChengData;
   import func.specialReward.SpecialRewardControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   
   public class VeteranReturnNewControl
   {
      
      private static var m_instance:VeteranReturnNewControl;
      
      public var m_signItemList:Vector.<VnewSignData>;
      
      public var m_yangChengItemList:Vector.<VnewYangChengData>;
      
      public var m_jiJingItemList:Vector.<VnewJJData>;
      
      private var m_panel:VeteranReturnNewPanel;
      
      public var m_leftTime:int;
      
      public var m_jiDian:int;
      
      public var m_isBuyJiJing:int;
      
      public var m_currentSignDay:int;
      
      public var m_receiveSignArr:Array = [];
      
      public var m_receiveFuLiArr:Array = [];
      
      public var m_receiveDayTaskArr:Array = [];
      
      public var m_receiveYCArr:Array = [];
      
      public var m_receiveJJArr:Array = [];
      
      private var g_rewardArr:Array;
      
      private var g_taskArr:Array;
      
      public function VeteranReturnNewControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
         this.initTaskConfig();
      }
      
      public static function getInstance() : VeteranReturnNewControl
      {
         if(!m_instance)
         {
            m_instance = new VeteranReturnNewControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new VeteranReturnNewPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         VeteranReturnSend.requestVeteranReturnData();
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
         this.updateRedPoint();
      }
      
      public function closePanel() : void
      {
         if(m_panel)
         {
            m_panel.hide();
         }
      }
      
      public function updateSignItemData() : void
      {
         var _loc1_:VnewSignData = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         m_signItemList = new Vector.<VnewSignData>();
         var _loc2_:Array = this.m_receiveSignArr;
         _loc3_ = 0;
         while(_loc3_ < 10)
         {
            _loc1_ = new VnewSignData();
            _loc1_.Id = _loc3_ + 1;
            _loc1_.state = 0;
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               if(_loc2_[_loc4_] == _loc3_ + 1)
               {
                  _loc1_.state = 1;
               }
               _loc4_++;
            }
            m_signItemList.push(_loc1_);
            _loc3_++;
         }
      }
      
      public function updateYangChengItemData() : void
      {
         var _loc1_:VnewYangChengData = null;
         var _loc3_:int = 0;
         m_yangChengItemList = new Vector.<VnewYangChengData>();
         var _loc2_:Array = this.m_receiveYCArr;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = new VnewYangChengData();
            _loc1_.Id = _loc2_[_loc3_][0];
            _loc1_.DayIndex = _loc3_ + 1;
            _loc1_.Progress = _loc2_[_loc3_][1];
            _loc1_.state = _loc2_[_loc3_][2];
            m_yangChengItemList.push(_loc1_);
            _loc3_++;
         }
      }
      
      public function updateJiJingItemData() : void
      {
         var _loc1_:VnewJJData = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         m_jiJingItemList = new Vector.<VnewJJData>();
         var _loc2_:Array = this.m_receiveJJArr;
         _loc3_ = 0;
         while(_loc3_ < 6)
         {
            _loc1_ = new VnewJJData();
            _loc1_.Id = _loc3_ + 1;
            _loc1_.state = 0;
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               if(_loc2_[_loc4_] == _loc3_ + 1)
               {
                  _loc1_.state = 1;
               }
               _loc4_++;
            }
            m_jiJingItemList.push(_loc1_);
            _loc3_++;
         }
      }
      
      public function updateRedPoint() : void
      {
         var _loc9_:int = 0;
         var _loc7_:Object = null;
         var _loc12_:int = 0;
         var _loc6_:Object = null;
         var _loc11_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:int = 0;
         _loc3_ = this.m_currentSignDay - this.m_receiveSignArr.length;
         var _loc1_:int = 0;
         _loc9_ = 0;
         while(_loc9_ < g_rewardArr.length)
         {
            _loc7_ = this.getRewardDataById(_loc9_ + 1);
            if(this.m_jiDian >= int(_loc7_["Score"]))
            {
               _loc1_ += 1;
            }
            _loc9_++;
         }
         _loc1_ -= this.m_receiveFuLiArr.length;
         var _loc5_:int = 0;
         var _loc2_:Array = this.m_receiveYCArr;
         _loc12_ = 0;
         while(_loc12_ < _loc2_.length)
         {
            _loc6_ = this.getTaskDataById(int(_loc2_[_loc12_][0]));
            if(int(_loc6_["Progress"]) <= _loc2_[_loc12_][1])
            {
               _loc5_ += 1;
               if(_loc2_[_loc12_][2] == 1)
               {
                  _loc5_ -= 1;
               }
            }
            _loc12_++;
         }
         var _loc8_:int = 0;
         if(this.m_isBuyJiJing)
         {
            _loc11_ = 0;
            while(_loc11_ < 6)
            {
               _loc4_ = VeteranReturnNewControl.getInstance().getRewardDataById(_loc11_ + 1);
               if(this.m_jiDian >= int(_loc4_["FundScore"]))
               {
                  _loc8_ += 1;
               }
               _loc11_++;
            }
         }
         _loc8_ -= this.m_receiveJJArr.length;
         if(m_panel)
         {
            m_panel.updateRedPoint(_loc3_,_loc1_,_loc5_,_loc8_);
         }
         var _loc10_:int = _loc3_ + _loc1_ + _loc5_ + _loc8_;
         SpecialRewardControl.getInstance().updateCount(111,_loc10_);
         TopButtonControl.getInstance().showVeteranReturnRoundEffect(_loc10_ > 0);
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propVeteranReturnReward");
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
      
      public function getNewReturnItem() : Array
      {
         if(!g_rewardArr)
         {
            initConfig();
         }
         var _loc1_:Object = getRewardDataById(1);
         return CommonUtils.readRewardArrFromXML(_loc1_["ReturnReward"]);
      }
      
      private function initTaskConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propVeteranReturn");
         g_taskArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_taskArr.push(_loc2_);
            }
         }
      }
      
      public function getTaskDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_taskArr)
         {
            initTaskConfig();
         }
         for each(var _loc2_:Object in g_taskArr)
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

