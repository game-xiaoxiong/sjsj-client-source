package func.ThirteenHours.TimeTravelCorridor
{
   import cfg.Global;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   
   public class TimeTravelCorridorControl
   {
      
      private static var m_instance:TimeTravelCorridorControl;
      
      private var m_panel:TimeTravelCorridorPanel;
      
      private var m_selectSoulpanel:TimeTravelSelectSoul;
      
      public var m_selectSouList:Array = [0,0,0,0];
      
      public var m_soltId:int = 0;
      
      private var m_shoppanel:TimeTravelShop;
      
      private var m_buffpanel:TimeTravelBuff;
      
      public var m_buffIndex:int = 0;
      
      private var m_bedPanel:TimeTravelBed;
      
      private var m_cardpanel:TimeTravelEventCard;
      
      public var m_rewardType:int = 0;
      
      public var m_rewardAttr:int = 0;
      
      public var m_shopList:Array;
      
      public var m_curEventType:int = 0;
      
      public var m_curLine:int = 0;
      
      public var m_curPosition:int = 0;
      
      public var m_curPointState:int = 0;
      
      public var m_timeScore:int = 0;
      
      public var m_eventList:Array = [];
      
      public var m_soulList:Array = [];
      
      public var m_buffList:Array = [];
      
      public var m_alertList:Array = [];
      
      public var m_finishPass:int = 0;
      
      public var m_finishPass1:int = 0;
      
      public var m_buffFromEvent:int;
      
      private var g_arr:Array;
      
      public function TimeTravelCorridorControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initPassLineEvent();
      }
      
      public static function getInstance() : TimeTravelCorridorControl
      {
         if(!m_instance)
         {
            m_instance = new TimeTravelCorridorControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new TimeTravelCorridorPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         AutumnHarvestFruitSend.requestAutumnHarvestFruitTaskData();
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function resetData() : void
      {
         if(m_panel)
         {
            m_panel.ResetData();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function openSelectSoulPanel() : void
      {
         if(!m_selectSoulpanel)
         {
            m_selectSoulpanel = new TimeTravelSelectSoul();
         }
         if(!m_selectSoulpanel.isPopUp)
         {
            m_selectSoulpanel.show();
         }
      }
      
      public function closeSelectSoulPanel() : void
      {
         if(m_selectSoulpanel && m_selectSoulpanel.isPopUp)
         {
            m_selectSoulpanel.hide();
         }
      }
      
      public function updateSelectSoulPanel() : void
      {
         if(m_selectSoulpanel)
         {
            m_selectSoulpanel.update();
         }
      }
      
      public function setSoltId(param1:int) : void
      {
         m_soltId = param1;
         if(m_curEventType == 4)
         {
            if(m_bedPanel)
            {
               m_bedPanel.updateSelectEff();
            }
         }
         else if(m_curEventType == 6)
         {
            if(m_shoppanel)
            {
               m_shoppanel.updateSelectEff();
            }
         }
         else if(m_selectSoulpanel)
         {
            m_selectSoulpanel.updateSelectEff();
         }
      }
      
      public function openShopPanel() : void
      {
         if(!m_shoppanel)
         {
            m_shoppanel = new TimeTravelShop();
         }
         if(!m_shoppanel.isPopUp)
         {
            m_shoppanel.show();
         }
      }
      
      public function updateShopPanel() : void
      {
         if(m_shoppanel)
         {
            m_shoppanel.update();
         }
      }
      
      public function closeShopPanel() : void
      {
         if(m_shoppanel && m_shoppanel.isPopUp)
         {
            m_shoppanel.hide();
         }
      }
      
      public function setEventCardOfShop(param1:Array) : void
      {
         m_shopList = param1;
      }
      
      public function openBuffPanel(param1:*, param2:*, param3:*) : void
      {
         if(!m_buffpanel)
         {
            m_buffpanel = new TimeTravelBuff();
         }
         m_buffpanel.setBuff(param1,param2,param3);
         if(!m_buffpanel.isPopUp)
         {
            m_buffpanel.show();
         }
      }
      
      public function setBuffIndex(param1:int) : void
      {
         m_buffIndex = param1;
         if(m_curEventType != 6)
         {
            if(m_buffpanel)
            {
               m_buffpanel.updateSelectEff();
            }
         }
      }
      
      public function closeBuffPanel() : void
      {
         if(m_buffpanel && m_buffpanel.isPopUp)
         {
            m_buffpanel.hide();
         }
      }
      
      public function openBedPanel() : void
      {
         if(!m_bedPanel)
         {
            m_bedPanel = new TimeTravelBed();
         }
         if(!m_bedPanel.isPopUp)
         {
            m_bedPanel.show();
         }
      }
      
      public function closeBedPanel() : void
      {
         if(m_bedPanel && m_bedPanel.isPopUp)
         {
            m_bedPanel.hide();
         }
      }
      
      public function openEventCardPanel(param1:int) : void
      {
         if(!m_cardpanel)
         {
            m_cardpanel = new TimeTravelEventCard();
         }
         m_cardpanel.setEvent(param1);
         if(!m_cardpanel.isPopUp)
         {
            m_cardpanel.show();
         }
      }
      
      public function setEventCardOfBoxReward(param1:int, param2:int) : void
      {
         m_rewardType = param1;
         m_rewardAttr = param2;
      }
      
      private function initPassLineEvent() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propPassLineEvent");
         g_arr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_arr.push(_loc2_);
            }
         }
      }
      
      public function getPassLineEventDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_arr)
         {
            initPassLineEvent();
         }
         for each(var _loc2_:Object in g_arr)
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
      
      public function getAttrInfoByBuffId(param1:int) : Array
      {
         var _loc2_:Object = null;
         _loc2_ = null;
         if(m_curEventType == 0)
         {
            _loc2_ = this.getPassLineEventDataById(m_buffFromEvent);
         }
         else
         {
            _loc2_ = this.getPassLineEventDataById(m_curEventType);
         }
         var _loc3_:String = "";
         _loc3_ = _loc2_["Buff"];
         var _loc4_:Array = [];
         _loc4_ = _loc3_.split(";");
         var _loc5_:Array = [];
         return _loc4_[param1 - 1].split(",");
      }
   }
}

