package func.TurnWasteIntoTreasure
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import utils.StringUtil;
   
   public class TurnWasteControl
   {
      
      private static var m_instance:TurnWasteControl;
      
      private var m_panel:TurnWastePanel;
      
      public var m_currentPage:int;
      
      public var m_remainNum:int;
      
      private var g_exchangeArr:Array;
      
      public var propArr:Array;
      
      public var propArr1:Array;
      
      public function TurnWasteControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         Global.g_LocalEvents.addEventListener("BATCH_USE",onBatchUse);
      }
      
      public static function getInstance() : TurnWasteControl
      {
         if(!m_instance)
         {
            m_instance = new TurnWasteControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new TurnWastePanel();
         }
         if(!m_panel.isPopUp)
         {
            initDate();
            m_panel.show();
         }
         TurnWasteSend.requestAllData();
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            initDate();
            m_panel.upCurrent();
         }
      }
      
      public function clean() : void
      {
         if(m_panel)
         {
            m_panel.clean();
         }
      }
      
      public function updateExchangeMaterial(param1:PropBaseData) : void
      {
         m_panel.updateMaterial(param1);
      }
      
      public function onBatchUse(param1:GameEvent) : void
      {
         var _loc3_:Array = param1.Parameter;
         var _loc2_:PropBaseData = new PropBaseData();
         _loc2_ = GameData.g_propList.getProp(_loc3_[0].id);
         _loc2_.curHeapNum = _loc3_[1];
         _loc2_.turnValue = _loc3_[2];
         updateExchangeMaterial(_loc2_);
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propOldItemExchange");
         g_exchangeArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_exchangeArr.push(_loc2_);
            }
         }
      }
      
      public function getRewardByLimit(param1:int, param2:int) : int
      {
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         if(!g_exchangeArr)
         {
            initConfig();
         }
         for each(var _loc3_:Object in g_exchangeArr)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = int(_loc3_["Type"]);
               if(param1 == _loc4_)
               {
                  _loc5_ = StringUtil.extractStringToArray(_loc3_["Limit"]);
                  if(param2 >= _loc5_[0] && param2 <= _loc5_[1])
                  {
                     return int(_loc3_["RewardItemId"]);
                  }
               }
            }
         }
         return 0;
      }
      
      private function initDate() : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:PropBaseData = null;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propOldItem");
         propArr = [];
         propArr1 = [];
         for each(var _loc3_:Object in _loc1_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc6_ = int(_loc3_["ItemId"]);
               _loc5_ = int(_loc3_["AddVal"]);
               _loc4_ = int(_loc3_["type"]);
               if(GameData.g_goodsList.getCountByItemId(_loc6_) > 0)
               {
                  _loc2_ = GameData.g_goodsList.getItemsById(_loc6_);
                  _loc2_.turnValue = _loc5_;
                  _loc2_.turnValueType = _loc4_;
                  if(_loc4_ == 4)
                  {
                     propArr1.push(_loc2_);
                  }
                  else
                  {
                     propArr.push(_loc2_);
                  }
               }
            }
         }
      }
   }
}

