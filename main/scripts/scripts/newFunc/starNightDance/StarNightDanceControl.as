package newFunc.starNightDance
{
   import cfg.Global;
   import data.GameData;
   import func.ZhouYuActivity.ZhouYuExchangePanel;
   import func.dongzhuoExchange.data.DongzhuoExchangeData;
   import func.dongzhuoExchange.protocal.DongzhuoSend;
   import soundPlayer.BackGroundSound;
   
   public class StarNightDanceControl
   {
      
      private static var m_instance:StarNightDanceControl;
      
      public var firstSelect:int;
      
      public var secondSelect:int;
      
      public var selectId:int;
      
      public var selectPosition:int;
      
      public var avatarArr:Array;
      
      public var danceArr:Array;
      
      public var lineArr:Array;
      
      public var keyArr:Array;
      
      public var m_alert:Boolean = false;
      
      private var m_panel:StarNightDancePanel;
      
      public var cpNums:int;
      
      public var jieyuanNums:int;
      
      public var starNums:int;
      
      public var m_matchTimes:int;
      
      public var m_getBigReward:Boolean;
      
      private var m_hitOffPanel:HitOffPanel;
      
      private var m_zhouyuExchangePanel:ZhouYuExchangePanel;
      
      private var starNightCFGList:Array;
      
      public function StarNightDanceControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initCFG();
      }
      
      public static function getInstance() : StarNightDanceControl
      {
         if(!m_instance)
         {
            m_instance = new StarNightDanceControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new StarNightDancePanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         StarNightDanceSend.requestRedLineData();
         DongzhuoSend.requestData();
         BackGroundSound.getInstance().playMusic(GameData.g_musicList[3]);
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
      
      public function receiveData(param1:int, param2:int, param3:int, param4:int, param5:Boolean) : void
      {
         cpNums = param1;
         jieyuanNums = param2;
         starNums = param3;
         m_matchTimes = param4 - 1;
         m_getBigReward = param5;
      }
      
      public function openHitOffPanel() : void
      {
         if(!m_hitOffPanel)
         {
            m_hitOffPanel = new HitOffPanel();
         }
         if(!m_hitOffPanel.isPopUp)
         {
            m_hitOffPanel.show();
         }
         m_hitOffPanel.update();
      }
      
      public function updateHitOffPanel() : void
      {
         if(m_hitOffPanel && m_hitOffPanel.isPopUp)
         {
            m_hitOffPanel.update();
         }
         update();
      }
      
      public function cleanHitOffPanel() : void
      {
         if(m_hitOffPanel && m_hitOffPanel.isPopUp)
         {
            m_hitOffPanel.clean();
         }
      }
      
      public function twoSelectPoint(param1:int, param2:int) : int
      {
         var _loc3_:int = 0;
         if(param1 > param2)
         {
            _loc3_ = param1;
            param1 = param2;
            param2 = _loc3_;
         }
         switch(param1 - 1)
         {
            case 0:
               return param2 - param1;
            case 1:
               return param2 * param1 - (param1 - 1 + (param2 - 2));
            case 2:
               return 6;
            default:
               return null;
         }
      }
      
      public function isGuanFangQY(param1:int, param2:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc5_:Array = this.avatarArr;
         var _loc6_:Array = this.starNightCFGList;
         _loc4_ = 0;
         while(_loc4_ < _loc6_.length)
         {
            _loc3_ = _loc6_[_loc4_];
            if(_loc5_[param1 - 1] == int(_loc3_["SoulId"]) && _loc5_[param2 - 1] == int(_loc3_["CpId"]))
            {
               return true;
            }
            if(_loc5_[param2 - 1] == int(_loc3_["SoulId"]) && _loc5_[param1 - 1] == int(_loc3_["CpId"]))
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public function nextKeyTimes() : int
      {
         var _loc6_:Array = null;
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         if(this.keyArr)
         {
            _loc6_ = [];
            _loc2_ = [];
            _loc3_ = 0;
            while(_loc3_ < this.keyArr.length)
            {
               _loc5_ = this.keyArr[_loc3_] - this.m_matchTimes;
               if(_loc5_ > 0)
               {
                  _loc6_.push(this.keyArr[_loc3_]);
                  _loc2_.push(this.keyArr[_loc3_]);
               }
               _loc3_++;
            }
            _loc1_ = int(_loc2_[0]);
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               if(_loc1_ > _loc2_[_loc4_])
               {
                  _loc1_ = int(_loc2_[_loc4_]);
               }
               _loc4_++;
            }
            return _loc1_;
         }
         return undefined;
      }
      
      public function openExchangeZhouYuPanel(param1:DongzhuoExchangeData) : void
      {
         if(!m_zhouyuExchangePanel)
         {
            m_zhouyuExchangePanel = new ZhouYuExchangePanel();
         }
         m_zhouyuExchangePanel.setData(param1);
         if(!m_zhouyuExchangePanel.isPopUp)
         {
            m_zhouyuExchangePanel.show();
         }
         m_zhouyuExchangePanel.refresh();
      }
      
      private function initCFG() : void
      {
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("propStarNightDance");
         if(!_loc3_)
         {
            throw new Error("propStarNightDance 配置不存在");
         }
         starNightCFGList = [];
         for each(_loc1_ in _loc3_)
         {
            if(_loc1_ && !(_loc1_ is String))
            {
               _loc2_ = int(_loc1_["Index"]);
               starNightCFGList[_loc2_ - 1] = _loc1_;
            }
         }
      }
   }
}

