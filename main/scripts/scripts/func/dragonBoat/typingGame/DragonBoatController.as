package func.dragonBoat.typingGame
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.room.PK2SwitchServerControl;
   import data.GameData;
   import data.ServerList;
   import func.mission.MissionModule;
   import net.protocol.dragonboat.DragonBoatCallback;
   import net.protocol.dragonboat.DragonBoatSend;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class DragonBoatController implements ITween
   {
      
      private static var m_instance:DragonBoatController;
      
      public static var MAX_COUNT:int = 3;
      
      public const HIT_POSITION:int = 320;
      
      public const HIT_ADD_FEVER:int = 26;
      
      public const ALL_s:int = 3000;
      
      public const ALL_Screen:int = 800;
      
      public const MY_POSITION:int = 530;
      
      public const FEVER_TIME:int = 9000;
      
      public var raceMemberList:Array = [];
      
      public var myRaceIndex:int = 0;
      
      public var isComplete:Boolean = false;
      
      public var myRank:int = 0;
      
      public var clickStartMatch:Boolean;
      
      public var isMatchSuccess:Boolean;
      
      private var m_startPanel:DragonBoatStartPanel;
      
      private var m_dragonBoatGame:DragonBoatGame;
      
      private var m_lastTime:int;
      
      private var m_rewardState:int;
      
      private var m_startTime:int;
      
      private var m_endTime:int;
      
      private var m_count:int;
      
      private var m_xmlTask:Object;
      
      private var m_iTotalTime:int;
      
      private var m_iPerfect:int;
      
      private var m_strPerfect:String;
      
      private var m_arrBoatsData:Array = [0,0,0,0];
      
      private var m_arrBoatsDataStr:Array = [];
      
      private var m_iTime:int;
      
      private var m_iFEVERNum:int;
      
      private var m_speed1:int = 10;
      
      private var m_speed2:int = 15;
      
      private var m_speed3:int = 30;
      
      private var m_notHitNum:int;
      
      private var m_HitNum:int;
      
      private var m_culPositionTime:int;
      
      private var m_boatName:Array = ["夏候惇","夏候渊",GameData.me.name,GameData.me.name];
      
      private var m_dragonBoatState:int;
      
      private var m_iUserTime:int;
      
      private var m_isDragonBoatSwitchServer:Boolean;
      
      private var m_matching:Boolean;
      
      public function DragonBoatController()
      {
         super();
         m_xmlTask = Global.g_ResourcesManager.getResXMLObject("propDragonBoat");
         TweenControl.getInstance().addTween(this);
      }
      
      public static function get instance() : DragonBoatController
      {
         if(m_instance == null)
         {
            DragonBoatCallback.initRegesters();
            m_instance = new DragonBoatController();
         }
         return m_instance;
      }
      
      public function onOpenStartPanel() : void
      {
         isMatchSuccess = false;
         if(m_startPanel == null)
         {
            m_startPanel = new DragonBoatStartPanel();
         }
         if(!m_startPanel.isPopUp)
         {
            MissionModule.getInstance().openOrCloseTaskList(false);
            m_startPanel.show();
         }
         DragonBoatSend.requestDragonBoatInfo();
      }
      
      public function onCloseStartPanel() : void
      {
      }
      
      public function get iIndex() : int
      {
         if(m_lastTime > 0)
         {
            return 1;
         }
         return 0;
      }
      
      public function isInStartTime() : Boolean
      {
         var _loc1_:int = 0;
         if(m_startPanel)
         {
            _loc1_ = DateManage.getInstance().getTime().getTime() / 1000;
            if(_loc1_ >= m_startTime && _loc1_ <= m_endTime)
            {
               return true;
            }
         }
         return false;
      }
      
      public function showFinishBoat(param1:int) : void
      {
         if(m_dragonBoatGame)
         {
            m_dragonBoatGame.showFinishBoatX(param1);
         }
      }
      
      public function onOpenGame() : void
      {
         if(m_dragonBoatGame == null)
         {
            m_dragonBoatGame = new DragonBoatGame();
         }
         if(!m_dragonBoatGame.isPopUp)
         {
            clearData();
            m_dragonBoatGame.show();
         }
      }
      
      public function onCloseGame() : void
      {
         if(m_dragonBoatGame == null)
         {
            return;
         }
         if(m_dragonBoatGame.isPopUp)
         {
            m_dragonBoatGame.hide();
         }
      }
      
      private function clearData() : void
      {
         var _loc1_:int = 0;
         dragonBoatState = 0;
         m_iTotalTime = 0;
         m_iPerfect = 0;
         m_iTime = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_arrBoatsData[_loc1_] = 0;
            m_arrBoatsDataStr[_loc1_] = (0).toString();
            _loc1_++;
         }
         m_iFEVERNum = 0;
         m_notHitNum = 0;
         m_HitNum = 0;
         m_culPositionTime = 0;
         iPerfect = 0;
         iUserTime = 0;
      }
      
      public function setDragonBoatData(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         m_lastTime = param1;
         m_rewardState = param2;
         m_startTime = param3;
         m_endTime = param4;
         m_count = param5;
         if(m_startPanel)
         {
            m_startPanel.updateData();
            m_startPanel.showStart();
         }
      }
      
      public function canGetReward() : Boolean
      {
         return m_lastTime > 0 && m_rewardState > 0;
      }
      
      public function get lastTime() : int
      {
         return m_lastTime;
      }
      
      public function get rewardState() : int
      {
         return m_rewardState;
      }
      
      public function get count() : int
      {
         return this.m_count;
      }
      
      public function getRewardXMLByID(param1:int) : Object
      {
         var _loc3_:int = 0;
         for each(var _loc2_:Object in m_xmlTask)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_.Index);
               if(_loc3_ == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getRewardXMLStr(param1:int, param2:String) : String
      {
         var _loc3_:Object = getRewardXMLByID(param1);
         if(_loc3_ == null)
         {
            return "";
         }
         return _loc3_[param2];
      }
      
      public function openTime() : String
      {
         var _loc2_:String = getRewardXMLStr(1,"TimeLimit");
         var _loc1_:Array = _loc2_.split(/,/);
         return "开启时间 " + _loc1_[0] + ":" + _loc1_[1] + "-" + _loc1_[2] + ":" + _loc1_[3];
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         culTime(param1);
         culBoatPostion(param1);
         if(m_dragonBoatGame)
         {
            if(m_dragonBoatGame.isPopUp)
            {
               m_dragonBoatGame.refresh(param1);
            }
         }
         m_iTotalTime += param1;
         if(m_iTotalTime < 1000)
         {
            return;
         }
         m_iTotalTime = 0;
      }
      
      public function destroy() : void
      {
      }
      
      public function get iPerfect() : int
      {
         if(m_strPerfect != (m_iPerfect / 4399).toString())
         {
            m_iPerfect = Number(m_strPerfect) * 4399;
            PromptControl.getInstance().debugText("改你妹的内存啊");
         }
         return m_iPerfect;
      }
      
      public function set iPerfect(param1:int) : void
      {
         m_iPerfect = param1;
         m_strPerfect = (param1 / 4399).toString();
      }
      
      public function getiBoatsDataByIndex(param1:int) : Number
      {
         if(param1 == 4)
         {
            param1 = 3;
         }
         if(m_arrBoatsDataStr[param1] != (m_arrBoatsData[param1] / 4399).toString())
         {
            m_arrBoatsData[param1] = int(Number(m_arrBoatsDataStr[param1]) * 4399);
            PromptControl.getInstance().debugText("改你妹的内存啊");
         }
         return m_arrBoatsData[param1];
      }
      
      public function setiBoatsDataByIndex(param1:int, param2:int) : void
      {
         if(param2 == 4)
         {
            param2 = 3;
         }
         m_arrBoatsData[param2] = param1;
         m_arrBoatsDataStr[param2] = (param1 / 4399).toString();
      }
      
      public function get iTime() : int
      {
         return m_iTime;
      }
      
      public function set iTime(param1:int) : void
      {
         m_iTime = param1;
      }
      
      private function culTime(param1:int) : void
      {
         if(m_iTime < 0)
         {
            return;
         }
         m_iTime -= param1;
      }
      
      public function typeState() : int
      {
         if(m_iTime > 1050)
         {
            return 2;
         }
         if(m_iTime > 0)
         {
            return 1;
         }
         return 0;
      }
      
      public function get iFEVERNum() : int
      {
         return m_iFEVERNum;
      }
      
      public function set iFEVERNum(param1:int) : void
      {
         m_iFEVERNum = param1;
      }
      
      private function culBoatPostion(param1:int) : void
      {
         m_culPositionTime += param1;
         if(m_culPositionTime < 500)
         {
            return;
         }
         if(m_dragonBoatGame == null)
         {
            return;
         }
         if(!m_dragonBoatGame.isPopUp)
         {
            return;
         }
         var _loc2_:int = typeState();
         switch(_loc2_)
         {
            case 0:
               m_notHitNum = m_notHitNum + 1;
               onAddS(m_speed1,m_culPositionTime);
               break;
            case 1:
               m_HitNum = m_HitNum + 1;
               onAddS(m_speed2,m_culPositionTime);
               break;
            case 2:
               onAddS(m_speed3,m_culPositionTime);
         }
         m_culPositionTime = 0;
      }
      
      private function onAddS(param1:int, param2:int) : void
      {
         if(m_dragonBoatState != 1)
         {
            return;
         }
         var _loc5_:Number = param1 * param2 / 1000;
         var _loc3_:Number = getiBoatsDataByIndex(myRaceIndex);
         var _loc4_:Number = _loc3_ + _loc5_;
         setiBoatsDataByIndex(_loc4_,myRaceIndex);
      }
      
      public function endGame() : void
      {
         m_dragonBoatState = 2;
         if(m_dragonBoatGame)
         {
            m_dragonBoatGame.onShowEndMovie();
         }
      }
      
      public function getBoatNameBYIndex(param1:int) : String
      {
         if(param1 == 4)
         {
            param1 = 3;
         }
         return m_boatName[param1];
      }
      
      public function set dragonBoatState(param1:int) : void
      {
         m_dragonBoatState = param1;
      }
      
      public function get iUserTime() : int
      {
         return m_iUserTime;
      }
      
      public function set iUserTime(param1:int) : void
      {
         m_iUserTime = param1;
      }
      
      public function startGame() : void
      {
         if(!this.isInStartTime())
         {
            PromptControl.getInstance().autoDestroyText("活动开启时间为:18:00-21:00");
            return;
         }
         this.clickStartMatch = true;
         if(ServerList.lineId > 600)
         {
            sendMsgMatch();
         }
         else
         {
            isDragonBoatSwitchServer = true;
            PK2SwitchServerControl.getInstance().requestCalculate(0,3);
         }
      }
      
      public function sendMsgMatch() : void
      {
         m_isMoveToStopSwitchServer = false;
         if(this.clickStartMatch)
         {
            m_startPanel.startMatch();
         }
      }
      
      public function matchSuccess(param1:Boolean = false) : void
      {
         m_startPanel.matchSuccess(param1);
         isMatchSuccess = param1;
         if(param1)
         {
            m_startPanel.hide();
            this.onOpenGame();
            if(m_dragonBoatGame)
            {
               m_dragonBoatGame.initBoatInfo();
            }
         }
      }
      
      public function set matching(param1:Boolean) : void
      {
         m_matching = param1;
      }
      
      public function get matching() : Boolean
      {
         return m_matching;
      }
      
      public function set isDragonBoatSwitchServer(param1:Boolean) : void
      {
         m_isDragonBoatSwitchServer = param1;
      }
      
      public function get isDragonBoatSwitchServer() : Boolean
      {
         return m_isDragonBoatSwitchServer;
      }
      
      public function requestStartMatch() : void
      {
         this.isComplete = false;
         DragonBoatSend.requestMatch();
      }
      
      public function syncDragonBoat(param1:int) : void
      {
         if(m_dragonBoatGame)
         {
            m_dragonBoatGame.syncDragonBoatPosition(param1);
         }
      }
      
      public function showDragonBoatTimer() : void
      {
         if(m_dragonBoatGame)
         {
            m_dragonBoatGame.showTimer();
         }
      }
      
      public function showFinishMovie() : void
      {
         if(m_dragonBoatGame)
         {
            m_dragonBoatGame.onShowFinishMovie();
         }
      }
   }
}

