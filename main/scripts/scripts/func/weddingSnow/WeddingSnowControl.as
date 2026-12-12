package func.weddingSnow
{
   import cfg.Global;
   import control.map.MapControl;
   import control.map.MapTransportControl;
   import control.room.RoomControl;
   import data.Adventure.AdventureGroup;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.passData.PassData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import func.kingdom.data.KingdomDataControl;
   import func.rewardBubble.RewardBubbleControl;
   import func.specialReward.SpecialRewardControl;
   import func.weddingSnow.data.WeddingClueData;
   import func.weddingSnow.data.WeddingFixShipData;
   import func.weddingSnow.data.WeddingIslandData;
   import func.weddingSnow.ui.WeddingAnnouncePanel;
   import func.weddingSnow.ui.WeddingFixShipAnimationPanel;
   import func.weddingSnow.ui.WeddingFixShipPanel;
   import func.weddingSnow.ui.snowIsland.WeddingCatchRedPanel;
   import func.weddingSnow.ui.snowIsland.WeddingCatchRedResultPanel;
   import func.weddingSnow.ui.snowIsland.WeddingCluePanel;
   import func.weddingSnow.ui.snowIsland.WeddingExchangePanel;
   import func.weddingSnow.ui.snowIsland.WeddingHuajiao;
   import func.weddingSnow.ui.snowIsland.WeddingIslandPanel;
   import func.yecha.ui.dreamDeliver.YechaDreamRecord;
   import func.yuandan2015.Yuandan2015Panel;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   
   public class WeddingSnowControl
   {
      
      public static const PANEL_ANNOUNCE:int = 1;
      
      public static const PANEL_FIXSHIP:int = 2;
      
      public static const PANEL_FIXSHIP_ANIMATION:int = 3;
      
      public static const PANEL_CUTTREE_RECORD:int = 4;
      
      public static const PANEL_ISLAND:int = 5;
      
      public static const PANEL_CATCHRED:int = 6;
      
      public static const PANEL_CATCH_RESULT:int = 7;
      
      public static const PANEL_EXCHANGE:int = 8;
      
      public static const PANEL_HUAJIAO:int = 9;
      
      public static const PANEL_CLUE:int = 10;
      
      public static const FUNC_DONGFANG:int = 1;
      
      public static const FUNC_HUAJIAO:int = 2;
      
      public static const FUNC_QIANGQIN:int = 3;
      
      public static const FUNC_LEITAI:int = 4;
      
      public static const FUNC_HONGBAO:int = 5;
      
      public static const FUNC_POBING:int = 6;
      
      public static const FUNC_DUIHUAN:int = 7;
      
      public static const FUNC_ZADAN:int = 8;
      
      public static const DRAGON_PASS_20:int = 136202;
      
      public static const DRAGON_PASS_50:int = 136502;
      
      public static const DRAGON_PASS_80:int = 136802;
      
      public static const ITEM_BLACK_SUGAR:int = 18115;
      
      public static const ITEM_RED_SUGAR:int = 18116;
      
      public static const ITEM_BLUE_AXE:int = 18117;
      
      public static const ITEM_PURPLE_AXE:int = 18118;
      
      public static const ITEM_WOOD:int = 18119;
      
      public static const DATA_FIX_SHIP:int = 1;
      
      public static const DATA_ISLAND:int = 2;
      
      public static const DATA_CLUE:int = 3;
      
      public static const GROUP_DONGFANG:int = 139;
      
      public static const GROUP_QIANGQIN:int = 138;
      
      public static const PASS_QIANGQIN:int = 138202;
      
      public static const PASS_DONGFANG:int = 139202;
      
      private static var g_instance:WeddingSnowControl;
      
      private static const DONGFANG_PASS:Array = [139202,139502,139802];
      
      private var m_dataFixShip:WeddingFixShipData;
      
      private var m_dataIsland:WeddingIslandData;
      
      private var m_dataClue:WeddingClueData;
      
      private var m_dataDic:Dictionary;
      
      public var m_alert:Boolean;
      
      private var m_panelDic:Dictionary;
      
      private var m_fixTime:int;
      
      private var m_lockDoor:MovieClip;
      
      private var m_pointSelfTree:Point;
      
      public function WeddingSnowControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_dataFixShip = getFuncData(1) as WeddingFixShipData;
         m_dataIsland = new WeddingIslandData();
         Global.g_LocalEvents.addEventListener("updatePackNum",onUpdateDragonItem);
         Global.g_NetEvents.addEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",onSwitchMap);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
      }
      
      public static function getInstance() : WeddingSnowControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new WeddingSnowControl();
         return g_instance;
      }
      
      public function get dataIsland() : WeddingIslandData
      {
         return m_dataIsland;
      }
      
      public function set dataIsland(param1:WeddingIslandData) : void
      {
         m_dataIsland = param1;
      }
      
      public function get fixTime() : int
      {
         return m_fixTime;
      }
      
      public function set fixTime(param1:int) : void
      {
         m_fixTime = param1;
      }
      
      public function get dataFixShip() : WeddingFixShipData
      {
         return m_dataFixShip;
      }
      
      public function checkCanFixShipStatus() : int
      {
         if(getItemCnt(18119) < 5)
         {
            return 1;
         }
         return 0;
      }
      
      public function getItemCnt(param1:int) : int
      {
         switch(param1 - 18115)
         {
            case 0:
               return KingdomDataControl.getInstance().getRealResNumByType(30047);
            case 1:
               return KingdomDataControl.getInstance().getRealResNumByType(30048);
            case 2:
               return m_dataFixShip.otherTreeAxe;
            case 3:
               return m_dataFixShip.myTreeAxe;
            case 4:
               return m_dataFixShip.woodCnt;
            default:
               return 0;
         }
      }
      
      public function getFuncData(param1:int) : Object
      {
         if(m_dataDic == null)
         {
            m_dataDic = new Dictionary();
         }
         if(m_dataDic[param1] == null)
         {
            switch(param1 - 1)
            {
               case 0:
                  m_dataDic[param1] = new WeddingFixShipData();
            }
         }
         return m_dataDic[param1];
      }
      
      public function getPassId(param1:int) : int
      {
         switch(param1 - 1)
         {
            case 0:
               return 134101;
            case 1:
               return 134201;
            case 2:
               return 134301;
            case 3:
               return 134401;
            case 4:
               return 134501;
            case 5:
               return 136802;
            case 6:
               return 710001;
            default:
               return 999941;
         }
      }
      
      public function checkIsSafe(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc2_:int = getPassId(param1);
         var _loc7_:PassData = GameData.g_passKeyBox.getValue(_loc2_) as PassData;
         if(param1 <= 6)
         {
            _loc3_ = int(GameData.g_comPassList.getPassComCount(_loc2_));
         }
         else
         {
            _loc4_ = RoomControl.getInstance().stateData.getSpecialPassId(710001);
            _loc3_ = int(GameData.g_comPassList.getPassComCount(_loc4_));
         }
         if(_loc3_ >= 1 && param1 != 7)
         {
            return true;
         }
         if(param1 == 7)
         {
            _loc6_ = AdventureModel.getInstance().getDataById(_loc2_).countList;
            if(GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3)
            {
               _loc5_ = _loc6_[0] + _loc6_[1] - _loc3_;
            }
            else
            {
               _loc5_ = _loc6_[0] - _loc3_;
            }
            if(_loc5_ <= 0)
            {
               return true;
            }
         }
         return false;
      }
      
      public function hidePanel(param1:int) : void
      {
         getPanel(param1).hide();
      }
      
      public function openPanel(param1:int) : void
      {
         getPanel(param1).show();
      }
      
      public function updatePanel(param1:int, ... rest) : void
      {
         getPanel(param1).readyToUpdateWhenMainData(rest);
      }
      
      public function getPanel(param1:int) : CommonWindow
      {
         var _loc2_:CommonWindow = null;
         if(m_panelDic == null)
         {
            m_panelDic = new Dictionary();
         }
         if(m_panelDic[param1] == null)
         {
            switch(param1 - 1)
            {
               case 0:
                  _loc2_ = new WeddingAnnouncePanel();
                  break;
               case 1:
                  _loc2_ = new WeddingFixShipPanel();
                  break;
               case 2:
                  _loc2_ = new WeddingFixShipAnimationPanel();
                  break;
               case 3:
                  _loc2_ = new YechaDreamRecord();
                  break;
               case 4:
                  _loc2_ = new WeddingIslandPanel();
                  break;
               case 5:
                  _loc2_ = new WeddingCatchRedPanel();
                  break;
               case 6:
                  _loc2_ = new WeddingCatchRedResultPanel();
                  break;
               case 7:
                  _loc2_ = new WeddingExchangePanel();
                  break;
               case 8:
                  _loc2_ = new WeddingHuajiao();
                  break;
               case 9:
                  _loc2_ = new WeddingCluePanel();
            }
            m_panelDic[param1] = _loc2_;
         }
         return m_panelDic[param1];
      }
      
      protected function exitToWorld(param1:Event) : void
      {
      }
      
      protected function onSwitchMap(param1:Event) : void
      {
         var _loc2_:int = MapControl.getInstance().mapData.id;
         if(_loc2_ >= 21611 && _loc2_ <= 21625)
         {
            if(!m_lockDoor)
            {
               m_lockDoor = Global.g_ResourcesManager.getResForDisObj("SnowIsland_JumpPoint_Mc") as MovieClip;
            }
            MapTransportControl.getInstance().addTransportShow(m_lockDoor);
         }
         else
         {
            MapTransportControl.getInstance().removeTransportShow();
         }
      }
      
      private function onUpdateDragonItem(param1:LocalEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.Parameter == 18115)
         {
            _loc2_ = int(AdventureModel.getInstance().getLeaveEnterTime(138202));
            SpecialRewardControl.getInstance().updateCount(38,_loc2_);
         }
      }
      
      public function afterCutSelfTree(param1:PropBaseData) : void
      {
         RewardBubbleControl.getInstance().addBubble(param1.itemId,param1.curHeapNum,m_pointSelfTree);
      }
      
      public function clickFunc(param1:int) : void
      {
         var _loc2_:AdventureGroup = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = AdventureModel.getInstance().getGroupById(139);
               AdventureMapContorl.getInstance().openToOneGroup(_loc2_,4);
               break;
            case 1:
               WeddingSnowControl.getInstance().openPanel(9);
               break;
            case 2:
               _loc2_ = AdventureModel.getInstance().getGroupById(138);
               AdventureMapContorl.getInstance().openToOneGroup(_loc2_,4);
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("梦境战场");
               _loc4_ = [50,80,101];
               _loc5_ = 0;
               while(_loc5_ < _loc4_.length)
               {
                  _loc3_ = int(GameData.me.level);
                  if(_loc3_ < _loc4_[_loc5_])
                  {
                     param1 = _loc5_ + 1;
                     break;
                  }
                  _loc5_++;
               }
               RoomControl.getInstance().openAllPkRoomListPanel(3,param1);
               break;
            case 4:
               WeddingSnowControl.getInstance().openPanel(6);
               break;
            case 6:
               WeddingSnowControl.getInstance().openPanel(8);
               break;
            case 7:
               Yuandan2015Panel.getInstance().show();
         }
      }
   }
}

