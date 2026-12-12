package control.pass
{
   import cfg.staticCFG;
   import control.map.MapSwitchControl;
   import control.pass.normalPass.NormalPassView;
   import control.pass.typeContainer.PassTypeContainer;
   import control.prompt.PromptWindowControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.IroleData;
   import data.map.MonsterInfo;
   import data.passData.PassData;
   import data.passData.PassFollowData;
   import flash.utils.getTimer;
   import func.changesoul.ChangeSoulControl;
   import net.protocol.adventure.Send;
   import net.protocol.pass.Send;
   import newFunc.beastWordMap.BeastWorldControl;
   import newFunc.qiHunPass.QiHunPassControl;
   import render.sceneEffect.DoubleHitEffect;
   import ui.mainUI.MainUIContorl;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class PassControl
   {
      
      private static var PACKAGE_STR:String = "control.pass.PassControl";
      
      private static var m_instance:PassControl;
      
      public var m_cachePassInfo:PassData;
      
      private var m_normalPassView:NormalPassView;
      
      private var m_commonAreaView:CommonAreaView;
      
      private var m_follow:PassFollowData;
      
      public var isSendNextPass:Boolean = false;
      
      private var m_isSuccess:Boolean = false;
      
      private var m_passTypeContainer:PassTypeContainer;
      
      private var m_slotId:int;
      
      private var m_hasShow:Boolean;
      
      private var m_infoMsg:PromptMsgInfo;
      
      public function PassControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         m_normalPassView = new NormalPassView();
         m_follow = new PassFollowData();
         m_passTypeContainer = new PassTypeContainer(m_follow);
      }
      
      public static function getInstance() : PassControl
      {
         if(m_instance == null)
         {
            m_instance = new PassControl();
         }
         return m_instance;
      }
      
      public function initType() : void
      {
         this.m_passTypeContainer.initType(this.m_cachePassInfo);
      }
      
      public function get isSuccess() : Boolean
      {
         return this.m_isSuccess;
      }
      
      public function set isSuccess(param1:Boolean) : void
      {
         this.m_isSuccess = param1;
         if(this.m_isSuccess)
         {
            this.m_passTypeContainer.actSpecialEvent(9,null);
            this.dealWithSpecialPass();
         }
      }
      
      public function monsterEnter() : void
      {
         if(this.m_normalPassView)
         {
            m_normalPassView.monsterEnter();
         }
      }
      
      public function dealWithSpecialPass() : void
      {
      }
      
      public function onSwitchMap() : void
      {
         var _loc1_:int = 0;
         if(staticCFG.currentFightArea == 0)
         {
            if(m_cachePassInfo)
            {
               this.m_cachePassInfo.startTime = 0;
               this.m_cachePassInfo.reliveCount = 0;
               this.m_cachePassInfo.activeElement = [];
               this.m_cachePassInfo.useItemList = [];
            }
            this.m_cachePassInfo = null;
         }
         else
         {
            if(this.m_cachePassInfo && m_cachePassInfo.isKingdomFightScene)
            {
               net.protocol.adventure.Send.requestAIStart();
            }
            if(staticCFG.currentFightArea == 10)
            {
               _loc1_ = DoubleHitEffect.getInstance().maxHitNum;
               net.protocol.pass.Send.sendHitNum(_loc1_);
            }
         }
         BeastWorldControl.getInstance().closeTip();
         this.m_normalPassView.onSwitchMap(null);
         if(!this.m_commonAreaView)
         {
            m_commonAreaView = new CommonAreaView();
            if(GameData.g_isClassicMode)
            {
               m_commonAreaView.x = 228;
               m_commonAreaView.y = 430;
            }
            else
            {
               m_commonAreaView.x = 857;
               m_commonAreaView.y = 5;
            }
         }
         if(GameData.g_isClassicMode)
         {
            showCommonAreaView(staticCFG.isCommonArea());
         }
         else
         {
            showCommonAreaView(staticCFG.isCommonArea() || Boolean(staticCFG.isHideScene()));
         }
      }
      
      public function showCommonAreaView(param1:Boolean) : void
      {
         if(this.m_commonAreaView)
         {
            if(param1)
            {
               if(!this.m_commonAreaView.parent)
               {
                  MainUIContorl.getInstance().addChildToMainUIView(this.m_commonAreaView);
               }
               this.m_commonAreaView.updateSceneInfo();
            }
            else if(this.m_commonAreaView.parent)
            {
               this.m_commonAreaView.parent.removeChild(this.m_commonAreaView);
            }
         }
      }
      
      public function updateCommonAreaView() : void
      {
         if(this.m_commonAreaView)
         {
            this.m_commonAreaView.hasGMInfo();
         }
      }
      
      public function setNextWave(param1:int, param2:int, param3:int, param4:int) : void
      {
         if(this.m_normalPassView)
         {
            if(this.m_cachePassInfo.id == 181852 || this.m_cachePassInfo.id == 182342 || QiHunPassControl.getInstance().isQiHunPassId(this.m_cachePassInfo.id))
            {
               return;
            }
            this.m_normalPassView.setNextWave(param1,param2,param3,param4);
         }
      }
      
      public function get follow() : PassFollowData
      {
         return this.m_follow;
      }
      
      public function addRoleDamage(param1:IroleData, param2:int) : void
      {
         this.m_follow.addPlayerDamage(param1,param2);
      }
      
      public function addRoleDamageDesperatePass(param1:IroleData, param2:int, param3:int) : void
      {
         this.m_follow.addPlayerDamageDesperatePass(param1,param2,param3);
      }
      
      public function cachePassId(param1:int) : void
      {
         if(param1 == 820001)
         {
            ChangeSoulControl.getInstance().isQuicklyOpen = true;
         }
         else
         {
            ChangeSoulControl.getInstance().isQuicklyOpen = false;
         }
         this.isSuccess = false;
         m_cachePassInfo = GameData.g_passKeyBox.getValue(param1) as PassData;
         this.m_follow.reset();
         if(m_cachePassInfo)
         {
            this.m_follow.initData(m_cachePassInfo);
            m_cachePassInfo.startTime = int(DateManage.getInstance().getTime().time / 1000);
         }
         this.initType();
         this.m_normalPassView.openFollow();
         var _loc2_:AdventureData = AdventureModel.getInstance().getDataById(param1);
         if(_loc2_ && _loc2_.isShowGuide > 0)
         {
            BeastWorldControl.getInstance().tipPanelPage = _loc2_.isShowGuide;
            BeastWorldControl.getInstance().openBeastTip();
            BeastWorldControl.getInstance().opentipPage();
         }
         if(staticCFG.currentFightArea != 0)
         {
            if(this.m_cachePassInfo && m_cachePassInfo.isKingdomFightScene)
            {
               net.protocol.adventure.Send.requestAIStart();
            }
         }
      }
      
      public function receiveEventParam(param1:Array) : void
      {
         this.m_cachePassInfo.receiveEventParam(param1);
         this.m_passTypeContainer.actSpecialEvent(8,null);
      }
      
      public function receivePassEvent(param1:int, param2:Array) : void
      {
         var _loc3_:int = 0;
         switch(param1)
         {
            case 0:
               _loc3_ = 5;
               MapSwitchControl.getInstance().createPassSendData(3);
               break;
            case 1:
               _loc3_ = 7;
               break;
            case 2:
               _loc3_ = 6;
         }
         this.m_passTypeContainer.actSpecialEvent(_loc3_,param2);
      }
      
      public function get cachePassData() : PassData
      {
         return m_cachePassInfo;
      }
      
      public function onMonsterDeath(param1:MonsterInfo) : void
      {
         if(this.m_passTypeContainer)
         {
            this.m_passTypeContainer.actSpecialEvent(0,[param1]);
         }
      }
      
      public function rewardInEmail() : void
      {
         if(this.m_infoMsg == null)
         {
            this.m_infoMsg = new PromptMsgInfo();
         }
         PromptWindowControl.getInstance().prompt(m_infoMsg);
      }
      
      public function get showBossArrow() : Boolean
      {
         if(this.m_normalPassView)
         {
            return m_normalPassView.showBossPoint;
         }
         return true;
      }
      
      public function receiveDelayEnterTime(param1:int) : void
      {
         var _loc2_:int = 0;
         if(m_follow)
         {
            _loc2_ = getTimer();
            if(_loc2_ - m_follow.enterTime > param1 * 1000)
            {
               m_follow.enterTime += param1 * 1000;
            }
            else
            {
               m_follow.enterTime = _loc2_;
            }
            PromptControl.getInstance().autoDestroyText("副本经历时间减少" + param1 + "秒");
         }
      }
   }
}

