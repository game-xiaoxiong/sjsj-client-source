package func.fixGun
{
   import cfg.Global;
   
   public class FixGunControl
   {
      
      private static var m_instance:FixGunControl;
      
      public static var playEff:Boolean = false;
      
      public static var m_propNum:int;
      
      private static var paperArr:Array = [18344,18345,18346,18347,18348,18349,18350,18351,18352,18353,18354,18355,18356,18357,18358,18359];
      
      private var m_panel:FixGunPanel;
      
      private var m_fixGunExchangePanel:FixGunCommitPanel;
      
      private var m_gunArr:Array;
      
      private var m_exchangeArr:Array;
      
      private var g_exchangeArr:Array;
      
      public function FixGunControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initConfig();
      }
      
      public static function get paperIdArr() : Array
      {
         return paperArr;
      }
      
      public static function getInstance() : FixGunControl
      {
         if(!m_instance)
         {
            m_instance = new FixGunControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new FixGunPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            playEff = false;
         }
         FixGunSend.requestAllData();
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function play(param1:int) : void
      {
         if(m_panel)
         {
            m_panel.playStar(param1);
         }
      }
      
      public function openExchangeFixGunPanel(param1:int, param2:int, param3:Array, param4:Array, param5:int, param6:int, param7:int) : void
      {
         if(!m_fixGunExchangePanel)
         {
            m_fixGunExchangePanel = new FixGunCommitPanel();
         }
         m_fixGunExchangePanel.setData(param1,param2,param3,param4,param5,param6,param7);
         if(!m_fixGunExchangePanel.isPopUp)
         {
            m_fixGunExchangePanel.show();
         }
         m_fixGunExchangePanel.refresh();
      }
      
      public function receiveAllData(param1:int, param2:Array, param3:Array) : void
      {
         m_propNum = param1;
         m_gunArr = param2;
         m_exchangeArr = param3;
         cheakBigReward();
         update();
      }
      
      public function cheakBigReward() : Boolean
      {
         var _loc1_:int = 0;
         if(m_gunArr)
         {
            _loc1_ = 0;
            while(_loc1_ < paperArr.length)
            {
               if(getFragmentTimes(paperArr[_loc1_]) == 0)
               {
                  return false;
               }
               _loc1_++;
            }
         }
         return true;
      }
      
      public function getFragmentTimes(param1:int) : int
      {
         if(m_gunArr)
         {
            return m_gunArr[param1];
         }
         return 0;
      }
      
      public function getExchangeTimes(param1:int) : int
      {
         if(m_exchangeArr)
         {
            return m_exchangeArr[param1];
         }
         return 0;
      }
      
      public function getExchangeNumber(param1:int) : int
      {
         var _loc2_:int = 0;
         if(m_exchangeArr == null)
         {
            return 0;
         }
         _loc2_ = 1;
         while(_loc2_ <= m_exchangeArr.length)
         {
            if(param1 == _loc2_)
            {
               if(m_exchangeArr[_loc2_])
               {
                  return m_exchangeArr[_loc2_];
               }
            }
            _loc2_++;
         }
         return 0;
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propFixGunExchange");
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
            initConfig();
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
            initConfig();
         }
         return g_exchangeArr.length;
      }
   }
}

