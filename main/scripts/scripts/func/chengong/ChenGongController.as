package func.chengong
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.newTask.NewSubTaskData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.skill.SkillData;
   import flash.display.Sprite;
   import func.delayMsg.DelayMsgControl;
   import net.protocol.chengong.ChenGongSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import uiComponent.grid.F_absGrid;
   import utils.DateManage;
   
   public class ChenGongController implements ITween
   {
      
      private static var m_instance:ChenGongController;
      
      private var m_taskXML:Object;
      
      private var m_xmlAlpaca:Object;
      
      private var m_mcPanel:ChenGongPanel;
      
      private var m_nowTask:NewSubTaskData;
      
      private var m_iCurSeletedBattleIndex:int = 1;
      
      private var m_arrSkillId:Array = [];
      
      private var m_arrBattleId:Array = [];
      
      private var m_playAllTime:int;
      
      private var m_iStarNum:int;
      
      private var m_arrBattle:Array = [];
      
      private var m_arrBattleReward:Array = [];
      
      private var m_gameTime:int;
      
      private var m_cdTime:int;
      
      private var m_iIsGetEndReward:int;
      
      private var m_igetChenGongState:int;
      
      private var m_arrTaskData:Array = [];
      
      private var m_mcMain:Sprite;
      
      private var m_mcNewView:ChenGongView;
      
      private var m_arrPro:Array = [15,30,45,65,80,100];
      
      private var m_arrSkillNeedNum:Array = [];
      
      public function ChenGongController()
      {
         super();
         m_taskXML = Global.g_ResourcesManager.getResXMLObject("propChenGongTask");
         m_xmlAlpaca = Global.g_ResourcesManager.getResXMLObject("propAlpacaReward");
         initData();
      }
      
      public static function get instance() : ChenGongController
      {
         if(m_instance == null)
         {
            m_instance = new ChenGongController();
         }
         return m_instance;
      }
      
      public function onOpenPanel() : void
      {
         if(m_mcPanel == null)
         {
            m_mcPanel = new ChenGongPanel();
         }
         if(!m_mcPanel.isPopUp)
         {
            m_mcPanel.show();
         }
         ChenGongSend.requestHorsetData();
      }
      
      public function onClosePanel() : void
      {
         if(m_mcPanel == null)
         {
            return;
         }
         m_mcPanel.hide();
      }
      
      public function gotoSec() : void
      {
         if(m_mcPanel == null)
         {
            return;
         }
         m_mcPanel.goToSec();
         NewStoryModule.getInstance().onPlayStoryMovie("ChenGongFail",onGetEndReward,true,0,0,0);
      }
      
      public function onUpdateIndex(param1:int) : void
      {
         if(m_mcPanel == null)
         {
            return;
         }
         m_mcPanel.refresh(param1);
      }
      
      public function onCloseBattleChoose() : void
      {
         if(m_mcPanel == null)
         {
            return;
         }
         m_mcPanel.onCloseBattleChoose();
      }
      
      public function get nowTask() : NewSubTaskData
      {
         return m_nowTask;
      }
      
      public function set nowTask(param1:NewSubTaskData) : void
      {
         m_nowTask = param1;
      }
      
      public function get iCurSeletedBattleIndex() : int
      {
         return m_iCurSeletedBattleIndex;
      }
      
      public function set iCurSeletedBattleIndex(param1:int) : void
      {
         if(m_iCurSeletedBattleIndex == param1)
         {
            return;
         }
         m_iCurSeletedBattleIndex = param1;
         this.onUpdateIndex(2);
      }
      
      public function getXMLByIndex(param1:int) : Object
      {
         var _loc3_:int = 0;
         for each(var _loc2_:Object in m_taskXML)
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
      
      public function getXMLStr(param1:int, param2:String) : String
      {
         var _loc3_:Object = getXMLByIndex(param1);
         if(_loc3_ == null)
         {
            return "";
         }
         return _loc3_[param2];
      }
      
      public function getAlpacaXMLByIndex(param1:int) : Object
      {
         var _loc3_:int = 0;
         for each(var _loc2_:Object in m_xmlAlpaca)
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
      
      public function getAlpacaXMLStr(param1:int, param2:String) : String
      {
         var _loc3_:Object = getAlpacaXMLByIndex(param1);
         if(_loc3_ == null)
         {
            return "";
         }
         return _loc3_[param2];
      }
      
      private function initData() : void
      {
         ChenGongSend.requestHorsetData();
         var _loc2_:String = getAlpacaXMLStr(1,"SkillID");
         m_arrSkillId = _loc2_.split(/,/);
         var _loc3_:String = getAlpacaXMLStr(1,"PassIDArr");
         m_arrBattleId = _loc3_.split(/,/);
         var _loc1_:Array = getAlpacaXMLStr(1,"CdRule").split(/,/);
         m_playAllTime = _loc1_.length;
         TweenControl.getInstance().addTween(this);
      }
      
      public function getSkillIdByIndex(param1:int) : int
      {
         return m_arrSkillId[param1];
      }
      
      public function getBattleIdByIndex(param1:int) : int
      {
         return m_arrBattleId[param1];
      }
      
      public function getLightningNumByIndex(param1:int) : int
      {
         var _loc3_:int = getSkillIdByIndex(param1);
         var _loc2_:SkillData = GameData.g_skillAll.getSkill(_loc3_);
         var _loc4_:Array = _loc2_.learnItem.needExp;
         if(_loc4_ && _loc4_.length >= 2)
         {
            return int(_loc4_[1]);
         }
         return 0;
      }
      
      public function updateRewardList(param1:int, param2:Vector.<F_absGrid>) : void
      {
         var _loc5_:int = 0;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc7_:PropBaseData = null;
         var _loc6_:int = int(param2.length);
         _loc5_ = 0;
         while(_loc5_ < _loc6_)
         {
            _loc3_ = this.getAlpacaXMLStr(param1,"RewardList");
            _loc4_ = _loc3_.split(/,/);
            _loc7_ = GameData.g_propList.getProp(int(_loc4_[0]));
            _loc7_.curHeapNum = int(_loc4_[1]);
            param2[_loc5_].addOrUpdateIcon(_loc7_);
            _loc5_++;
         }
      }
      
      public function getCurBattleId() : int
      {
         return int(getAlpacaXMLStr(m_iCurSeletedBattleIndex,"PassId"));
      }
      
      public function get iStarNum() : int
      {
         return m_iStarNum;
      }
      
      public function get iIsGetEndReward() : int
      {
         return m_iIsGetEndReward;
      }
      
      public function set iIsGetEndReward(param1:int) : void
      {
         m_iIsGetEndReward = param1;
      }
      
      public function setHorseData(param1:int, param2:Array, param3:Array, param4:int, param5:int, param6:int) : void
      {
         var _loc7_:int = ChenGongController.instance.getLightningNumByIndex(5);
         if(m_iStarNum > 0 && m_iStarNum < _loc7_ && param1 >= _loc7_)
         {
            showEndMovie();
         }
         m_iStarNum = param1;
         m_arrBattle = param2;
         m_arrBattleReward = param3;
         m_gameTime = param4;
         m_cdTime = param5;
         m_iIsGetEndReward = param6;
         this.onUpdateIndex(2);
      }
      
      public function getBattleRewardBtnState(param1:int) : int
      {
         for each(var _loc2_:Array in m_arrBattleReward)
         {
            if(_loc2_[0] == param1)
            {
               return _loc2_[1];
            }
         }
         return 0;
      }
      
      public function get igetChenGongState() : int
      {
         return m_igetChenGongState;
      }
      
      public function get arrTaskData() : Array
      {
         return m_arrTaskData;
      }
      
      public function setChangeChenGongData(param1:int, param2:Array) : void
      {
         m_igetChenGongState = param1;
         m_arrTaskData = param2;
         this.onUpdateIndex(1);
         isShowPanel();
      }
      
      private function isShowPanel() : void
      {
         for each(var _loc1_:Array in m_arrTaskData)
         {
            if(_loc1_[1] == 1 && _loc1_[3] == 0)
            {
               DelayMsgControl.getInstance().pushOutSceneDelayCallBack(onOpenPanel);
               return;
            }
         }
      }
      
      public function isCanOpenTagSec() : Boolean
      {
         if(ChenGongController.instance.igetChenGongState == 1)
         {
            return true;
         }
         var _loc1_:Array = GameData.g_goodsList.getAllItemsByItemId(10083);
         if(_loc1_.length > 0)
         {
            for each(var _loc2_:PropFitData in _loc1_)
            {
               if(_loc2_.soulBallQuality == 98)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function isCanLevelUp(param1:int) : Boolean
      {
         if(param1 <= m_iStarNum)
         {
            return true;
         }
         if(m_mcPanel && m_mcPanel.isPopUp)
         {
            this.onClosePanel();
         }
         else
         {
            this.onOpenPanel();
         }
         PromptControl.getInstance().autoDestroyTextAtMousePosition("闪电不足,不能学习");
         return false;
      }
      
      public function isLeftEnterPassTime() : int
      {
         return m_playAllTime - m_gameTime;
      }
      
      public function CDTimeEnterPass() : int
      {
         if(m_cdTime <= 0)
         {
            return 0;
         }
         var _loc1_:int = DateManage.getInstance().getPassedMinSecByTime(m_cdTime * 1000) / 1000;
         return -_loc1_;
      }
      
      public function isColleteAll() : Boolean
      {
         var _loc1_:int = ChenGongController.instance.getLightningNumByIndex(5);
         if(_loc1_ <= m_iStarNum)
         {
            return true;
         }
         return false;
      }
      
      public function updateMianView() : void
      {
         if(m_mcMain == null)
         {
            return;
         }
         if(m_mcNewView == null)
         {
            m_mcNewView = new ChenGongView();
            m_mcNewView.show();
         }
         if(m_mcNewView.getMianView())
         {
            m_mcMain.addChildAt(m_mcNewView.getMianView(),1);
         }
      }
      
      public function initMianView(param1:Sprite) : void
      {
         m_mcMain = param1;
         updateMianView();
      }
      
      public function showEndMovie() : void
      {
         NewStoryModule.getInstance().onPlayStoryMovie("ChenGongSucc",null,true,0,0,0);
      }
      
      private function onGetEndReward(param1:String) : void
      {
         if(m_iIsGetEndReward == 0)
         {
            ChenGongSend.requestGetChenGongEndReward();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(m_mcPanel == null)
         {
            return;
         }
         m_mcPanel.refreshPage2Btn(param1);
      }
      
      public function destroy() : void
      {
      }
      
      public function onShowGeteFinalReward() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         _loc2_ = "领取到【残破的剑柄】，可到装扮屋查看";
         _loc1_ = new PromptMsgCanCallBack(_loc2_,"提示",1);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      public function get arrSkillNeedNum() : Array
      {
         return m_arrSkillNeedNum;
      }
      
      public function getProgress() : int
      {
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         for each(var _loc4_:int in m_arrSkillNeedNum)
         {
            _loc1_++;
            if(_loc4_ >= m_iStarNum)
            {
               break;
            }
         }
         var _loc3_:int = int(m_arrSkillNeedNum[5]);
         if(_loc1_ > 0)
         {
            _loc5_ = int(m_arrPro[_loc1_ - 1]);
            _loc2_ = int(m_arrSkillNeedNum[_loc1_ - 1]);
         }
         if(_loc1_ == 6)
         {
            _loc6_ = _loc5_ / 100 * _loc3_;
         }
         else
         {
            _loc6_ = _loc5_ / 100 * _loc3_ + (m_arrPro[_loc1_] - _loc5_) / 100 * _loc3_ / (m_arrSkillNeedNum[_loc1_] - _loc2_) * (m_iStarNum - _loc2_);
         }
         return _loc6_;
      }
      
      public function test() : void
      {
         ChenGongSend.requestHorsetData();
      }
   }
}

