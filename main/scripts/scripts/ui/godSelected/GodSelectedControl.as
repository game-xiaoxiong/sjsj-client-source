package ui.godSelected
{
   import cfg.Global;
   import control.data.DataWeaponGhostControl;
   import control.mall.MallData;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.WeaponGhostData;
   import data.soul.SoulModel;
   import event.LocalEvent;
   import flash.utils.Dictionary;
   import net.protocol.godSelected.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.godSelected.panel.CharmsPanel;
   import ui.godSelected.panel.exchange.QiHunExchangePanel;
   import ui.godSelected.panel.introduce.WeaponGhostIntroduction1;
   import ui.godSelected.panel.introduce.WeaponGhostIntroduction2;
   import ui.godSelected.panel.lottery.QiHunLottery;
   import ui.godSelected.panel.lottery.QiHunLotteryFive;
   import ui.godSelected.panel.resolve.QiHunResolvePanel;
   import ui.godSelected.panel.search.WeaponGhostSearch;
   import ui.godSelected.panel.synth.WeaponGhostSynth;
   import ui.godSelected.panel.synth.WeaponGhostSynthFunc;
   import ui.godcatch.GodCatchControl;
   import ui.prompt.PromptControl;
   import ui.properties.TypeSetting;
   import ui.soul.godSelected.GoldSelectSoulLevelPanel;
   import ui.soul.godSelected.QiHunSwapPanel;
   import ui.soul.godSelected.QiHunSwapTongYongPanel;
   import ui.soul.godSelected.UnEquitWeaponGodTip;
   import uiComponent.window.F_window;
   import utils.DataUtils;
   
   public class GodSelectedControl
   {
      
      private static var g_instance:GodSelectedControl;
      
      public static const SEARCH_COST:Array = [10,1000,2000];
      
      private var m_panelSynth:WeaponGhostSynth;
      
      private var m_resolve:QiHunResolvePanel;
      
      public var m_lotteryResultList:Array;
      
      private var m_qiHunLottery:QiHunLottery;
      
      private var m_qiHunLotteryEvent:String;
      
      private var m_qiHunLotteryFive:QiHunLotteryFive;
      
      private var m_qiHunLotteryFiveEvent:String;
      
      private var m_GoldSelectSoulLevelUpPanel:GoldSelectSoulLevelPanel;
      
      private var m_GoldSelectSoulSwapPanel:QiHunSwapPanel;
      
      private var m_SwapTongYongPanel:QiHunSwapTongYongPanel;
      
      private var m_qiHunExchangePanel:QiHunExchangePanel;
      
      public var m_sand:int;
      
      public var m_stone1:int;
      
      public var m_stone2:int;
      
      public var m_lotteryGold:int;
      
      public var m_lotteryPurple:int;
      
      private var m_introductionArr:Array = [];
      
      private var m_panelSearch:WeaponGhostSearch;
      
      private var m_srcIndex:int;
      
      private var m_dstIndex:int;
      
      private var m_unequipTips:UnEquitWeaponGodTip;
      
      private var m_equipIdx:int;
      
      private var m_arrPowerByQua:Array = [0,10,20,100,200,2000];
      
      private var m_arrPowerColor:Array = ["","蓝色以下","绿色","蓝色","紫色","金色"];
      
      private var m_arrItemsId:Array = [];
      
      private var m_synthData:Array;
      
      private var m_iPower:int;
      
      private var m_iUneQuit:int;
      
      private var m_isSearching:Boolean;
      
      private var m_searchSkipAnim:int;
      
      private var m_searchLotteryNum:int;
      
      public var _currentAppraisalLotterySoul:int = 0;
      
      private var m_useBless:int;
      
      private var m_searchResult:WeaponGhostData;
      
      private var m_levelUpDic:Dictionary = new Dictionary();
      
      public var UnequipItemCost:Array = [0,0,1,2,4,8];
      
      private var m_charmsPanel:CharmsPanel;
      
      private var m_charmState:int;
      
      public var g_expArr:Array;
      
      public var g_attrArr:Array;
      
      public var g_holeAttrArr:Array;
      
      public var g_scoreArr:Array;
      
      public var effectScore:int = 300;
      
      public function GodSelectedControl()
      {
         super();
         initData();
         initLevelUpObj();
         initQiHunExpConfig();
         initQiHunAttrConfig();
         initQiHunScoreConfig();
      }
      
      public static function getInstance() : GodSelectedControl
      {
         if(!g_instance)
         {
            g_instance = new GodSelectedControl();
         }
         return g_instance;
      }
      
      public function openPanelSynth() : void
      {
         if(!m_panelSynth)
         {
            m_panelSynth = new WeaponGhostSynth();
         }
         if(!m_panelSynth.isPopUp)
         {
            resetSynthData();
            m_panelSynth.show();
         }
      }
      
      public function updatePanelSynth() : void
      {
         if(m_panelSynth && m_panelSynth.isPopUp)
         {
            m_panelSynth.readyToUpdateWhenMainData();
         }
         if(m_panelSearch && m_panelSearch.isPopUp)
         {
            m_panelSearch.readyToUpdateWhenMainData();
         }
      }
      
      public function openQiHunResolvePanel() : void
      {
         if(!m_resolve)
         {
            m_resolve = new QiHunResolvePanel();
         }
         if(!m_resolve.isPopUp)
         {
            m_resolve.show();
         }
      }
      
      public function updateQiHunResolvePanel() : void
      {
         if(m_resolve)
         {
            m_resolve.update();
         }
      }
      
      public function openQiHunLotteryPanel(param1:String) : void
      {
         if(m_qiHunLottery && m_qiHunLotteryEvent != param1)
         {
            m_qiHunLottery.hide();
            m_qiHunLottery = null;
         }
         if(!m_qiHunLottery)
         {
            m_qiHunLottery = new QiHunLottery();
         }
         m_qiHunLotteryEvent = param1;
         this.getResourceByEvent(param1);
         if(!m_qiHunLottery.isPopUp)
         {
            m_qiHunLottery.show();
         }
         this.updateQiHunLotteryPanel();
      }
      
      public function updateQiHunLotteryPanel() : void
      {
         if(m_qiHunLottery)
         {
            m_qiHunLottery.setData(m_lotteryResultList);
         }
      }
      
      private function getResourceByEvent(param1:String) : void
      {
         switch(param1)
         {
            case "QiHunlottery":
               m_qiHunLottery.setResource("WeaponGhostSearch","SJ_WeaponGhost_Search_Lottery");
               break;
            case "CatchGodAppraisal":
               m_qiHunLottery.setResource("WeaponGhostAppraisal","SJ_WeaponGhost_AppraisalLottery");
         }
      }
      
      public function openQiHunLotteryFivePanel(param1:String) : void
      {
         if(m_qiHunLotteryFive && m_qiHunLotteryFiveEvent != param1)
         {
            m_qiHunLotteryFive.hide();
            m_qiHunLotteryFive = null;
         }
         if(!m_qiHunLotteryFive)
         {
            m_qiHunLotteryFive = new QiHunLotteryFive();
         }
         m_qiHunLotteryFiveEvent = param1;
         this.getResourceByEventFive(param1);
         if(!m_qiHunLotteryFive.isPopUp)
         {
            m_qiHunLotteryFive.show();
         }
         this.updateQiHunLotteryFivePanel();
      }
      
      public function updateQiHunLotteryFivePanel() : void
      {
         if(m_qiHunLotteryFive)
         {
            m_qiHunLotteryFive.setData(m_lotteryResultList);
         }
      }
      
      private function getResourceByEventFive(param1:String) : void
      {
         switch(param1)
         {
            case "QiHunlottery":
               m_qiHunLotteryFive.setResource("WeaponGhostSearch","SJ_WeaponGhost_Search_LotteryFive");
               break;
            case "CatchGodAppraisal":
               m_qiHunLotteryFive.setResource("WeaponGhostAppraisal","SJ_WeaponGhost_AppraisalLotteryFive");
         }
      }
      
      public function openGoldSelectSoulLvUpPanel(param1:int, param2:int, param3:Array = null, param4:int = -1) : void
      {
         var _loc5_:PropBaseData = null;
         var _loc6_:WeaponGhostData = DataWeaponGhostControl.getInstance().getProp(param1);
         if(!_loc6_)
         {
            return;
         }
         if(param3 == null)
         {
            _loc5_ = SoulModel.getInstance().curShowSoul.ball;
            param3 = _loc5_.weaponGhost[param2];
         }
         if(!param3)
         {
            return;
         }
         if(!m_GoldSelectSoulLevelUpPanel)
         {
            m_GoldSelectSoulLevelUpPanel = new GoldSelectSoulLevelPanel();
         }
         if(!m_GoldSelectSoulLevelUpPanel.isPopUp)
         {
            m_GoldSelectSoulLevelUpPanel.show();
         }
         m_GoldSelectSoulLevelUpPanel.resetData(param1,param2,_loc6_,param3,param4);
      }
      
      public function closeGoldSelectSoulLvUpPanel() : void
      {
         if(m_GoldSelectSoulLevelUpPanel)
         {
            m_GoldSelectSoulLevelUpPanel.hide();
         }
      }
      
      public function openGoldSelectSoulSwapPanel(param1:int, param2:int) : void
      {
         var _loc3_:PropBaseData = SoulModel.getInstance().curShowSoul.ball;
         var _loc4_:WeaponGhostData = DataWeaponGhostControl.getInstance().getProp(param1);
         var _loc5_:Array = _loc3_.weaponGhost[param2];
         if(!_loc4_)
         {
            return;
         }
         if(!m_GoldSelectSoulSwapPanel)
         {
            m_GoldSelectSoulSwapPanel = new QiHunSwapPanel();
         }
         if(!m_GoldSelectSoulSwapPanel.isPopUp)
         {
            m_GoldSelectSoulSwapPanel.show();
         }
         m_GoldSelectSoulSwapPanel.resetData(param1,param2,_loc4_,_loc5_);
      }
      
      public function closeGoldSelectSoulSwapPanel() : void
      {
         if(m_GoldSelectSoulSwapPanel)
         {
            m_GoldSelectSoulSwapPanel.hide();
         }
      }
      
      public function openSwapTongYongPanel(param1:int, param2:int) : void
      {
         var _loc3_:WeaponGhostData = DataWeaponGhostControl.getInstance().getProp(param1);
         if(!_loc3_)
         {
            return;
         }
         if(!m_SwapTongYongPanel)
         {
            m_SwapTongYongPanel = new QiHunSwapTongYongPanel();
         }
         if(!m_SwapTongYongPanel.isPopUp)
         {
            m_SwapTongYongPanel.show();
         }
         m_SwapTongYongPanel.resetData(param1,param2,_loc3_);
      }
      
      public function playLevelUpMovie() : void
      {
         if(m_panelSynth == null)
         {
            return;
         }
         if(m_panelSynth.isPopUp)
         {
            m_panelSynth.playLevelUpMovie();
         }
      }
      
      public function openQiHunExchangePanel(param1:int, param2:WeaponGhostData) : void
      {
         if(!param2 || param2.quality != 5 || param2.soulId == 0)
         {
            return;
         }
         if(!m_qiHunExchangePanel)
         {
            m_qiHunExchangePanel = new QiHunExchangePanel();
         }
         if(!m_qiHunExchangePanel.isPopUp)
         {
            m_qiHunExchangePanel.show();
         }
         m_qiHunExchangePanel.resetData(param1,param2);
      }
      
      public function getQiHunExchangeMallData(param1:int) : MallData
      {
         var _loc2_:Array = GodCatchControl.instance.getSpecialRule14MallData();
         for each(var _loc3_:MallData in _loc2_)
         {
            if(!(!_loc3_ || !_loc3_.prop))
            {
               if(int(_loc3_.prop.actId / 100) == 100105)
               {
                  if(GodCatchControl.instance.getSoulIdByMallPropId(_loc3_.prop.itemId) == param1)
                  {
                     return _loc3_;
                  }
               }
            }
         }
         return null;
      }
      
      public function closeQiHunExchangePanel() : void
      {
         if(m_qiHunExchangePanel)
         {
            m_qiHunExchangePanel.hide();
         }
      }
      
      private function getIntroduction(param1:int) : F_window
      {
         switch(param1 - 1)
         {
            case 0:
               return new WeaponGhostIntroduction1();
            case 1:
               return new WeaponGhostIntroduction2();
            default:
               return null;
         }
      }
      
      public function openIntroduction(param1:int) : void
      {
         var _loc2_:F_window = m_introductionArr[param1];
         if(!_loc2_)
         {
            _loc2_ = getIntroduction(param1);
            m_introductionArr[param1] = _loc2_;
         }
         if(_loc2_)
         {
            _loc2_.show();
         }
      }
      
      public function openPanelSearch() : void
      {
         if(!m_panelSearch)
         {
            m_panelSearch = new WeaponGhostSearch();
         }
         if(!m_panelSearch.isPopUp)
         {
            m_panelSearch.show();
         }
      }
      
      public function mergeItem(param1:int, param2:int) : void
      {
         if(param1 == param2)
         {
            return;
         }
         m_srcIndex = param1;
         m_dstIndex = param2;
         var _loc3_:WeaponGhostData = DataWeaponGhostControl.getInstance().getProp(param1);
         var _loc4_:WeaponGhostData = DataWeaponGhostControl.getInstance().getProp(param2);
         if(!_loc3_ || !_loc4_)
         {
            return;
         }
         if(checkItemIsInSynth(_loc4_))
         {
            return;
         }
         if(_loc3_.id == _loc4_.id && _loc3_.soulId == _loc4_.soulId && _loc3_.level < 10 && _loc4_.level < 10)
         {
            swapWeaponGod();
            return;
         }
         this.swapWeaponGod();
      }
      
      private function confirmToMerge() : void
      {
         Send.requestWeaponGhostMerge(m_srcIndex,0,m_dstIndex);
      }
      
      public function equipItem(param1:int, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc9_:String = null;
         var _loc8_:PromptMsgCanCallBack = null;
         m_srcIndex = param1;
         m_dstIndex = param2;
         var _loc3_:PropBaseData = SoulModel.getInstance().curShowSoul.ball;
         var _loc6_:Array = _loc3_.weaponGhost[param2];
         var _loc7_:WeaponGhostData = DataWeaponGhostControl.getInstance().getProp(param1);
         if(!_loc7_)
         {
            return;
         }
         if(_loc7_.soulId != 0 && _loc7_.soulId != _loc3_.itemId)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("只能镶嵌对应武魂的专属天命神器");
            return;
         }
         if(!_loc6_ || _loc7_.id != int(_loc6_[0]))
         {
            if(this.checkSoulHasItem(_loc3_.weaponGhost,_loc7_.id))
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("同一类型的器魂只能镶嵌一个");
            }
            else if(_loc6_ == null)
            {
               this.confirmToEquip();
            }
            else
            {
               if(m_unequipTips == null)
               {
                  m_unequipTips = new UnEquitWeaponGodTip();
               }
               m_unequipTips.funCallBack = confirmToEquip;
               m_unequipTips.weaponGodId = _loc6_[0];
               m_unequipTips.weaponGodIndex = param2;
               m_unequipTips.show();
            }
         }
         else if(_loc7_.level < 10 && int(_loc6_[2]) < 10)
         {
            _loc4_ = _loc7_.level + int(_loc6_[2]);
            _loc4_ = int(_loc4_ > 10 ? 10 : _loc4_);
            _loc5_ = "【" + TypeSetting.getFontColor(_loc7_.quality) + _loc7_.name + "Lv";
            _loc9_ = _loc5_ + int(_loc6_[2]) + "</font>】";
            _loc9_ = _loc9_ + ("将吸收" + _loc5_ + _loc7_.level + _loc7_.weaponOwerName + "</font>】");
            _loc9_ = _loc9_ + ("，升级成" + _loc5_ + _loc4_ + "</font>】");
            _loc8_ = new PromptMsgCanCallBack(_loc9_,"系统提示",2,levelUpWeaponGod);
            PromptWindowControl.getInstance().prompt(_loc8_);
         }
         else
         {
            this.confirmToEquip();
         }
      }
      
      public function unEquipItem(param1:int) : void
      {
         if(DataWeaponGhostControl.getInstance().emptyGrids <= 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("器魂背包已满，去合成掉没用的器魂吧");
            return;
         }
         m_equipIdx = param1;
         if(m_unequipTips == null)
         {
            m_unequipTips = new UnEquitWeaponGodTip();
         }
         var _loc3_:PropBaseData = SoulModel.getInstance().curShowSoul.ball;
         var _loc2_:Array = _loc3_.weaponGhost[m_equipIdx];
         m_unequipTips.funCallBack = sendUnEquipMsg;
         m_unequipTips.weaponGodId = _loc2_[0];
         m_unequipTips.weaponGodIndex = m_equipIdx;
         m_unequipTips.show();
      }
      
      private function sendUnEquipMsg() : void
      {
         Send.requestWeaponGhostUnEquip(SoulModel.getInstance().curShowSoul.slotId,m_equipIdx);
      }
      
      private function checkSoulHasItem(param1:Array, param2:int) : Boolean
      {
         for each(var _loc3_:Array in param1)
         {
            if(_loc3_)
            {
               if(int(_loc3_[0]) == param2)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      private function confirmToEquip() : void
      {
         Send.requestWeaponGhostEquip(SoulModel.getInstance().curShowSoul.slotId,m_srcIndex,m_dstIndex);
      }
      
      private function levelUpWeaponGod() : void
      {
         Send.requestWeaponGhostMerge(m_srcIndex,SoulModel.getInstance().curShowSoul.slotId,m_dstIndex);
      }
      
      private function swapWeaponGod() : void
      {
         Send.requestSwapWeaponGhost(m_srcIndex,m_dstIndex);
      }
      
      public function swapEquipItem(param1:int, param2:int) : void
      {
         Send.requestWeaponGhostEquipSwap(SoulModel.getInstance().curShowSoul.slotId,param1,param2);
      }
      
      public function throwArrayItem(param1:int) : void
      {
         var _loc2_:Array = [param1];
         exchangeArrayItem(_loc2_);
      }
      
      public function exchangeArrayItem(param1:Array, param2:int = 0) : void
      {
         var _loc6_:String = null;
         var _loc5_:int = 0;
         var _loc7_:WeaponGhostData = null;
         var _loc4_:int = 0;
         var _loc8_:PromptMsgCanCallBack = null;
         if(param1.length != 1)
         {
            if(param1.length == 0)
            {
               _loc8_ = new PromptMsgCanCallBack("全部兑换可将蓝色以下品质的器魂全部兑换成能量。\n当前未拥有蓝色或绿色品质的器魂","提示",1);
               _loc8_.yesLabel = "返回";
               PromptWindowControl.getInstance().prompt(_loc8_);
               return;
            }
            for each(var _loc3_:int in param1)
            {
               _loc7_ = DataWeaponGhostControl.getInstance().getProp(_loc3_);
               if(!_loc7_)
               {
                  return;
               }
               _loc5_ += m_arrPowerByQua[_loc7_.quality] * _loc7_.level;
            }
            _loc6_ = "是否将全部【" + m_arrPowerColor[param2] + "】器魂兑换成能量？";
         }
         m_arrItemsId = param1;
      }
      
      private function confirmToExchangeArray() : void
      {
         Send.requestWeaponGhostDiscard(m_arrItemsId);
      }
      
      private function initData() : void
      {
         resetSynthData();
         Send.requestWeaponGhostSearchData();
      }
      
      public function resetSynthData() : void
      {
         m_synthData = [];
      }
      
      public function getEmptyIndex() : int
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            if(!m_synthData[_loc1_])
            {
               return _loc1_;
            }
            _loc1_++;
         }
         return 0;
      }
      
      public function selectItem(param1:int, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:WeaponGhostData = null;
         var _loc7_:int = 0;
         var _loc5_:WeaponGhostData = DataWeaponGhostControl.getInstance().getProp(param1);
         if(_loc5_)
         {
            if(param2 == 2)
            {
               _loc4_ = 1;
            }
            else
            {
               _loc4_ = 2;
            }
            if(m_synthData[_loc4_] && _loc5_.id != m_synthData[_loc4_].id)
            {
               m_synthData[1] = null;
               m_synthData[2] = null;
            }
            if(_loc5_.soulId != 0 && m_synthData[_loc4_] && m_synthData[_loc4_].soulId != 0 && _loc5_.soulId != m_synthData[_loc4_].soulId)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("不同武魂的器魂不能升级");
               return;
            }
            m_synthData[param2] = _loc5_;
            if(m_synthData[_loc4_] == null)
            {
               _loc3_ = DataWeaponGhostControl.getInstance().getPropByIdExcpet(param1,_loc5_.id,_loc5_.soulId);
               if(_loc3_ > 0)
               {
                  selectItem(_loc3_,_loc4_);
               }
            }
         }
         m_synthData[0] = null;
         if(m_synthData[1] && m_synthData[2])
         {
            _loc6_ = GameData.g_weaponGhostList.getProp(_loc5_.id);
            _loc7_ = 0;
            if(_loc6_ == null)
            {
               _loc6_ = new WeaponGhostData();
            }
            if(m_synthData[1].soulId != 0)
            {
               _loc7_ = int(m_synthData[1].soulId);
            }
            else if(m_synthData[2].soulId != 0)
            {
               _loc7_ = int(m_synthData[2].soulId);
            }
            _loc6_.soulId = _loc7_;
            _loc6_.level = Math.min(10,m_synthData[1].level + m_synthData[2].level);
            m_synthData[0] = _loc6_;
         }
         this.updatePanelSynth();
      }
      
      public function switchItem(param1:int, param2:int) : void
      {
         var _loc3_:WeaponGhostData = m_synthData[param1];
         m_synthData[param1] = m_synthData[param2];
         m_synthData[param2] = _loc3_;
         this.updatePanelSynth();
      }
      
      public function unSelectItem(param1:int) : void
      {
         m_synthData[0] = null;
         m_synthData[1] = null;
         m_synthData[2] = null;
         this.updatePanelSynth();
      }
      
      public function checkItemIsInSynth(param1:WeaponGhostData) : Boolean
      {
         if(!param1)
         {
            return false;
         }
         for(var _loc2_:String in m_synthData)
         {
            if(_loc2_ != "0" && m_synthData[_loc2_] == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getSynthDataByIndex(param1:int) : WeaponGhostData
      {
         return m_synthData[param1];
      }
      
      public function get synthData() : Array
      {
         return m_synthData;
      }
      
      public function checkToSynth() : Boolean
      {
         var _loc1_:WeaponGhostData = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:WeaponGhostData = null;
         var _loc9_:WeaponGhostData = null;
         var _loc8_:String = "";
         _loc4_ = 1;
         while(_loc4_ <= 2)
         {
            _loc1_ = m_synthData[_loc4_];
            if(!_loc1_)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("材料不齐");
               return false;
            }
            _loc6_ += WeaponGhostSynthFunc.ENERGY_COST[_loc1_.quality];
            if(_loc7_ < _loc1_.quality)
            {
               _loc7_ = int(_loc1_.quality);
            }
            _loc8_ += "【" + TypeSetting.getFontColor(_loc1_.quality) + _loc1_.name + "Lv." + _loc1_.level + "</font>】";
            _loc4_++;
         }
         var _loc2_:String = m_synthData[2].weaponOwerName;
         if(_loc2_ == "通用")
         {
            _loc2_ = m_synthData[1].weaponOwerName;
         }
         _loc8_ += "将升级成【" + TypeSetting.getFontColor(_loc7_) + m_synthData[2].name + "Lv." + (m_synthData[2].level + m_synthData[1].level) + _loc2_ + "</font>】专属器魂，是否升级？";
         var _loc5_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc8_,"系统提示",2,confirmToSynth);
         if(m_synthData[2].soulId == 0 && m_synthData[1].soulId >= 0)
         {
            _loc3_ = m_synthData[2];
            _loc9_ = m_synthData[1];
         }
         else
         {
            _loc3_ = m_synthData[1];
            _loc9_ = m_synthData[2];
         }
         if(_loc3_ && _loc9_)
         {
            openGoldSelectSoulLvUpPanel(_loc3_.index,_loc9_.index,[_loc9_.id,_loc9_.soulId,_loc9_.level],0);
         }
         return true;
      }
      
      private function confirmToSynth() : void
      {
         if(m_synthData[2].soulId == 0 && m_synthData[1].soulId >= 0)
         {
            Send.requestWeaponGhostMerge(m_synthData[2].index,0,m_synthData[1].index);
         }
         else
         {
            Send.requestWeaponGhostMerge(m_synthData[1].index,0,m_synthData[2].index);
         }
      }
      
      public function receiveSynthSuccess(param1:int) : void
      {
         var _loc2_:WeaponGhostData = DataWeaponGhostControl.getInstance().getProp(param1);
         m_synthData[0] = _loc2_;
         m_synthData[1] = null;
         m_synthData[2] = null;
         m_synthData[3] = null;
         this.updatePanelSynth();
      }
      
      public function receiveSearchData(param1:int, param2:int) : void
      {
         m_iPower = param1;
         m_iUneQuit = param2;
         if(!m_isSearching)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("WeaponGhostSearchTimes"));
         }
      }
      
      public function receiveSearchResult(param1:int, param2:int, param3:WeaponGhostData) : void
      {
         if(param3)
         {
            m_useBless = param2;
            m_searchResult = param3;
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("WeaponGhostSearchResult",param1));
         }
         else
         {
            this.endSearch();
         }
      }
      
      public function get isSearching() : Boolean
      {
         return m_isSearching;
      }
      
      public function set searchSkipAnim(param1:int) : void
      {
         m_searchSkipAnim = param1;
      }
      
      public function get searchSkipAnim() : int
      {
         return m_searchSkipAnim;
      }
      
      public function set searchLotteryNum(param1:int) : void
      {
         m_searchLotteryNum = param1;
      }
      
      public function get searchLotteryNum() : int
      {
         return m_searchLotteryNum;
      }
      
      public function openSearchLotteryByNum(param1:int, param2:String) : void
      {
         _currentLotterySoul = 0;
         if(param1 == 1)
         {
            openQiHunLotteryPanel(param2);
         }
         else if(param1 == 5)
         {
            openQiHunLotteryFivePanel(param2);
         }
         if(param2 == "QiHunlottery")
         {
            endSearch();
         }
      }
      
      public function set useBless(param1:Boolean) : void
      {
         m_useBless = param1 ? 1 : 0;
      }
      
      public function get useBless() : Boolean
      {
         return m_useBless == 1;
      }
      
      public function get searchResult() : WeaponGhostData
      {
         return m_searchResult;
      }
      
      public function startSearch(param1:int, param2:*) : void
      {
         if(DataWeaponGhostControl.getInstance().emptyGrids <= 0)
         {
            m_panelSearch.setSearchFinish();
            PromptControl.getInstance().autoDestroyTextAtMousePosition("器魂背包已满，请整理后再来");
            return;
         }
         m_isSearching = true;
         Send.requestWeaponGhostSearch(param1,param2);
      }
      
      public function endSearch() : void
      {
         m_isSearching = false;
         m_useBless = 0;
         m_searchResult = null;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("WeaponGhostSearchTimes"));
         m_panelSearch.setSearchFinish();
      }
      
      private function initLevelUpObj() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Array = null;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propWeaponGhostUp");
         for each(var _loc3_:Object in _loc1_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = int(_loc3_.LV);
               m_levelUpDic[_loc4_] = DataUtils.ToNumberArray(_loc3_.EnergyCost);
               if(_loc4_ == 1)
               {
                  _loc5_ = 2;
                  while(_loc5_ < 6)
                  {
                     _loc2_ = DataUtils.ToNumberArray(_loc3_["UnequipItem" + _loc5_]);
                     UnequipItemCost[_loc5_] = _loc2_[1];
                     _loc5_++;
                  }
               }
            }
         }
      }
      
      public function getLevelUpPowerByIdAndQuq(param1:int, param2:int) : int
      {
         var _loc3_:Array = null;
         if(m_levelUpDic.hasOwnProperty(param1))
         {
            _loc3_ = m_levelUpDic[param1];
            return _loc3_[param2 - 1];
         }
         return 0;
      }
      
      public function showCharms() : void
      {
         if(m_charmsPanel == null)
         {
            m_charmsPanel = new CharmsPanel();
         }
         if(!m_charmsPanel.isPopUp)
         {
            m_charmsPanel.show();
         }
      }
      
      public function updateCharms() : void
      {
         if(m_charmsPanel == null)
         {
            return;
         }
         m_charmsPanel.updateData();
      }
      
      public function setCharmState(param1:int) : void
      {
         m_charmState = param1;
         updateCharms();
         if(m_charmState == 0)
         {
            if(GameData.me.maxSoulLevel < 30)
            {
               return;
            }
            showCharms();
         }
      }
      
      public function get charmState() : int
      {
         return m_charmState;
      }
      
      private function initQiHunExpConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propWeaponGhostUp");
         g_expArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_expArr.push(_loc2_);
            }
         }
      }
      
      private function initQiHunAttrConfig() : void
      {
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propWeaponGhost");
         g_attrArr = [];
         for each(var _loc3_:Object in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               g_attrArr.push(_loc3_);
            }
         }
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propWeaponInfo");
         g_holeAttrArr = [];
         for each(var _loc4_:Object in _loc1_)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               g_holeAttrArr.push(_loc4_);
            }
         }
      }
      
      public function getQiHunHoleAttrBySoulId(param1:int, param2:int) : int
      {
         var _loc4_:Array = null;
         if(!g_holeAttrArr || param2 <= 0)
         {
            return 0;
         }
         for each(var _loc3_:Object in g_holeAttrArr)
         {
            if(_loc3_)
            {
               if(int(_loc3_["id"]) == param1 || int(_loc3_["ID"]) == param1)
               {
                  _loc4_ = DataUtils.ToNumberArray(_loc3_["Limit"]);
                  if(_loc4_ && _loc4_.length >= param2)
                  {
                     return int(_loc4_[param2 - 1]);
                  }
                  return 0;
               }
            }
         }
         return 0;
      }
      
      public function getQiHunScoreByIdAndLevel(param1:int, param2:int) : int
      {
         var _loc4_:Array = null;
         if(!g_attrArr || param2 <= 0)
         {
            return 0;
         }
         for each(var _loc3_:Object in g_attrArr)
         {
            if(_loc3_)
            {
               if(int(_loc3_["id"]) == param1 || int(_loc3_["ID"]) == param1)
               {
                  _loc4_ = DataUtils.ToNumberArray(_loc3_["Score"]);
                  if(_loc4_ && _loc4_.length >= param2)
                  {
                     return int(_loc4_[param2 - 1]);
                  }
                  return 0;
               }
            }
         }
         return 0;
      }
      
      public function getCurSoulQiHunScoreTotal() : int
      {
         var _loc1_:PropBaseData = SoulModel.getInstance().curShowSoul ? SoulModel.getInstance().curShowSoul.ball : null;
         return getQiHunScoreTotalBySoulProp(_loc1_);
      }
      
      public function getQiHunScoreTotalBySoulProp(param1:PropBaseData) : int
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         if(!param1 || !param1.weaponGhost)
         {
            return 0;
         }
         _loc4_ = 1;
         while(_loc4_ < param1.weaponGhost.length)
         {
            _loc2_ = param1.weaponGhost[_loc4_];
            if(_loc2_ && _loc2_.length >= 3)
            {
               _loc3_ += getQiHunScoreByIdAndLevel(int(_loc2_[0]),int(_loc2_[2]));
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function initQiHunScoreConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propWeaponGhostScore");
         g_scoreArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               if(int(_loc2_["EffectScore"]) > 0)
               {
                  effectScore = int(_loc2_["EffectScore"]);
               }
               g_scoreArr.push(_loc2_);
            }
         }
      }
      
      public function getQiHunScoreStageData(param1:int) : Object
      {
         var _loc5_:Object = null;
         var _loc6_:Array = null;
         var _loc4_:Boolean = false;
         var _loc2_:Object = {};
         var _loc3_:Object = getQiHunScoreRangeConfig(param1);
         if(_loc3_)
         {
            _loc2_.current = _loc3_;
            _loc5_ = getQiHunScoreNextConfig(int(_loc3_["Id"]));
            _loc2_.next = _loc5_;
            _loc2_.oldScore = param1;
            _loc6_ = parseRange(_loc3_["Rang"]);
            _loc4_ = _loc6_ && _loc6_.length >= 2 && param1 >= int(_loc6_[1]);
            _loc2_.isMax = _loc4_;
            _loc2_.newScore = _loc6_ && _loc6_.length >= 2 ? int(_loc6_[1]) : param1;
            _loc2_.oldAttr = parseScoreAttrValues(_loc3_["Attr"]);
            _loc2_.newAttr = !_loc4_ && _loc5_ ? parseScoreAttrValues(_loc5_["Attr"]) : parseScoreAttrValues(_loc3_["Attr"]);
         }
         else
         {
            _loc2_.current = null;
            _loc2_.isMax = false;
            _loc2_.oldScore = param1;
            _loc2_.oldAttr = [0,0,0,0,0,0];
            if(g_scoreArr && g_scoreArr.length > 0)
            {
               _loc5_ = g_scoreArr[0];
               _loc6_ = parseRange(_loc5_["Rang"]);
               _loc2_.next = _loc5_;
               _loc2_.newScore = _loc6_ && _loc6_.length > 0 ? int(_loc6_[0]) : param1;
               _loc2_.newAttr = parseScoreAttrValues(_loc5_["Attr"]);
            }
            else
            {
               _loc2_.next = null;
               _loc2_.newScore = param1;
               _loc2_.newAttr = [0,0,0,0,0,0];
            }
         }
         return _loc2_;
      }
      
      private function getQiHunScoreRangeConfig(param1:int) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         if(!g_scoreArr)
         {
            return null;
         }
         for each(_loc2_ in g_scoreArr)
         {
            if(_loc2_)
            {
               _loc3_ = parseRange(_loc2_["Rang"]);
               if(_loc3_.length >= 2 && param1 >= int(_loc3_[0]) && param1 < int(_loc3_[1]))
               {
                  return _loc2_;
               }
            }
         }
         if(g_scoreArr.length > 0)
         {
            _loc2_ = g_scoreArr[g_scoreArr.length - 1];
            _loc3_ = parseRange(_loc2_["Rang"]);
            if(_loc3_.length >= 2 && param1 >= int(_loc3_[1]))
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function getQiHunScoreNextConfig(param1:int) : Object
      {
         var _loc2_:Object = null;
         if(!g_scoreArr)
         {
            return null;
         }
         for each(_loc2_ in g_scoreArr)
         {
            if(_loc2_ && (int(_loc2_["Id"]) == param1 + 1 || int(_loc2_["ID"]) == param1 + 1))
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function parseRange(param1:String) : Array
      {
         return param1.split(",");
      }
      
      private function parseScoreAttrValues(param1:String) : Array
      {
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc4_:Array = null;
         var _loc2_:Array = [0,0,0,0,0,0];
         var _loc3_:Array = param1.split(";");
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc6_ = _loc3_[_loc5_];
            _loc4_ = _loc6_.split(",");
            _loc2_[_loc5_] = _loc4_[2];
            _loc5_++;
         }
         return _loc2_;
      }
   }
}

