package debuge.GMCommand.Control
{
   import animation.motion.MotionObjectPool;
   import animation.motion.ds.Vector2D;
   import cfg.Global;
   import cfg.ICommandModule;
   import cfg.staticCFG;
   import control.DelayManage;
   import control.TimeManage;
   import control.activity.ItanabataControl;
   import control.buff.BuffControl;
   import control.catchCat.CatchCatCheck;
   import control.compete.CompeteViewControl;
   import control.conquer.ConquerControl;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import debuge.DynamicCheckPanel;
   import debuge.GMCommand.data.CommandConfigDataItem;
   import debuge.GMCommand.ui.CommandForUs;
   import debuge.GMCommand.ui.CommandPanel;
   import debuge.newstoryediter.NewStoryEditerControl;
   import func.MieMieYear.MieMieYearControl;
   import func.WaterComeBack.WaterComeBackControl;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.protocal.GodCampSend;
   import func.catchAGhost.protocal.CatchGhostSend;
   import func.fishinginsongjiang.FishingInSongJiangControll;
   import func.horseactivity.HorseController;
   import func.pageflip.PageFlipController;
   import func.rechargeQuestion.RechargeQuestionModule;
   import func.rewardBubble.RewardBubbleControl;
   import func.shootGame.ShootGameControl;
   import func.sportGameThird.SportGameThirdControl;
   import func.tenguCity.TenguCityModule;
   import func.weddingSnow.WeddingSnowControl;
   import module.ModuleManager;
   import net.protocol.godSelected.Send;
   import net.protocol.godcatch.GodCatchSend;
   import net.protocol.goods.Send;
   import ui.godcatch.GodCatchControl;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import utils.CommonUtils;
   import utils.HashMap;
   
   public class CommandModule implements ICommandModule
   {
      
      private static var g_instance:CommandModule;
      
      public static const JIN:int = 2;
      
      public static const SHENG:int = 1;
      
      public static const XUAN:int = 4;
      
      public static const HUA:int = 3;
      
      private var m_panel:CommandPanel;
      
      private var m_btnHashMap:HashMap;
      
      private var m_ownersArr:Array = [];
      
      private var m_clientsPanel:CommandForUs;
      
      private var m_dynamicPanel:DynamicCheckPanel;
      
      private var m_vec:Vector2D;
      
      private var m_6count:int = 0;
      
      private var debugMode:Boolean = false;
      
      public function CommandModule()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initParam();
      }
      
      public static function getInstance() : CommandModule
      {
         if(!g_instance)
         {
            g_instance = new CommandModule();
            Global.g_commandModule = g_instance;
         }
         return g_instance;
      }
      
      private function initHashmapArr() : void
      {
         m_ownersArr.push([]);
         m_ownersArr.push([]);
         m_ownersArr.push([]);
         m_ownersArr.push([]);
      }
      
      public function getOwnerArr(param1:int) : Array
      {
         return m_ownersArr[param1 - 1] as Array;
      }
      
      private function initJin() : void
      {
         registerClientBtn("点击获取界面类",enableDebugMode,2);
         registerClientBtn("播放动画",WaterComeBackControl.getInstance().openPanel,2);
         registerClientBtn("测试动画",testStoryWithAnimation,2);
         registerClientBtn("羊羊活动",testNewPanel,2);
         registerClientBtn("草泥马",testNewPanel1,2);
         registerClientBtn("secondNewPanel",testQili,2);
         registerClientBtn("烽火赤壁",testFenghuo);
      }
      
      private function testNewPanel1() : void
      {
         HorseController.getInstance().openHorsePanel();
      }
      
      private function testFenghuo() : void
      {
         SportGameThirdControl.getInstance().openPanel(8);
      }
      
      private function testErrorRate() : void
      {
         var _loc1_:int = 102;
      }
      
      private function testQili() : void
      {
         CompeteViewControl.getInstance().showCompete3v3Evaluate();
      }
      
      private function testDragonGame() : void
      {
         WeddingSnowControl.getInstance().openPanel(6);
      }
      
      public function openDynamicCheckPanel() : void
      {
         if(!m_dynamicPanel)
         {
            m_dynamicPanel = new DynamicCheckPanel();
         }
         m_dynamicPanel.show();
      }
      
      private function testNewPanel() : void
      {
         MieMieYearControl.getInstance().openPanel(1);
      }
      
      private function testProtocal() : void
      {
      }
      
      private function testYechaExchange() : void
      {
      }
      
      private function testYecha() : void
      {
      }
      
      private function testStoryWithAnimation() : void
      {
         NewStoryModule.getInstance().showStoryWithAnimation([500038,5000381,5000382,5000383],"KingdomStuff","KingdomStuff_Animation_Mc",null);
      }
      
      private function showTenguCity() : void
      {
         TenguCityModule.getInstance().openTenguCityPanel();
      }
      
      private function requestBuy() : void
      {
         GodCampSend.request_buy_barracks_icon(3);
      }
      
      private function requestSave() : void
      {
         var _loc1_:Array = [0,1,11,21,31];
         GodCampSend.request_set_barracks_icon(_loc1_);
      }
      
      private function showGoldBubble() : void
      {
         RewardBubbleControl.getInstance().addBubbleOneByOne(3,50);
      }
      
      private function shootGamePanel() : void
      {
         ShootGameControl.getInstance().openPanel(2);
      }
      
      private function searchGodCampPanel() : void
      {
         GodCampControl.getInstance().openGodCampPanel("Search");
      }
      
      private function createGodCampPanel() : void
      {
         GodCampControl.getInstance().openGodCampPanel("Create");
      }
      
      private function testInsertOrder() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc2_ = 5;
         while(_loc2_ >= 0)
         {
            CommonUtils.insertBySequence(_loc1_,_loc2_,"this");
            _loc2_--;
         }
      }
      
      private function testSprite() : void
      {
         staticCFG.GOLDEN_FINGER = true;
         TimeManage.getInstance().add(10000,tryGetSprite);
      }
      
      private function tryGetSprite() : void
      {
         if(GodCatchControl.instance.getPowerNum() > 0)
         {
            GodCatchSend.requestEnterCatch(10048,2);
         }
      }
      
      private function testSword() : void
      {
      }
      
      private function testConquer() : void
      {
         ConquerControl.getInstance().openPanel(false,true,3);
      }
      
      private function testPoolRecycle() : void
      {
         MotionObjectPool.recycleObject(m_vec);
      }
      
      private function testPool() : void
      {
         m_vec = MotionObjectPool.getObject(Vector2D);
      }
      
      private function enterArea() : void
      {
         CatchGhostSend.request_catch_ghost_enter_area(1);
      }
      
      private function buffTest() : void
      {
         BuffControl.getInstance().addBuff(12151,GameData.g_id,0,0,36000);
      }
      
      private function initSheng() : void
      {
         registerClientBtn("剧情编辑器",NewStoryEditerControl.getInstance().openAnimationEditer,1);
         registerClientBtn("翻页效果",PageFlipController.instance.onOpenBook,1);
         registerClientBtn("美食",FishingInSongJiangControll.instance.showFoodTemptation,1);
      }
      
      private function onOpenTanabata() : void
      {
         var _loc1_:ItanabataControl = ModuleManager.getInstance().getModule(ItanabataControl) as ItanabataControl;
         _loc1_.openDrums();
      }
      
      private function onOpenExchange() : void
      {
         var _loc1_:ItanabataControl = ModuleManager.getInstance().getModule(ItanabataControl) as ItanabataControl;
         _loc1_.openExchange();
      }
      
      private function initXuan() : void
      {
         registerClientBtn("请求器灵背包",net.protocol.godSelected.Send.requestWeaponGhostBag,4);
         registerClientBtn("请求所有背包",net.protocol.goods.Send.requestGoodsInfo,4);
         registerClientBtn("开启所有",AdventureModel.getInstance().testForOpenAll,4);
      }
      
      private function initHua() : void
      {
         registerClientBtn("关闭debugText",PromptControl.getInstance().changeShowStatus,3);
         registerClientBtn("首充调查",RechargeQuestionModule.getInstance().openPanel,3);
         registerClientBtn("内存校验",CatchCatCheck.getInstance().checkData,3);
         registerClientBtn("ACT_Body校验",CatchCatCheck.getInstance().checkActBodyInside,3);
         registerClientBtn("Skill校验",CatchCatCheck.getInstance().checkSkillInside,3);
         registerClientBtn("ShootSkill校验",CatchCatCheck.getInstance().checkShootSkillInside,3);
      }
      
      private function testForHua() : void
      {
         net.protocol.goods.Send.requestGoodsInfo();
      }
      
      private function initRegisterClientBtn() : void
      {
      }
      
      private function registerClientBtn(param1:String, param2:Function, param3:int = 2) : void
      {
         (m_ownersArr[param3 - 1] as Array).push({
            "btnName":param1,
            "callback":param2
         });
      }
      
      private function initParam() : void
      {
         m_panel = new CommandPanel();
         initHashmapArr();
         initRegisterClientBtn();
         m_clientsPanel = new CommandForUs();
      }
      
      public function openCommandPanel() : void
      {
         m_6count = m_6count + 1;
         DelayManage.getInstance().doDelay(1000,listen6);
         if(m_6count >= 2)
         {
            m_panel.hide();
            openClientsPanel();
            return;
         }
         if(m_panel)
         {
            m_panel.show();
         }
         else
         {
            PromptControl.getInstance().debugText("面板未初始化");
         }
      }
      
      private function listen6() : void
      {
         m_6count = m_6count - 1;
      }
      
      public function setInputText(param1:String) : void
      {
         m_panel.setInputText(param1);
      }
      
      public function setOutputText(param1:String) : void
      {
         m_panel.setOutputText(param1);
      }
      
      public function updateCommandItems(param1:Vector.<CommandConfigDataItem>) : void
      {
         m_panel.showVec = param1;
         m_panel.updatePage();
      }
      
      public function setTypeText(param1:String) : void
      {
         m_panel.curType = param1;
      }
      
      public function openClientsPanel(param1:int = 2) : void
      {
         m_clientsPanel.commandOwner = param1;
         m_clientsPanel.show();
      }
      
      public function closePanel() : void
      {
         m_clientsPanel.hide();
      }
      
      private function enableDebugMode(param1:Boolean = true) : void
      {
         debugMode = param1;
      }
      
      public function checkIsDebugModeOpen() : Boolean
      {
         return debugMode;
      }
   }
}

