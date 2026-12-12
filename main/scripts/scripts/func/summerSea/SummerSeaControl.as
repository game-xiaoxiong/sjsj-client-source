package func.summerSea
{
   import cfg.Global;
   import event.GameEvent;
   import func.ZhouYuActivity.ZhouYuActivitySend;
   import func.dongzhuoExchange.protocal.DongzhuoSend;
   import func.driveYearBeast.DriveYearBeastSend;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   
   public class SummerSeaControl
   {
      
      private static var m_instance:SummerSeaControl;
      
      private var m_panel:SummerSeaPanel;
      
      private var m_discountPanel:SummerSeaDiscount;
      
      public var m_progress1:int;
      
      public var m_killCount:int;
      
      public var m_killRewardList:Array;
      
      private var g_rewardArr:Array;
      
      private var g_rewardArr1:Array;
      
      public function SummerSeaControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
         this.initConfig1();
         Global.g_LocalEvents.addEventListener("CLOSE_PANEL",onClose);
         Global.g_LocalEvents.addEventListener("NEW_CLOSE_PANEL",onClose1);
      }
      
      public static function getInstance() : SummerSeaControl
      {
         if(!m_instance)
         {
            m_instance = new SummerSeaControl();
         }
         return m_instance;
      }
      
      public function onClose1(param1:GameEvent) : void
      {
         this.closePanel();
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new SummerSeaPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         ZhouYuActivitySend.requestAllData();
         DriveYearBeastSend.requestAllData();
         DongzhuoSend.requestData();
         AutumnHarvestFruitSend.requestAutumnHarvestFruitExchData(1);
      }
      
      public function openPage4() : void
      {
         if(!m_panel)
         {
            m_panel = new SummerSeaPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         m_panel.upCurrent(4);
         DriveYearBeastSend.requestAllData();
         DongzhuoSend.requestData();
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
      
      public function onClose(param1:GameEvent) : void
      {
         this.closePanel();
      }
      
      public function openDiscountPanel() : void
      {
         if(!m_discountPanel)
         {
            m_discountPanel = new SummerSeaDiscount();
         }
         if(!m_discountPanel.isPopUp)
         {
            m_discountPanel.show();
         }
         ZhouYuActivitySend.requestSpecialMallData();
      }
      
      public function updateDiscountPanel() : void
      {
         if(m_discountPanel)
         {
            m_discountPanel.update();
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propDongzhuoReward");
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
      
      private function initConfig1() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propDriveYearBeastExchange");
         g_rewardArr1 = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_rewardArr1.push(_loc2_);
            }
         }
      }
      
      public function getRewardDataById1(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_rewardArr1)
         {
            initConfig1();
         }
         for each(var _loc2_:Object in g_rewardArr1)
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
   }
}

