package newFunc.thousandTower
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.utils.Dictionary;
   import func.mission.MissionModule;
   import ui.PopUpControl;
   import ui.loading.FightLoadingControl;
   import utils.StringUtil;
   
   public class ThousandTowerControl implements ITween
   {
      
      private static var m_instance:ThousandTowerControl;
      
      private var towerXmlDic:Dictionary;
      
      public var currStage:int = 1;
      
      public var currLayer:int = 1;
      
      public var passReward:int = 0;
      
      public var myRank:int = 0;
      
      public var endTime:int = 0;
      
      private var maxLayer:int = 0;
      
      private var m_startIndex:int = 0;
      
      private var m_endIndex:int = 0;
      
      public var clickSlotId:int;
      
      public var isCurrLayer:int;
      
      private var m_deltaTime:int = 0;
      
      private var m_towerPanel:ThousandTowerPanel;
      
      private var m_classPanel:SoulWeaponClassPanel;
      
      private var m_rankPanel:ThousandTowerRankPanel;
      
      public function ThousandTowerControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : ThousandTowerControl
      {
         if(!m_instance)
         {
            m_instance = new ThousandTowerControl();
         }
         return m_instance;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function initThousandTowerData() : void
      {
         var _loc3_:Array = null;
         var _loc4_:Object = Global.g_ResourcesManager.getResXMLObject("propTowerScenes");
         this.towerXmlDic = new Dictionary();
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propTowerTimeLine");
         for each(var _loc1_:Object in _loc2_)
         {
            if(_loc1_ && !(_loc1_ is String))
            {
               if(this.currStage == int(_loc1_["PeriodId"]))
               {
                  this.endTime = int(_loc1_["EndTime"]);
                  _loc3_ = StringUtil.extractStringToIntArray(_loc1_["SceneIndex"]);
                  this.m_startIndex = _loc3_[0];
                  this.m_endIndex = _loc3_[1];
                  break;
               }
            }
         }
         for each(var _loc5_:Object in _loc4_)
         {
            if(_loc5_ && !(_loc5_ is String))
            {
               _loc6_ = int(_loc5_["ID"]);
               if(_loc6_ >= this.m_startIndex && _loc6_ <= this.m_endIndex)
               {
                  _loc7_ = int(_loc5_["Layer"]);
                  this.towerXmlDic[_loc7_] = _loc5_;
                  if(_loc7_ > this.maxLayer)
                  {
                     this.maxLayer = _loc7_;
                  }
               }
            }
         }
      }
      
      public function getThousandTowerData(param1:int = 0) : Object
      {
         if(param1 == 0)
         {
            param1 = this.currLayer;
         }
         return this.towerXmlDic[param1];
      }
      
      public function openThousandTower() : void
      {
         if(!this.towerXmlDic)
         {
            this.initThousandTowerData();
         }
         if(!m_towerPanel)
         {
            m_towerPanel = new ThousandTowerPanel();
         }
         if(!this.m_towerPanel.isPopUp)
         {
            this.m_towerPanel.show();
         }
         ThousandTowerSend.requestThousandTowerData();
         MissionModule.getInstance().hideMissionListPanel();
      }
      
      public function updateThousandTowerPanel() : void
      {
         if(this.m_towerPanel && this.m_towerPanel.isPopUp)
         {
            this.m_towerPanel.updatePanel();
         }
      }
      
      public function updateSoulList() : void
      {
         if(this.m_towerPanel && this.m_towerPanel.isPopUp)
         {
            this.m_towerPanel.updateSoul();
         }
      }
      
      public function requestEnterLayer() : void
      {
         FightLoadingControl.getInstance().type = 1;
         FightLoadingControl.getInstance().start(onLoadingFightResCompleted);
      }
      
      private function onLoadingFightResCompleted() : void
      {
         ThousandTowerSend.requestEnterThousandTower();
      }
      
      public function showThousandTowerPanel(param1:Boolean) : void
      {
         if(this.m_towerPanel && this.m_towerPanel.isPopUp)
         {
            this.m_towerPanel.visible = param1;
            if(param1)
            {
               PopUpControl.showMask();
            }
            else
            {
               PopUpControl.hideMask();
            }
         }
      }
      
      public function openSoulClassPanel(param1:int) : void
      {
         clickSlotId = param1;
         if(!m_classPanel)
         {
            m_classPanel = new SoulWeaponClassPanel();
         }
         if(!this.m_classPanel.isPopUp)
         {
            this.m_classPanel.show();
         }
      }
      
      public function closeSoulClassPanel() : void
      {
         if(this.m_classPanel && this.m_classPanel.isPopUp)
         {
            this.m_classPanel.hide();
         }
      }
      
      public function refresh(param1:int) : void
      {
         m_deltaTime += param1;
         if(m_deltaTime >= 1000)
         {
            if(this.m_towerPanel && this.m_towerPanel.isPopUp)
            {
               this.m_towerPanel.refreshTime();
            }
         }
      }
      
      public function openThousandTowerRankPanel() : void
      {
         if(!this.m_rankPanel)
         {
            this.m_rankPanel = new ThousandTowerRankPanel();
         }
         if(!this.m_rankPanel.isPopUp)
         {
            this.m_rankPanel.show();
         }
         ThousandTowerSend.requestThousandTowerRankData();
      }
      
      public function updateRankData(param1:Array) : void
      {
         if(this.m_rankPanel && this.m_rankPanel.isPopUp)
         {
            this.m_rankPanel.refresh(param1);
         }
      }
      
      public function checkThousandTowerIsPop() : Boolean
      {
         return this.m_towerPanel && this.m_towerPanel.isPopUp;
      }
      
      public function checkSoulShowUp(param1:int) : Boolean
      {
         var _loc3_:SoulSlotData = null;
         var _loc2_:SoulSlotXmlData = null;
         if(this.checkThousandTowerIsPop())
         {
            _loc3_ = SoulModel.getInstance().getSoul(param1);
            if(_loc3_)
            {
               _loc2_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc3_.ball.itemId);
               if(_loc2_)
               {
                  return this.checkIsUp(_loc2_);
               }
            }
         }
         return false;
      }
      
      public function checkIsUp(param1:SoulSlotXmlData) : Boolean
      {
         var _loc3_:Object = this.getThousandTowerData();
         var _loc2_:Array = StringUtil.extractStringToArrayArr(_loc3_["NationAddAttr"]);
         if(this.checkIsAdd(_loc2_,param1.country))
         {
            return true;
         }
         _loc2_ = StringUtil.extractStringToArrayArr(_loc3_["WeaponAddAttr"]);
         if(this.checkIsAdd(_loc2_,param1.weaponType))
         {
            return true;
         }
         return false;
      }
      
      private function checkIsAdd(param1:Array, param2:int) : Boolean
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = param1[_loc4_];
            if(_loc3_ && _loc3_[0] == param2)
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
   }
}

