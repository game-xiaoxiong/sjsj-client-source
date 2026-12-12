package ui.godcatch
{
   import cfg.Global;
   import control.MoneyControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.propData.WeaponGhostData;
   import data.soul.SoulSlotXmlData;
   import flash.utils.Dictionary;
   import func.mission.MissionModule;
   import net.protocol.godcatch.GodCatchSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.godcatch.handbook.QiHunHandBookPanel;
   import ui.godcatch.shop.QiHunShopPanel;
   import ui.prompt.PromptControl;
   import utils.DataUtils;
   import utils.DateManage;
   
   public class GodCatchControl
   {
      
      private static var m_instance:GodCatchControl;
      
      private var m_isInitData:Boolean;
      
      public var m_curTotalMax:Array;
      
      private var m_catchPanel:GodCatchPanel;
      
      private var m_godCatchMap:GodCatchMap;
      
      private var m_iMapId:int = 20160;
      
      private var m_iSeletedSoulId:int = 10048;
      
      private var m_iIsChangeSoul:Boolean = true;
      
      private var m_isFreeSoulView:Boolean;
      
      private var m_arrCollecteGod:Array = [];
      
      private var m_catchgodEvaluete:CatchGodEvaluate;
      
      private var m_instruction:GodCatchInstruction;
      
      private var m_appraisal:CatchGodAppraisal;
      
      private var m_vecAppraisalData:Vector.<AppraisalGodData>;
      
      public var m_appraisalLotteryPending:Boolean = false;
      
      private var m_soulArr:Dictionary;
      
      private var m_soulList:Vector.<CatchGodData>;
      
      private var m_freeSoulId:Array;
      
      public const GOD_SHOW_TIME:int = 30000;
      
      public const MAP_FIRST_WIDTH:int = 100;
      
      public const MAP_FIRST_HEIGTH:int = 50;
      
      public const MAP_WIDHT:int = 800;
      
      public const MAP_HEIGHT:int = 400;
      
      public const PROGRESS_ALL_NUM:int = 1000;
      
      public const PROGRESS_ALL_POWER:int = 60000;
      
      public const PROGRESS_ADD_PER:int = 10;
      
      public const PROGRESS_MIUSE_PER:int = 30;
      
      public const POWER_TIME:int = 1800;
      
      public const NEED_ITEMS_PER_GOD:int = 100;
      
      private var m_iPowerNum:int;
      
      private var m_nPowerTime:Number = 0;
      
      private var m_isSendMsg:Boolean;
      
      private var m_shopPanel:QiHunShopPanel;
      
      private var m_handbookPanel:QiHunHandBookPanel;
      
      public var g_dictArr:Array;
      
      public function GodCatchControl()
      {
         super();
         initConfig();
      }
      
      public static function get instance() : GodCatchControl
      {
         if(m_instance == null)
         {
            m_instance = new GodCatchControl();
         }
         return m_instance;
      }
      
      public function onOpenCatchPanel() : void
      {
         getFreeSoul();
         if(m_catchPanel == null)
         {
            m_catchPanel = new GodCatchPanel();
         }
         if(!m_catchPanel.isPopUp)
         {
            m_catchPanel.show();
         }
         MissionModule.getInstance().openOrCloseTaskList(false);
      }
      
      public function getGodCatchPanel() : GodCatchPanel
      {
         if(m_catchPanel == null)
         {
            return null;
         }
         return m_catchPanel;
      }
      
      public function updateGodCatchPanel() : void
      {
         if(m_catchPanel == null)
         {
            return;
         }
         m_catchPanel.updateModule();
      }
      
      public function isShowAppraisalPanel() : void
      {
         if(m_catchPanel == null)
         {
            return;
         }
         m_catchPanel.isShowAppraisalPanel();
      }
      
      public function onEnterCatchMap() : void
      {
         m_arrCollecteGod = [[2,0],[3,0],[4,0],[5,0]];
         if(m_godCatchMap == null)
         {
            m_godCatchMap = new GodCatchMap();
         }
         if(!m_godCatchMap.isPopUp)
         {
            m_godCatchMap.show();
         }
      }
      
      public function onExiteCatchMap() : void
      {
         if(m_godCatchMap == null)
         {
            return;
         }
         m_godCatchMap.hide();
      }
      
      public function get iMapId() : int
      {
         return m_iMapId;
      }
      
      public function set iMapId(param1:int) : void
      {
         m_iMapId = param1;
      }
      
      public function get iIsChangeSoul() : Boolean
      {
         return m_iIsChangeSoul;
      }
      
      public function set iIsChangeSoul(param1:Boolean) : void
      {
         if(m_iSeletedSoulId != param1)
         {
            m_iIsChangeSoul = true;
         }
         m_iIsChangeSoul = param1;
      }
      
      public function get iSeletedSoulId() : int
      {
         return m_iSeletedSoulId;
      }
      
      public function set iSeletedSoulId(param1:int) : void
      {
         m_iSeletedSoulId = param1;
      }
      
      public function get isFreeSoulView() : Boolean
      {
         return m_isFreeSoulView;
      }
      
      public function set isFreeSoulView(param1:Boolean) : void
      {
         m_isFreeSoulView = param1;
      }
      
      public function get arrCollecteGod() : Array
      {
         return m_arrCollecteGod;
      }
      
      public function onOpenEvaluete() : void
      {
         if(m_catchgodEvaluete == null)
         {
            m_catchgodEvaluete = new CatchGodEvaluate();
         }
         if(!m_catchgodEvaluete.isPopUp)
         {
            m_catchgodEvaluete.show();
         }
      }
      
      public function onOpenInstructionPanel() : void
      {
         if(m_instruction == null)
         {
            m_instruction = new GodCatchInstruction();
         }
         if(!m_instruction.isPopUp)
         {
            m_instruction.show();
         }
      }
      
      public function onOpenAppraisal() : void
      {
         if(m_appraisal == null)
         {
            m_appraisal = new CatchGodAppraisal();
         }
         if(!m_appraisal.isPopUp)
         {
            m_appraisal.show();
         }
      }
      
      public function onUpdateAppraisal() : void
      {
         if(m_appraisal == null)
         {
            return;
         }
         m_appraisal.updateData(true);
      }
      
      public function onStartAppraisalAnimation() : void
      {
         onUpdateAppraisal();
      }
      
      public function onUpdateAppraisalData(param1:int, param2:int, param3:int) : void
      {
         for each(var _loc4_:AppraisalGodData in m_vecAppraisalData)
         {
            if(_loc4_.SoulId == param1 && _loc4_.Quality == param2)
            {
               _loc4_.God = param3;
            }
         }
         onUpdateAppraisal();
      }
      
      public function get vecAppraisalData() : Vector.<AppraisalGodData>
      {
         return m_vecAppraisalData;
      }
      
      public function set vecAppraisalData(param1:Vector.<AppraisalGodData>) : void
      {
         m_vecAppraisalData = param1;
      }
      
      private function initConfig() : void
      {
         m_soulArr = new Dictionary();
         m_soulList = new Vector.<CatchGodData>();
         parseToCatchData();
      }
      
      private function parseToCatchData() : void
      {
         var _loc4_:Object = null;
         var _loc1_:CatchGodData = null;
         var _loc3_:Array = getTodayFreeSoulId();
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propCatchGod");
         for each(_loc4_ in _loc2_)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc1_ = new CatchGodData();
               _loc1_.itemId = _loc4_.SouID;
               _loc1_.SenceID = _loc4_.SenceID;
               _loc1_.OutOfPrint = _loc4_.OutOfPrint;
               _loc1_.GodName = _loc4_.GodName;
               _loc1_.Gold = _loc4_.Gold;
               _loc1_.SenceName = _loc4_.SenceName;
               _loc1_.Time = _loc4_.Time;
               _loc1_.GodSpeed = DataUtils.ToNumberArray(_loc4_.GodSpeed);
               _loc1_.TotalMax = DataUtils.ToNumberArray(_loc4_.TotalMax);
               _loc1_.Progress = ToNumberArray(_loc4_.Progress);
               _loc1_.isFree = checkIsFree(_loc3_,_loc1_.itemId);
               _loc1_.Patch = ToNumberArray(_loc4_.Patch);
               _loc1_.GodShowTime = DataUtils.ToNumberArray(_loc4_.GodShowTime);
               _loc1_.ItemConsume = int(_loc4_.ItemConsume);
               _loc1_.Silver = int(_loc4_.Silver);
               _loc1_.IsOpen = int(_loc4_.IsOpen);
               m_soulList.push(_loc1_);
               m_soulArr[_loc1_.itemId] = _loc1_;
            }
         }
      }
      
      private function getFreeSoul() : void
      {
         GodCatchSend.requestGodCatchData();
         var _loc2_:Array = getTodayFreeSoulId();
         for each(var _loc1_:CatchGodData in m_soulList)
         {
            _loc1_.isFree = checkIsFree(_loc2_,_loc1_.itemId);
         }
      }
      
      public function getTodayFreeSoulId() : Array
      {
         var _loc3_:Object = null;
         var _loc1_:String = null;
         var _loc4_:String = null;
         var _loc6_:Date = null;
         var _loc2_:int = 0;
         var _loc5_:Object = Global.g_ResourcesManager.getResXMLObject("propCatchGodFree");
         for each(_loc3_ in _loc5_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc1_ = _loc3_.ID;
               _loc4_ = _loc1_.slice(0,4) + "/" + _loc1_.slice(4,6) + "/" + _loc1_.slice(6);
               PromptControl.getInstance().debugText(_loc4_);
               _loc6_ = DateManage.getInstance().getDateByStr(_loc4_);
               _loc2_ = int(DateManage.getInstance().getPassedDayByTime(_loc6_.getTime()));
               if(_loc2_ == 0)
               {
                  PromptControl.getInstance().debugText("ok");
                  m_freeSoulId = DataUtils.ToNumberArray(_loc3_.FreeList);
                  return m_freeSoulId;
               }
            }
         }
         return null;
      }
      
      public function checkIsFree(param1:Array, param2:int) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         m_isInitData = true;
         var _loc3_:int = param1.indexOf(param2);
         if(_loc3_ >= 0)
         {
            return true;
         }
         return false;
      }
      
      private function ToNumberArray(param1:String) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:Array = null;
         var _loc2_:Array = [];
         if(param1 == null)
         {
            return _loc2_;
         }
         var _loc6_:Array = param1.split(/;/);
         if(_loc6_)
         {
            _loc4_ = int(_loc6_.length);
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               _loc5_ = String(_loc6_[_loc3_]).split(/,/);
               _loc2_.push(_loc5_);
               _loc3_++;
            }
         }
         return _loc2_;
      }
      
      public function getList() : Vector.<CatchGodData>
      {
         return m_soulList;
      }
      
      public function getCatchGodDataBySoulId(param1:int) : CatchGodData
      {
         if(m_soulArr.hasOwnProperty(param1))
         {
            return m_soulArr[param1];
         }
         return null;
      }
      
      public function onShowTips(param1:String) : void
      {
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(param1,"提示",3,null);
         _loc2_.isSingle = false;
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function setGodCatchData(param1:int, param2:Number) : void
      {
         m_iPowerNum = param1;
         m_nPowerTime = param2;
         updateGodCatchPanel();
      }
      
      public function get isSendMsg() : Boolean
      {
         return m_isSendMsg;
      }
      
      public function set isSendMsg(param1:Boolean) : void
      {
         m_isSendMsg = param1;
      }
      
      public function get iConsume() : int
      {
         return int(MoneyControl.getInstance().copper);
      }
      
      public function getPowerNum() : int
      {
         return m_iPowerNum;
      }
      
      public function getPowerTime() : int
      {
         if(m_nPowerTime <= 0)
         {
            return 0;
         }
         var _loc3_:Number = DateManage.getInstance().getTime().getTime() / 1000;
         var _loc1_:int = m_nPowerTime - _loc3_;
         if(_loc1_ <= 0)
         {
            return 0;
         }
         return int(Math.ceil(_loc1_ % 1800));
      }
      
      public function inEnterCatchMap(param1:int, param2:Array) : void
      {
         var _loc3_:CatchGodData = getCatchGodDataBySoulId(param1);
         m_curTotalMax = param2;
         if(_loc3_.SenceID != this.iMapId)
         {
            this.iMapId = _loc3_.SenceID;
            this.iSeletedSoulId = param1;
         }
         this.onEnterCatchMap();
      }
      
      public function openShop() : void
      {
         if(!m_shopPanel)
         {
            m_shopPanel = new QiHunShopPanel();
         }
         if(!m_shopPanel.isPopUp)
         {
            m_shopPanel.show();
         }
      }
      
      public function updateShop() : void
      {
         if(m_shopPanel)
         {
            m_shopPanel.update();
         }
      }
      
      public function openHandBook() : void
      {
         if(!m_handbookPanel)
         {
            m_handbookPanel = new QiHunHandBookPanel();
         }
         if(!m_handbookPanel.isPopUp)
         {
            m_handbookPanel.show();
         }
      }
      
      public function updateHandBook() : void
      {
         if(m_handbookPanel)
         {
            m_handbookPanel.update();
         }
      }
      
      private function initDictConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propWeaponGhost");
         g_dictArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_dictArr.push(_loc2_);
            }
         }
      }
      
      public function getDictDataByTabIndex(param1:int) : Array
      {
         var _loc3_:WeaponGhostData = null;
         if(!g_dictArr)
         {
            this.initDictConfig();
         }
         var _loc4_:Array = [];
         var _loc2_:int = param1;
         for each(var _loc5_:Object in g_dictArr)
         {
            if(param1 == 1 || int(_loc5_["Quality"]) == _loc2_)
            {
               _loc3_ = GameData.g_weaponGhostList.getProp(int(_loc5_["ID"]));
               if(_loc3_)
               {
                  _loc4_.push(_loc3_);
               }
            }
         }
         _loc4_.sortOn("id",0x10 | 2);
         return _loc4_;
      }
      
      public function getSpecialRule14MallData() : Array
      {
         var _loc1_:Array = MallDataControl.getInstance().getSpecialArr(14);
         return _loc1_ ? _loc1_ : [];
      }
      
      public function getPropItemDataByPropId(param1:int) : PropBaseData
      {
         return GameData.g_propList.getProp(param1);
      }
      
      public function getPropItemNumIdByPropId(param1:int) : int
      {
         var _loc2_:PropBaseData = getPropItemDataByPropId(param1);
         return _loc2_ ? _loc2_.itemId : 0;
      }
      
      public function getSpecialRule14MallDataByCamp(param1:int, param2:int) : Array
      {
         var _loc12_:int = 0;
         var _loc9_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc7_:int = 0;
         var _loc11_:int = 0;
         var _loc10_:PropBaseData = null;
         var _loc6_:SoulSlotXmlData = null;
         var _loc8_:Array = getSpecialRule14MallData();
         var _loc3_:Array = [];
         for each(var _loc4_:MallData in _loc8_)
         {
            if(!(!_loc4_ || !_loc4_.prop))
            {
               _loc12_ = _loc4_.prop.actId / 100;
               _loc9_ = _loc12_ == 100105;
               _loc5_ = _loc12_ == 100104;
               if(param2 == 1)
               {
                  if(!_loc9_)
                  {
                     continue;
                  }
               }
               else if(param2 == 2)
               {
                  if(!_loc5_)
                  {
                     continue;
                  }
               }
               if(param1 == 1)
               {
                  _loc3_.push(_loc4_);
               }
               else
               {
                  _loc7_ = param1 - 1;
                  _loc11_ = getSoulIdByMallPropId(_loc4_.prop.itemId);
                  if(_loc11_ > 0)
                  {
                     _loc10_ = GameData.g_propList.getProp(_loc11_);
                     _loc6_ = GameData.g_soulKeyBox.getValue(_loc10_.itemId);
                     if(_loc10_ && _loc6_ && _loc6_.country == _loc7_)
                     {
                        _loc3_.push(_loc4_);
                     }
                  }
               }
            }
         }
         return _loc3_;
      }
      
      public function getSoulIdByMallPropId(param1:int) : int
      {
         var _loc4_:PropFitData = getPropItemDataByPropId(param1) as PropFitData;
         if(!_loc4_ || !_loc4_.descString || _loc4_.descString.length == 0)
         {
            return 0;
         }
         var _loc2_:String = String(_loc4_.descString[0]);
         if(!_loc2_)
         {
            return 0;
         }
         _loc2_ = _loc2_.replace(/\{/g,"");
         _loc2_ = _loc2_.replace(/\}/g,"");
         var _loc3_:Array = _loc2_.split(",");
         if(!_loc3_ || _loc3_.length == 0)
         {
            return 0;
         }
         return int(int(_loc3_[0]) / 10);
      }
   }
}

