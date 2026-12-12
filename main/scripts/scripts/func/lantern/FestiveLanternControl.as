package func.lantern
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import flash.geom.Point;
   import func.lantern.floatItem.FloatItemControl;
   import func.lantern.protocal.LanternCallback;
   import func.lantern.protocal.LanternSend;
   import func.lantern.ui.FestiveLanternGuessRiddle;
   import func.lantern.ui.FestiveLanternMake;
   import func.lantern.ui.FestiveLanternRiver;
   import func.lantern.ui.FestiveLanternSetRiddle;
   import func.rewardBubble.RewardBubbleControl;
   import func.testQuestion.SubTestQuestionData;
   import ui.PopUpControl;
   import ui.activity.PromptMsgCanCallBack;
   import utils.StringUtil;
   import utils.baseAnimation.AnimationFactory;
   import utils.baseAnimation.animation.AnimationItem;
   import utils.baseAnimation.flow.IFlow;
   
   public class FestiveLanternControl
   {
      
      public static const TYPE_LANTERN:int = 30089;
      
      public static const TYPE_CANDLE:int = 30090;
      
      public static const TYPE_REDPAPER:int = 30091;
      
      public static const TYPE_GLASSCOVER:int = 30092;
      
      public static const TYPE_MONEY:int = 30138;
      
      public static const TOTAL_TIMES:int = 10;
      
      private static var g_instance:FestiveLanternControl;
      
      private var m_infoArr:Array;
      
      private var m_curTimes:int;
      
      private var m_curQuestionId:int;
      
      private var m_curPlayerData:PlayerData;
      
      private var m_configList:Array;
      
      private var m_configDic:Array;
      
      private var m_panelRiver:FestiveLanternRiver;
      
      private var m_panelMake:FestiveLanternMake;
      
      private var m_panelSetRiddle:FestiveLanternSetRiddle;
      
      private var m_panelGuessRiddle:FestiveLanternGuessRiddle;
      
      public function FestiveLanternControl()
      {
         super();
         initData();
      }
      
      public static function getInstance() : FestiveLanternControl
      {
         if(!g_instance)
         {
            g_instance = new FestiveLanternControl();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         m_infoArr = [];
         LanternCallback.initRegesters();
         LanternSend.requestLanternData();
      }
      
      public function getPropCountByType(param1:int) : int
      {
         return int(m_infoArr[param1]);
      }
      
      public function getLanternCanMakeCount() : int
      {
         return Math.min(int(m_infoArr[30090]),int(int(m_infoArr[30091]) / 3),int(m_infoArr[30092]));
      }
      
      public function get curQuestionId() : int
      {
         return m_curQuestionId;
      }
      
      public function get curTimes() : int
      {
         return m_curTimes;
      }
      
      public function receiveLanternInfo(param1:Array, param2:int, param3:int) : void
      {
         m_infoArr = param1;
         m_curTimes = param3;
         this.updatePanelRiver();
         this.updatePanelMake();
      }
      
      public function requestLanternInfo() : Boolean
      {
         LanternSend.requestLanternData();
         return true;
      }
      
      public function receiveMakeLanternSuccess(param1:int) : void
      {
         var _loc3_:Array = null;
         var _loc2_:IFlow = null;
         while(param1-- > 0)
         {
            _loc3_ = [[new AnimationItem(6,[30090,1,200,1000,0],new Point(430,252),new Point(500,100)),new AnimationItem(6,[30091,1,0,1000,0],new Point(480,252),new Point(500,100)),new AnimationItem(6,[30091,1,200,900,0],new Point(480,252),new Point(500,100)),new AnimationItem(6,[30091,1,400,800,0],new Point(480,252),new Point(500,100)),new AnimationItem(6,[30092,1,200,1000,0],new Point(530,252),new Point(500,100))],[new AnimationItem(3,["NewInterface_BallDisappear_Mc"],new Point(512,112))],[new AnimationItem(4,[RewardBubbleControl.getInstance().addBubble,30089,1,0],new Point(512,112))]];
            _loc2_ = AnimationFactory.getAnimationByParam(_loc3_);
            _loc2_.start();
         }
      }
      
      public function requestMakeLantern(param1:int) : Boolean
      {
         LanternSend.requestMakeLanterns(param1);
         return true;
      }
      
      public function receiveSetLanternSuccess() : void
      {
         var _loc3_:String = "元宵花灯出题成功";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",3);
         _loc1_.tipContent = "点击花灯可以猜灯谜领取更多奖励哦。";
         var _loc2_:PropBaseData = GameData.g_propList.getProp(30093);
         _loc2_.curHeapNum = 10;
         _loc1_.pustProp(_loc2_);
         PromptWindowControl.getInstance().prompt(_loc1_);
         this.closePanelSetRiddle();
      }
      
      public function requestSetLantern(param1:int) : Boolean
      {
         LanternSend.requestFloatALantern(this.getRiddleIdByType(param1));
         return true;
      }
      
      public function receiveGetLantern(param1:int, param2:PlayerData) : void
      {
         m_curQuestionId = param1;
         m_curPlayerData = param2;
         this.openPanelGuessRiddle(param1,param2);
      }
      
      public function requestGetLantern() : Boolean
      {
         LanternSend.requestGetALantern();
         return true;
      }
      
      public function receiveAnswerRiddleRight() : void
      {
         var _loc3_:String = "恭喜你，答对了。";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",3);
         var _loc2_:PropBaseData = GameData.g_propList.getProp(30093);
         _loc2_.curHeapNum = 10;
         _loc1_.pustProp(_loc2_);
         PromptWindowControl.getInstance().prompt(_loc1_);
         this.closePanelGuessRiddle();
      }
      
      public function requestAnswerRiddle(param1:int) : Boolean
      {
         LanternSend.requestAnswerRiddleRes(param1);
         return true;
      }
      
      private function initConfigRiddle() : void
      {
         var _loc5_:SubTestQuestionData = null;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         m_configList = [];
         m_configDic = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propLanternRiddles");
         for each(var _loc3_:Object in _loc1_)
         {
            if(!(_loc3_ is String))
            {
               _loc5_ = new SubTestQuestionData();
               _loc2_ = StringUtil.extractStringToArray(_loc3_["AnswerDescription"]);
               for each(var _loc6_:String in _loc2_)
               {
                  _loc5_.m_answerVec.push(_loc6_);
               }
               _loc5_.m_questionDescStr = _loc3_["QuestionDescription"];
               _loc5_.m_questionId = _loc3_["TestId"];
               _loc4_ = int(_loc3_["QuestionType"]);
               if(!m_configList[_loc4_])
               {
                  m_configList[_loc4_] = [];
               }
               m_configList[_loc4_].push(_loc5_);
               m_configDic[_loc5_.m_questionId] = _loc5_;
            }
         }
      }
      
      public function getRiddleIdByType(param1:int) : int
      {
         if(!m_configList)
         {
            initConfigRiddle();
         }
         if(!m_configList[param1])
         {
            throw Error("花灯谜题配置类型不存在：" + param1);
         }
         var _loc2_:SubTestQuestionData = m_configList[param1][int(Math.random() * m_configList[param1].length)];
         if(_loc2_)
         {
            return _loc2_.m_questionId;
         }
         return 1;
      }
      
      public function getRiddleById(param1:int) : SubTestQuestionData
      {
         if(!m_configDic)
         {
            initConfigRiddle();
         }
         return m_configDic[param1];
      }
      
      public function openPanelRiver() : void
      {
         FloatItemControl.getInstance().goOnMoving();
         if(!m_panelRiver)
         {
            m_panelRiver = new FestiveLanternRiver();
         }
         if(!m_panelRiver.isPopUp)
         {
            m_panelRiver.show();
         }
      }
      
      public function updatePanelRiver() : void
      {
         if(m_panelRiver && m_panelRiver.isPopUp)
         {
            m_panelRiver.updatePanel();
         }
      }
      
      public function closePanelRiver() : void
      {
         if(m_panelRiver && m_panelRiver.isPopUp)
         {
            m_panelRiver.hide();
         }
      }
      
      public function openPanelMake() : void
      {
         if(!m_panelMake)
         {
            m_panelMake = new FestiveLanternMake();
         }
         if(!m_panelMake.isPopUp)
         {
            m_panelMake.show();
            PopUpControl.centerPopUp(m_panelMake);
         }
      }
      
      public function updatePanelMake() : void
      {
         if(m_panelMake && m_panelMake.isPopUp)
         {
            m_panelMake.updatePanel();
         }
      }
      
      public function closePanelMake() : void
      {
         if(m_panelMake && m_panelMake.isPopUp)
         {
            m_panelMake.hide();
         }
      }
      
      public function openPanelSetRiddle() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         if(this.getPropCountByType(30089) <= 0)
         {
            _loc2_ = "小武将，你现在没有花灯哦~";
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",3,this.openPanelMake);
            _loc1_.yesLabel = "马上制作";
            PromptWindowControl.getInstance().prompt(_loc1_);
            FloatItemControl.getInstance().goOnMoving();
            return;
         }
         if(!m_panelSetRiddle)
         {
            m_panelSetRiddle = new FestiveLanternSetRiddle();
         }
         if(!m_panelSetRiddle.isPopUp)
         {
            m_panelSetRiddle.show();
            PopUpControl.centerPopUp(m_panelSetRiddle);
         }
      }
      
      public function closePanelSetRiddle() : void
      {
         if(m_panelSetRiddle && m_panelSetRiddle.isPopUp)
         {
            m_panelSetRiddle.hide();
         }
      }
      
      public function openPanelGuessRiddle(param1:int, param2:PlayerData) : void
      {
         if(!m_panelGuessRiddle)
         {
            m_panelGuessRiddle = new FestiveLanternGuessRiddle();
         }
         m_panelGuessRiddle.show();
         PopUpControl.centerPopUp(m_panelGuessRiddle);
         m_panelGuessRiddle.openInit(param2,param1);
      }
      
      public function closePanelGuessRiddle() : void
      {
         if(m_panelGuessRiddle && m_panelGuessRiddle.isPopUp)
         {
            m_panelGuessRiddle.hide();
         }
      }
      
      public function closePanelAll() : void
      {
         this.closePanelRiver();
         this.closePanelMake();
         this.closePanelSetRiddle();
         this.closePanelGuessRiddle();
      }
   }
}

