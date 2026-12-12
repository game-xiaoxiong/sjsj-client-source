package func.yecha
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.data.DataBackpackControl;
   import control.room.RoomControl;
   import cookie.CacheData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import func.rewardBubble.RewardBubbleControl;
   import func.springSoulBack.QuestionBtnControl;
   import func.yecha.data.YechaData;
   import func.yecha.data.YechaDreamBagConfig;
   import func.yecha.data.YechaDreamBagConfigItem;
   import func.yecha.data.YechaDreamBagData;
   import func.yecha.data.YechaDreamBattleData;
   import func.yecha.data.YechaDreamConfigData;
   import func.yecha.data.YechaDreamConfigDataItem;
   import func.yecha.ui.YechaAnnouncePanel;
   import func.yecha.ui.YechaCityPanel;
   import func.yecha.ui.YechaDreamBattlePanel;
   import func.yecha.ui.YechaExchangePanel;
   import func.yecha.ui.YechaTreasurePanel;
   import func.yecha.ui.dreamDeliver.YechaDreamDeliver;
   import func.yecha.ui.dreamDeliver.YechaDreamRecord;
   import func.yecha.ui.dreamDeliver.YechaDreamResult;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonSubUI;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   
   public class YechaControl
   {
      
      private static var g_instance:YechaControl;
      
      public static const FUNC_TANBAO:int = 1;
      
      public static const FUNC_ZUISHENG:int = 2;
      
      public static const FUNC_DAOMENG:int = 3;
      
      public static const FUNC_JINJI:int = 4;
      
      public static const FUNC_MENGJING:int = 5;
      
      public static const FUNC_DUIHUAN:int = 6;
      
      public static const PANEL_CITY:int = 1;
      
      public static const PANEL_ANNOUNCE:int = 2;
      
      public static const PANEL_EXCHAGNE:int = 3;
      
      public static const PANEL_SLEEP_BAG:int = 4;
      
      public static const PANEL_SLEEP_RECORD:int = 5;
      
      public static const PANEL_SLEEP_RESULT:int = 6;
      
      public static const PANEL_DREAMBATTLE:int = 7;
      
      public static const PANEL_TREASURE:int = 8;
      
      private static var NIGHTMARE_GROUP_ID:int = 132;
      
      private static var INCEPTION_GROUP_ID:int = 130;
      
      private var m_funcData:YechaData;
      
      private var m_funcDreamBattleData:YechaDreamBattleData;
      
      private var m_panelDic:Dictionary;
      
      private var m_needUpdateDic:Dictionary;
      
      private var m_outerNeedUpdateArr:Array = [];
      
      private var m_point:Point;
      
      public function YechaControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_funcData = new YechaData();
         m_funcDreamBattleData = new YechaDreamBattleData();
      }
      
      public static function getInstance() : YechaControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new YechaControl();
         return g_instance;
      }
      
      public function get funcData() : YechaData
      {
         return m_funcData;
      }
      
      public function set funcData(param1:YechaData) : void
      {
         m_funcData = param1;
      }
      
      public function get funcDreamBattleData() : YechaDreamBattleData
      {
         return m_funcDreamBattleData;
      }
      
      public function set funcDreamBattleData(param1:YechaDreamBattleData) : void
      {
         m_funcDreamBattleData = param1;
      }
      
      public function pushOuterUI(param1:int, param2:CommonSubUI) : void
      {
         if(m_needUpdateDic == null)
         {
            m_needUpdateDic = new Dictionary();
         }
         m_needUpdateDic[param1] = param2;
         if(m_outerNeedUpdateArr[param1] == 1)
         {
            param2.readyToUpdate();
            m_outerNeedUpdateArr[param1] == 0;
         }
      }
      
      public function updateOuterUI(param1:int) : void
      {
         if(m_needUpdateDic == null)
         {
            m_needUpdateDic = new Dictionary();
         }
         if(m_needUpdateDic[param1])
         {
            (m_needUpdateDic[param1] as CommonSubUI).readyToUpdate();
         }
         else
         {
            m_outerNeedUpdateArr[param1] = 1;
         }
      }
      
      public function updatePanel(param1:int) : void
      {
         getFuncPanel(param1).readyToUpdateWhenMainData();
      }
      
      public function getFuncPanel(param1:int) : CommonWindow
      {
         if(m_panelDic == null)
         {
            m_panelDic = new Dictionary();
         }
         if(m_panelDic[param1] == null)
         {
            switch(param1 - 1)
            {
               case 0:
                  m_panelDic[param1] = new YechaCityPanel();
                  break;
               case 1:
                  m_panelDic[param1] = new YechaAnnouncePanel();
                  break;
               case 2:
                  m_panelDic[param1] = new YechaExchangePanel();
                  break;
               case 3:
                  m_panelDic[param1] = new YechaDreamDeliver();
                  break;
               case 4:
                  m_panelDic[param1] = new YechaDreamRecord();
                  break;
               case 5:
                  m_panelDic[param1] = new YechaDreamResult();
                  break;
               case 6:
                  m_panelDic[param1] = new YechaDreamBattlePanel();
                  break;
               case 7:
                  m_panelDic[param1] = new YechaTreasurePanel();
            }
         }
         return m_panelDic[param1] as CommonWindow;
      }
      
      public function getDearmBagData() : YechaDreamBagData
      {
         var _loc1_:int = int(m_funcData.currentShowKingdomData.playerData.id);
         return m_funcData.getDreamBagDataByPid(_loc1_);
      }
      
      public function getNightBallNum() : int
      {
         return DataBackpackControl.getInstance().getCountBySubType(18109);
      }
      
      public function showFuncPanel(param1:int) : void
      {
         getFuncPanel(param1).show();
      }
      
      public function hideFuncPanel(param1:int) : void
      {
         getFuncPanel(param1).hide();
      }
      
      public function doWhenFuncClick(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         switch(param1 - 1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("不夜城探宝");
               showFuncPanel(8);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("醉生梦死");
               showFuncPanel(7);
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("盗梦空间");
               AdventureModel.getInstance().setGroupId(INCEPTION_GROUP_ID);
               AdventureMapContorl.ADVENTURE_MAP_TYPE = 4;
               RoomControl.getInstance().openHallPanel(1);
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("进击的梦魇");
               AdventureModel.getInstance().setGroupId(NIGHTMARE_GROUP_ID);
               AdventureMapContorl.ADVENTURE_MAP_TYPE = 4;
               RoomControl.getInstance().openHallPanel(1);
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("梦境战场");
               _loc4_ = [50,80,101];
               _loc5_ = 0;
               while(_loc5_ < _loc4_.length)
               {
                  _loc3_ = int(GameData.me.level);
                  if(_loc3_ < _loc4_[_loc5_])
                  {
                     _loc2_ = _loc5_ + 1;
                     break;
                  }
                  _loc5_++;
               }
               RoomControl.getInstance().openAllPkRoomListPanel(3,_loc2_);
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("夜明珠兑换");
               showFuncPanel(3);
         }
      }
      
      public function openExchagePanel() : void
      {
         YechaControl.getInstance().showFuncPanel(3);
      }
      
      public function openCachePanel() : void
      {
         var _loc1_:MovieClip = null;
         if(CacheData.getInstance().getCache("YECHA_ANNOUNCE") != 2)
         {
            _loc1_ = Global.g_ResourcesManager.getResForDisObj("NewInterface_Message_Yecha") as MovieClip;
            _loc1_.buttonMode = true;
            QuestionBtnControl.getInstance().pushDispObj(_loc1_,showAnnouncePanel,true);
            CacheData.getInstance().setCache("YECHA_ANNOUNCE",2);
         }
      }
      
      private function showAnnouncePanel() : void
      {
         if(staticCFG.currentFightArea != 0 || RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("夜叉王来袭，快去城池了解最新情况");
            return;
         }
         showFuncPanel(2);
      }
      
      public function checkDreamCanReward(param1:int) : int
      {
         var _loc2_:YechaDreamConfigDataItem = YechaDreamConfigData.getInstance().getItem(param1);
         if(m_funcData.killCount >= _loc2_.killCnt)
         {
            if(m_funcData.rewared.indexOf(param1) == -1)
            {
               return 0;
            }
            return 2;
         }
         return 1;
      }
      
      public function receiveScrachSoul(param1:int, param2:int) : void
      {
         switch(param1)
         {
            case 0:
               PromptControl.getInstance().debugText("成功探宝");
               (getFuncPanel(8) as YechaTreasurePanel).startToFly(param2);
               break;
            case 1:
               PromptControl.getInstance().debugText("剩余次数不够了");
               break;
            case 2:
               PromptControl.getInstance().debugText("头像数到最大值了");
         }
      }
      
      public function showMask(param1:Boolean) : void
      {
         (getFuncPanel(1) as YechaCityPanel).resetMask(param1);
      }
      
      public function savePoint(param1:Point) : void
      {
         m_point = param1;
      }
      
      public function receiveBagReward(param1:int) : void
      {
         var _loc3_:YechaDreamBagConfigItem = YechaDreamBagConfig.getInstance().getItem(param1);
         var _loc2_:PropBaseData = _loc3_.rewardVec[0];
         RewardBubbleControl.getInstance().addBubble(_loc2_.itemId,_loc2_.curHeapNum,m_point);
      }
   }
}

