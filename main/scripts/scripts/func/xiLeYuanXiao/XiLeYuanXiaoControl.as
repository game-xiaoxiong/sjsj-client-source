package func.xiLeYuanXiao
{
   import cfg.Global;
   import func.ZhouYuActivity.ZhouYuActivityControl;
   import func.drawlots.DrawLotsControl;
   import func.specialReward.SpecialRewardControl;
   import ui.topButton.TopButtonControl;
   
   public class XiLeYuanXiaoControl
   {
      
      private static var m_instance:XiLeYuanXiaoControl;
      
      private var m_panel:XiLeYuanXiaoPanel;
      
      private var m_drawLot:XiLeYuanXiaoDrawLotPanel;
      
      public var m_currentDay:int;
      
      public var m_signDay:int;
      
      public var m_materialList:Array;
      
      public var m_signList:Array;
      
      public var m_taskList:Array;
      
      public var g_signRewardArr:Array;
      
      public function XiLeYuanXiaoControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
      }
      
      public static function getInstance() : XiLeYuanXiaoControl
      {
         if(!m_instance)
         {
            m_instance = new XiLeYuanXiaoControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new XiLeYuanXiaoPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         XiLeYuanXiaoSend.requestAllData();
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
      
      public function openDrawLotPanel(param1:Array) : void
      {
         if(!m_drawLot)
         {
            m_drawLot = new XiLeYuanXiaoDrawLotPanel();
         }
         m_drawLot.setData(param1);
         if(!m_drawLot.isPopUp)
         {
            m_drawLot.show();
         }
      }
      
      public function updateRedPoint() : void
      {
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:Object = null;
         var _loc11_:int = 0;
         _loc8_ = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:int = 1;
         if(this.m_signList != null)
         {
            _loc3_ = this.m_signDay - this.m_signList.length;
         }
         var _loc17_:int = 0;
         var _loc15_:int = 0;
         var _loc18_:int = 0;
         var _loc7_:Array = this.m_materialList;
         if(_loc7_ != null)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc7_.length)
            {
               if(_loc7_[_loc8_][0] == 23108 && _loc7_[_loc8_][1] > 0)
               {
                  _loc17_ = 1;
               }
               if(_loc7_[_loc8_][0] == 23106)
               {
                  _loc15_ = int(_loc7_[_loc8_][1]);
               }
               if(_loc7_[_loc8_][0] == 23107)
               {
                  _loc18_ = int(_loc7_[_loc8_][1]);
               }
               _loc8_++;
            }
         }
         var _loc13_:int = 0;
         var _loc12_:Array = this.m_taskList;
         if(_loc12_ != null)
         {
            _loc9_ = 0;
            while(_loc9_ < 4)
            {
               _loc2_ = DrawLotsControl.getInstance().getTaskDataById(_loc9_ + 1);
               _loc11_ = 0;
               while(_loc11_ < _loc12_.length)
               {
                  if(_loc12_[_loc11_][0] == int(_loc2_["SN"]) && _loc12_[_loc11_][1] >= int(_loc2_["Progress"]) && _loc12_[_loc11_][2] == 0)
                  {
                     _loc13_ += 1;
                  }
                  _loc11_++;
               }
               _loc9_++;
            }
         }
         var _loc16_:int = 0;
         if(_loc15_ >= 1 && _loc18_ >= 1)
         {
            _loc16_ = 1;
         }
         _loc1_ = _loc17_ + _loc13_ + _loc16_;
         var _loc5_:Array = ZhouYuActivityControl.getInstance().m_discountList;
         var _loc14_:Object = TopButtonControl.getInstance().getActitiyDataByActId(90);
         var _loc6_:Array = String(_loc14_["Param1"]).split(",");
         if(_loc5_)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc5_.length)
            {
               if(_loc5_[_loc8_][0] == _loc6_[0])
               {
                  _loc4_ = 0;
               }
               _loc8_++;
            }
         }
         if(m_panel)
         {
            m_panel.updateRedPoint(_loc3_,_loc1_,_loc4_);
         }
         var _loc10_:int = _loc3_ + _loc1_ + _loc4_;
         SpecialRewardControl.getInstance().updateCount(133,_loc10_);
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propSpringSignIn");
         g_signRewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_signRewardArr.push(_loc2_);
            }
         }
      }
      
      public function getSignDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_signRewardArr)
         {
            initConfig();
         }
         for each(var _loc2_:Object in g_signRewardArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["ItemId"]);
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

