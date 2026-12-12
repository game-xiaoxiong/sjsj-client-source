package func.newYear2026
{
   import func.ZhouYuActivity.ZhouYuActivityControl;
   import func.drawlots.DrawLotsControl;
   import func.specialReward.SpecialRewardControl;
   import ui.topButton.TopButtonControl;
   
   public class NewYear2026Control
   {
      
      private static var m_instance:NewYear2026Control;
      
      private var m_panel:NewYear2026Panel;
      
      private var m_drawLotPanel:NewYear2026DrawLotPanel;
      
      public var m_friendList:Array = [];
      
      public var m_shareFriendList:Array = [];
      
      private var m_shareCardPanel:NewYear2026SharePanel;
      
      private var m_cardSelectPanel:NewYear2026CardSelectPanel;
      
      public var _selectCardId:int = 0;
      
      public var m_materialList:Array = [];
      
      public var m_currentDay:int;
      
      public var m_signList:Array = [];
      
      public var m_cardRewardList:Array = [];
      
      public var m_proRewardLits:Array = [];
      
      public var m_totalDrawLotCount:int;
      
      public var m_totalChanllengCount:int;
      
      public var m_chanllengCount:int;
      
      public var FU_CARD:Array = [23100,23101,23102,23103,23104];
      
      private var _old:int = -1;
      
      public function NewYear2026Control()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : NewYear2026Control
      {
         if(!m_instance)
         {
            m_instance = new NewYear2026Control();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new NewYear2026Panel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         NewYear2026Send.requestAllData();
      }
      
      public function update() : void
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
      
      public function openDrawLotPanel(param1:Array) : void
      {
         if(!m_drawLotPanel)
         {
            m_drawLotPanel = new NewYear2026DrawLotPanel();
         }
         m_drawLotPanel.setData(param1);
         if(!m_drawLotPanel.isPopUp)
         {
            m_drawLotPanel.show();
         }
      }
      
      public function openShareCardPanel() : void
      {
         if(!m_shareCardPanel)
         {
            m_shareCardPanel = new NewYear2026SharePanel();
         }
         if(!m_shareCardPanel.isPopUp)
         {
            m_shareCardPanel.show();
         }
         NewYear2026Send.requestFriendShareListData();
         NewYear2026Send.requestFriendData();
      }
      
      public function updateShareCardPanel() : void
      {
         if(m_shareCardPanel)
         {
            m_shareCardPanel.update();
         }
      }
      
      public function sortFriendList() : void
      {
         this.m_friendList.sort(compareTask);
         this.updateShareCardPanel();
      }
      
      private function compareTask(param1:Array, param2:Array) : int
      {
         var _loc4_:int = this.checkStatus(param1);
         var _loc3_:int = this.checkStatus(param2);
         if(_loc4_ == _loc3_)
         {
            return param2[1] - param1[1];
         }
         return _loc4_ - _loc3_;
      }
      
      public function checkStatus(param1:Array) : int
      {
         var _loc2_:int = 0;
         if(param1[4] == 1)
         {
            _loc2_ = 0;
         }
         else
         {
            _loc2_ = 1;
         }
         return _loc2_;
      }
      
      public function openCardSelectPanel() : void
      {
         if(!m_cardSelectPanel)
         {
            m_cardSelectPanel = new NewYear2026CardSelectPanel();
         }
         m_cardSelectPanel.update();
         if(!m_cardSelectPanel.isPopUp)
         {
            m_cardSelectPanel.show();
         }
      }
      
      public function updateCardSelectPanel() : void
      {
         if(m_cardSelectPanel)
         {
            m_cardSelectPanel.update();
         }
      }
      
      public function closeCardSelectPanel() : void
      {
         if(m_cardSelectPanel)
         {
            m_cardSelectPanel.hide();
         }
      }
      
      public function setSelectCardId(param1:int) : void
      {
         _selectCardId = param1;
         this.updateCardSelectPanel();
      }
      
      public function getDrawCardCountRedPoint() : int
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Array = [0,0,0,0,0];
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            _loc4_ = 0;
            while(_loc4_ < this.m_materialList.length)
            {
               if(FU_CARD[_loc3_] == this.m_materialList[_loc4_][0])
               {
                  _loc1_[_loc3_] = this.m_materialList[_loc4_][1];
               }
               _loc4_++;
            }
            _loc3_++;
         }
         var _loc6_:int = int(_loc1_[0]);
         _loc5_ = 0;
         while(_loc5_ < 5)
         {
            if(_loc1_[_loc5_] <= _loc6_)
            {
               _loc6_ = int(_loc1_[_loc5_]);
            }
            _loc5_++;
         }
         return _loc6_;
      }
      
      public function updateRedPoint() : void
      {
         var _loc9_:int = 0;
         var _loc12_:int = 0;
         var _loc14_:int = 0;
         var _loc10_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc15_:int = 0;
         var _loc5_:int = 0;
         var _loc17_:int = 0;
         var _loc4_:int = 1;
         _loc9_ = 0;
         while(_loc9_ < this.m_signList.length)
         {
            if(this.m_signList[_loc9_][1] == 1)
            {
               _loc3_ += 1;
            }
            _loc9_++;
         }
         var _loc2_:Object = DrawLotsControl.getInstance().getLotteryRewardDataById(1);
         var _loc18_:Array = [];
         _loc18_ = String(_loc2_["ProArr"]).split(",");
         _loc12_ = 0;
         while(_loc12_ < 4)
         {
            if(_loc18_[_loc12_] <= this.m_totalDrawLotCount)
            {
               _loc15_ += 1;
            }
            _loc12_++;
         }
         _loc1_ = _loc15_ - this.m_cardRewardList.length + this.getDrawCardCountRedPoint();
         var _loc6_:Object = DrawLotsControl.getInstance().getLotteryRewardDataById(2);
         var _loc13_:Array = [];
         _loc13_ = String(_loc6_["ProArr"]).split(",");
         _loc14_ = 0;
         while(_loc14_ < 5)
         {
            if(_loc13_[_loc14_] <= this.m_totalChanllengCount)
            {
               _loc17_ += 1;
            }
            _loc14_++;
         }
         _loc5_ = _loc17_ - this.m_proRewardLits.length;
         var _loc7_:Array = ZhouYuActivityControl.getInstance().m_discountList;
         var _loc16_:Object = TopButtonControl.getInstance().getActitiyDataByActId(89);
         var _loc8_:Array = String(_loc16_["Param1"]).split(",");
         if(_loc7_)
         {
            _loc10_ = 0;
            while(_loc10_ < _loc7_.length)
            {
               if(_loc7_[_loc10_][0] == _loc8_[0])
               {
                  _loc4_ = 0;
               }
               _loc10_++;
            }
         }
         this.updateRedPointPanel(_loc3_,_loc1_,_loc5_,_loc4_);
         var _loc11_:int = _loc3_ + _loc1_ + _loc5_ + _loc4_;
         SpecialRewardControl.getInstance().updateCount(132,_loc11_);
      }
      
      public function updateRedPointPanel(param1:int, param2:int, param3:int, param4:int) : void
      {
         if(m_panel)
         {
            m_panel.updateRedPoint(param1,param2,param3,param4);
         }
      }
      
      public function randomId() : int
      {
         _new = 1;
         var _loc1_:int = Math.ceil(Math.random() * 11);
         if(_old == _loc1_)
         {
            while(_old == _loc1_)
            {
               _loc1_ = Math.ceil(Math.random() * 11);
            }
         }
         _old = _loc1_;
         _new = _loc1_;
         return _new;
      }
   }
}

