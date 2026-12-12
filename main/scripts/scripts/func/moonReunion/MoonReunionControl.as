package func.moonReunion
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import data.propData.PropBaseData;
   import func.specialReward.SpecialRewardControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class MoonReunionControl implements ITween
   {
      
      private static var m_instance:MoonReunionControl;
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      private var m_panel:MoonReunionPanel;
      
      private var m_exchangePanel:MoonReunionExchangePanel;
      
      public var eggList:Array = [0,0,0];
      
      public var m_deltaTime:int = 0;
      
      public var m_signCount:int;
      
      public var m_materialCount1:int;
      
      public var m_materialCount2:int;
      
      public var m_askId:int;
      
      public var m_answearState:int;
      
      public var m_judge:int;
      
      public var m_answearCount:int;
      
      public var m_endTime:int;
      
      public var m_giftBagState:int;
      
      public var m_signList:Array;
      
      public var m_laternList:Array;
      
      public var m_exchList:Array;
      
      public var m_materialList:Array;
      
      public var m_boxList:Array;
      
      private var g_rewardArr:Array;
      
      private var g_exchangeArr:Array;
      
      private var g_askArr:Array;
      
      public function MoonReunionControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
         this.initExchConfig();
      }
      
      public static function getInstance() : MoonReunionControl
      {
         if(!m_instance)
         {
            m_instance = new MoonReunionControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new MoonReunionPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         MoonReunionSend.requestAllData();
      }
      
      public function updatePanel() : void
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
      
      public function Animation(param1:int) : void
      {
         if(m_panel)
         {
            m_panel.Animation(param1);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function openMoonReunionPanel(param1:int, param2:int, param3:Array, param4:Array, param5:int, param6:int) : void
      {
         if(!m_exchangePanel)
         {
            m_exchangePanel = new MoonReunionExchangePanel();
         }
         m_exchangePanel.setData(param1,param2,param3,param4,param5,param6);
         if(!m_exchangePanel.isPopUp)
         {
            m_exchangePanel.show();
         }
      }
      
      public function closeExchangePanel() : void
      {
         if(m_exchangePanel && m_exchangePanel.isPopUp)
         {
            m_exchangePanel.hide();
         }
      }
      
      public function updateRedPoint() : void
      {
         var _loc6_:int = 0;
         var _loc4_:int = this.updateLatenRedPoint();
         var _loc1_:int = this.updateSignRedPoint();
         var _loc2_:int = this.updateExchangeRedPoint();
         var _loc5_:int = 0;
         if(this.m_boxList)
         {
            for each(var _loc3_:Array in this.m_boxList)
            {
               if(_loc3_ && int(_loc3_[0]) != 0)
               {
                  _loc5_++;
               }
            }
         }
         if(_loc5_ >= 24)
         {
            _loc6_ = _loc4_ + _loc1_ + _loc2_;
         }
         else
         {
            _loc6_ = _loc4_ + _loc1_ + _loc2_ + MoonReunionControl.getInstance().m_materialCount1;
         }
         SpecialRewardControl.getInstance().updateCount(126,_loc6_);
         this.updateRedPointShow(_loc6_);
      }
      
      private function updateExchangeRedPoint() : int
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(!m_materialList || !m_exchList)
         {
            return 0;
         }
         if(!g_exchangeArr)
         {
            initExchConfig();
         }
         var _loc1_:int = 0;
         for each(var _loc2_:Object in g_exchangeArr)
         {
            _loc3_ = StringUtil.extractStringToNumberInArray(_loc2_["Cost"]);
            if(!(!_loc3_.length || _loc3_[0].length < 2))
            {
               _loc4_ = 0;
               for each(var _loc7_:Array in m_materialList)
               {
                  if(_loc7_[0] == _loc3_[0][0])
                  {
                     _loc4_ = int(_loc7_[1]);
                     break;
                  }
               }
               if(_loc4_ >= int(_loc3_[0][1]))
               {
                  _loc5_ = 0;
                  for each(var _loc6_:Array in m_exchList)
                  {
                     if(_loc6_[0] == int(_loc2_["ExchangeId"]))
                     {
                        _loc5_ = int(_loc6_[1]);
                        break;
                     }
                  }
                  if(_loc5_ < int(_loc2_["Limit"]))
                  {
                     _loc1_++;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function updateLatenRedPoint() : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:Array = this.m_laternList;
         var _loc4_:int = DateManage.getInstance().getTime().time / 1000;
         if(_loc1_.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               if(_loc1_[_loc3_][1] && _loc4_ - _loc1_[_loc3_][2] >= 0)
               {
                  _loc2_ += 1;
               }
               _loc3_++;
            }
         }
         return _loc2_;
      }
      
      private function updateSignRedPoint() : int
      {
         return int(this.m_signCount - this.m_signList.length);
      }
      
      public function updateRedPointShow(param1:int) : void
      {
         if(m_panel)
         {
            m_panel.updateRedPoint(param1);
         }
      }
      
      public function refresh(param1:int) : void
      {
         m_deltaTime += param1;
         frameCount = frameCount + 1;
         frameTime += 33;
         if(frameTime >= 1000 || !needWait)
         {
            frameTime = 0;
            if(m_deltaTime >= 1000)
            {
               if(this.m_panel && this.m_panel.isPopUp)
               {
                  this.m_panel.update();
               }
               m_deltaTime = 0;
            }
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propMoonReunion");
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
      
      public function getRatioDesc() : String
      {
         if(!g_rewardArr)
         {
            initConfig();
         }
         var _loc6_:String = "";
         var _loc9_:Array = CommonUtils.readRewardArrFromXML(g_rewardArr[0]["MoonCake"]);
         var _loc8_:PropBaseData = _loc9_[0];
         var _loc2_:PropBaseData = _loc9_[1];
         var _loc7_:PropBaseData = _loc9_[2];
         var _loc4_:Array = StringUtil.extractStringToNumberInArray(g_rewardArr[0]["MoonCake"]);
         var _loc1_:int = int(_loc4_[0][2]);
         var _loc5_:int = int(_loc4_[1][2]);
         var _loc3_:int = int(_loc4_[2][2]);
         _loc6_ = _loc8_.name + "*" + _loc8_.curHeapNum + ": <font color=\'#00FF00\'>" + _loc1_ + "%</font>\n";
         _loc6_ = _loc6_ + (_loc2_.name + "*" + _loc2_.curHeapNum + ": <font color=\'#00FF00\'>" + _loc5_ + "%</font>\n");
         return _loc6_ + (_loc7_.name + "*" + _loc7_.curHeapNum + ": <font color=\'#00FF00\'>" + _loc3_ + "%</font>");
      }
      
      private function initExchConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propMoonReunionExch");
         g_exchangeArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_exchangeArr.push(_loc2_);
            }
         }
      }
      
      public function getExchangeDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_exchangeArr)
         {
            initExchConfig();
         }
         for each(var _loc2_:Object in g_exchangeArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["ExchangeId"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getExchangeDataLength() : int
      {
         if(!g_exchangeArr)
         {
            initExchConfig();
         }
         return g_exchangeArr.length;
      }
      
      private function initAskConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propMoonReunionAsk");
         g_askArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_askArr.push(_loc2_);
            }
         }
      }
      
      public function getQuestionDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_askArr)
         {
            initAskConfig();
         }
         for each(var _loc2_:Object in g_askArr)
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
      
      public function getAskDataLength() : int
      {
         if(!g_askArr)
         {
            initAskConfig();
         }
         return g_askArr.length;
      }
   }
}

