package func.handBook
{
   import cfg.Global;
   import control.HintTextControl;
   import control.gp.GPControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import data.vip.VipEvent;
   import flash.utils.Dictionary;
   import func.handBook.chooseSoul.ChooseSoulPanel;
   import func.handBook.ui.HandBookPanel;
   import func.handBook.ui.soulCollect.HandBookCollectControl;
   import func.handBook.ui.soulCollect.HandBookCollectData;
   import func.handBook.ui.soulHall.HandBookHallChoose;
   import func.handBook.ui.soulInfo.HandBookSoulInfoPanel;
   import func.handBook.ui.soulLog.SoulSectData;
   import func.handBook.ui.soulLog.SoulSectInfoPanel;
   import func.handBook.ui.soulLog.SoulSectListPanel;
   import func.handBook.ui.soulLog.WindCloudRecordPanel;
   import func.mission.MissionModule;
   import net.protocol.handBook.Send;
   import ui.prompt.PromptControl;
   import utils.StringUtil;
   
   public class HandBookModule
   {
      
      private static var g_instance:HandBookModule;
      
      public static var SECT_POINT:Array = [0,1,2,3,5];
      
      private var m_sectXmlDic:Dictionary;
      
      public var sectXmlList:Array = [];
      
      private var m_sectDataList:Array;
      
      public var sectAttrXmlDic:Dictionary;
      
      public var soulEnableSectList:Array;
      
      public var soulSectActiveList:Array;
      
      public var windCloudRewardXmlList:Array = [];
      
      public var windCloudRewardData:Array = [];
      
      private var m_panel:HandBookPanel;
      
      private var m_soulInfoPanel:HandBookSoulInfoPanel;
      
      private var m_soulHallSetPanel:HandBookHallChoose;
      
      private var m_sectListPanel:SoulSectListPanel;
      
      private var m_sectInfoPanel:SoulSectInfoPanel;
      
      private var m_windCloudPanel:WindCloudRecordPanel;
      
      public function HandBookModule()
      {
         super();
         if(g_instance)
         {
            throw Error("武魂图鉴是单例");
         }
         m_panel = new HandBookPanel();
      }
      
      public static function getInstance() : HandBookModule
      {
         if(g_instance == null)
         {
            g_instance = new HandBookModule();
         }
         return g_instance;
      }
      
      public function openPanel(param1:int = 0) : void
      {
         HandBookPanel.panel_type = param1;
         this.m_panel.show();
         MissionModule.getInstance().hideMissionListPanel();
      }
      
      public function switchTab(param1:int) : void
      {
         this.openPanel();
         this.m_panel.switchTab(param1);
      }
      
      public function closePanel() : void
      {
         this.m_panel.hide();
         this.closeSoulChoosePanel();
         this.closeSoulHallSetPanel();
         this.closeSoulInfoPanel();
      }
      
      public function refreshPanel(param1:int = 0) : void
      {
         if(HandBookPanel.panel_type == 0)
         {
            this.m_panel.refresh(param1);
         }
      }
      
      public function openToSoul(param1:int) : void
      {
         this.switchTab(2);
         HandBookCollectControl.getInstance().chooseSoul(param1);
         this.openSoulInfoPanel();
      }
      
      public function openSoulInfoPanel() : void
      {
         if(!m_soulInfoPanel)
         {
            m_soulInfoPanel = new HandBookSoulInfoPanel();
         }
         if(m_soulInfoPanel.isPopUp)
         {
            m_soulInfoPanel.refresh();
         }
         else
         {
            m_soulInfoPanel.show();
         }
      }
      
      public function refreshSoulInfoPanel() : void
      {
         if(m_soulInfoPanel && m_soulInfoPanel.isPopUp)
         {
            m_soulInfoPanel.refresh();
         }
      }
      
      public function closeSoulInfoPanel() : void
      {
         if(m_soulInfoPanel && m_soulInfoPanel.isPopUp)
         {
            m_soulInfoPanel.hide();
         }
      }
      
      public function changeSecretVisible(param1:Boolean) : void
      {
         if(m_soulInfoPanel)
         {
            m_soulInfoPanel.secretVisible = param1;
         }
      }
      
      public function openSoulChoosePanel() : void
      {
         ChooseSoulPanel.getInstance().openChooseSoulPanel(addSoul);
      }
      
      public function closeSoulChoosePanel() : void
      {
         ChooseSoulPanel.getInstance().hide();
      }
      
      private function addSoul(param1:PropBaseData) : void
      {
         Send.requestAddSoulToBookHandler(param1.itemId,param1.specId);
      }
      
      private function onGainGP() : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
      }
      
      public function ChooseSoulFromAllGoods(param1:int) : void
      {
         var _loc2_:HandBookCollectData = null;
         var _loc3_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(param1);
         if(_loc3_.isGPSoul && GPControl.getInstance().myGPData.vipStatus != 1)
         {
            HintTextControl.getInstance().showMsgById(711,onGainGP);
            return;
         }
         var _loc4_:Array = GameData.g_goodsList.getAllItemsByItemId(param1);
         if(_loc4_.length > 0)
         {
            openSoulChoosePanel();
            _loc2_ = HandBookCollectControl.getInstance().getDataBySoulId((_loc4_[0] as PropBaseData).itemId);
            ChooseSoulPanel.getInstance().resetData(_loc4_,_loc2_ != null ? _loc2_.specId : "nil");
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("你没有这个武魂");
         }
      }
      
      public function openSoulHallSetPanel() : void
      {
         if(!m_soulHallSetPanel)
         {
            m_soulHallSetPanel = new HandBookHallChoose();
         }
         if(!m_soulHallSetPanel.isPopUp)
         {
            m_soulHallSetPanel.show();
         }
      }
      
      public function closeSoulHallSetPanel() : void
      {
         if(m_soulHallSetPanel && m_soulHallSetPanel.isPopUp)
         {
            m_soulHallSetPanel.hide();
         }
      }
      
      public function refreshSoulHallSetPanel(param1:int) : void
      {
         if(m_soulHallSetPanel && m_soulHallSetPanel.isPopUp)
         {
            m_soulHallSetPanel.refresh(param1);
         }
      }
      
      public function initAllSectData() : void
      {
         this.initSectData();
         this.initSectAttrData();
         this.initWindCloudRewardData();
      }
      
      public function initSectData() : void
      {
         var _loc7_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:Boolean = false;
         var _loc6_:int = 0;
         var _loc1_:SoulSlotXmlData = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propSoulSect");
         this.m_sectXmlDic = new Dictionary();
         this.soulEnableSectList = [];
         this.soulEnableSectList[0] = [];
         this.soulEnableSectList[1] = [];
         this.soulEnableSectList[2] = [];
         this.soulEnableSectList[3] = [];
         this.soulEnableSectList[4] = [];
         for each(var _loc4_:Object in _loc2_)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               this.m_sectXmlDic[int(_loc4_["Id"])] = _loc4_;
               this.sectXmlList.push(_loc4_);
               _loc7_ = StringUtil.extractStringToIntArray(_loc4_["SoulList"]);
               _loc5_ = 0;
               while(_loc5_ < _loc7_.length)
               {
                  _loc3_ = false;
                  _loc6_ = 0;
                  while(_loc6_ < this.soulEnableSectList[0].length)
                  {
                     if(this.soulEnableSectList[0][_loc6_] == _loc7_[_loc5_])
                     {
                        _loc3_ = true;
                        break;
                     }
                     _loc6_++;
                  }
                  if(!_loc3_)
                  {
                     this.soulEnableSectList[0].push(_loc7_[_loc5_]);
                     _loc1_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc7_[_loc5_]);
                     if(_loc1_)
                     {
                        this.soulEnableSectList[_loc1_.country].push(_loc7_[_loc5_]);
                     }
                  }
                  _loc5_++;
               }
            }
         }
         sectXmlList.sort(sectCompare);
      }
      
      private function sectCompare(param1:Object, param2:Object) : int
      {
         return int(param1["Id"]) - int(param2["Id"]);
      }
      
      public function initSectAttrData() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propSoulSectAttr");
         this.sectAttrXmlDic = new Dictionary();
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               this.sectAttrXmlDic[int(_loc2_["Id"])] = _loc2_;
            }
         }
      }
      
      public function initWindCloudRewardData() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propSoulSectValReward");
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               this.windCloudRewardXmlList.push(_loc2_);
            }
         }
         this.windCloudRewardXmlList.sort(rewardCompare);
      }
      
      private function rewardCompare(param1:Object, param2:Object) : int
      {
         return int(param1["ID"]) - int(param2["ID"]);
      }
      
      public function checkSectGridShowRed(param1:Object) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Array = StringUtil.extractStringToIntArray(param1["SoulList"]);
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            _loc4_ = int(_loc3_[_loc2_]);
            if(!this.getSoulSectData(_loc4_))
            {
               if(this.checkSoulCanPut(_loc4_))
               {
                  return true;
               }
            }
            _loc2_++;
         }
         return false;
      }
      
      public function checkSoulCanPut(param1:int) : Boolean
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = GameData.g_goodsList.getAllItemsByItemId(param1);
         _loc3_ = 0;
         while(_loc3_ < _loc5_.length)
         {
            _loc2_ = _loc5_[_loc3_];
            if(_loc2_.soulBallLv == 100)
            {
               SoulAttrCalculater.getInstance().calcAttr(_loc2_);
               _loc4_ = int(SoulAttrCalculater.getInstance().combat);
               if(_loc4_ >= 2200)
               {
                  return true;
               }
            }
            _loc3_++;
         }
         return false;
      }
      
      public function openSecSoulChoosePanel(param1:int, param2:String = "") : void
      {
         var _loc4_:PropBaseData = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = GameData.g_goodsList.getAllItemsByItemId(param1);
         var _loc3_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc7_.length)
         {
            _loc4_ = _loc7_[_loc5_];
            if(_loc4_.soulBallLv == 100)
            {
               SoulAttrCalculater.getInstance().calcAttr(_loc4_);
               _loc6_ = int(SoulAttrCalculater.getInstance().combat);
               if(_loc6_ >= 2200)
               {
                  _loc3_.push(_loc4_);
               }
            }
            _loc5_++;
         }
         if(_loc3_.length > 0)
         {
            ChooseSoulPanel.getInstance().openChooseSoulPanel(addSecSoul);
            ChooseSoulPanel.getInstance().resetData(_loc3_,param2);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("没有达到条件的武魂");
         }
      }
      
      private function addSecSoul(param1:PropBaseData) : void
      {
         Send.sendSetSectSoul(param1.specId);
      }
      
      public function checkSoulExitSectData(param1:int) : Boolean
      {
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         for each(var _loc2_:Object in this.m_sectXmlDic)
         {
            _loc4_ = StringUtil.extractStringToIntArray(_loc2_["SoulList"]);
            _loc3_ = 0;
            while(_loc3_ < _loc4_.length)
            {
               if(_loc4_[_loc3_] == param1)
               {
                  return true;
               }
               _loc3_++;
            }
         }
         return false;
      }
      
      public function getSoulSectXmlData(param1:int) : Array
      {
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         for each(var _loc3_:Object in this.m_sectXmlDic)
         {
            _loc5_ = StringUtil.extractStringToIntArray(_loc3_["SoulList"]);
            _loc4_ = 0;
            while(_loc4_ < _loc5_.length)
            {
               if(_loc5_[_loc4_] == param1)
               {
                  _loc2_.push(_loc3_);
                  break;
               }
               _loc4_++;
            }
         }
         if(_loc2_.length > 1)
         {
            _loc2_.sort(compare);
         }
         return _loc2_;
      }
      
      private function compare(param1:Object, param2:Object) : int
      {
         return int(param1["Id"]) - int(param2["Id"]);
      }
      
      public function getSoulSectData(param1:int) : SoulSectData
      {
         var _loc2_:SoulSectData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.soulSectActiveList.length)
         {
            _loc2_ = this.soulSectActiveList[_loc3_];
            if(_loc2_.soulId == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getSoulEnableSect(param1:int) : Object
      {
         var _loc2_:SoulSectData = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:Array = null;
         var _loc5_:Object = null;
         _loc7_ = 0;
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < this.soulSectActiveList.length)
         {
            _loc2_ = this.soulSectActiveList[_loc7_];
            if(_loc2_.soulId == param1)
            {
               _loc6_ = _loc2_.sectId;
               break;
            }
            _loc7_++;
         }
         if(_loc6_ > 0)
         {
            return this.m_sectXmlDic[_loc6_];
         }
         _loc3_ = this.getSoulSectXmlData(param1);
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc7_];
            _loc4_ = StringUtil.extractStringToIntArray(_loc5_["SoulList"]);
            _loc8_ = 0;
            while(_loc8_ < _loc4_.length)
            {
               if(this.getSoulSectData(int(_loc4_[_loc8_])))
               {
                  return _loc5_;
               }
               _loc8_++;
            }
            _loc7_++;
         }
         return _loc3_[0];
      }
      
      public function getAllSoulSectTotalPoint() : int
      {
         var _loc1_:SoulSectData = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.soulSectActiveList.length)
         {
            _loc1_ = this.soulSectActiveList[_loc3_];
            if(_loc1_)
            {
               _loc2_ += SECT_POINT[_loc1_.quality];
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getSoulSectTotalPoint(param1:int) : int
      {
         var _loc2_:SoulSectData = null;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         _loc6_ = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:Object = this.m_sectXmlDic[param1];
         var _loc3_:Array = StringUtil.extractStringToIntArray(_loc4_["SoulList"]);
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc8_ = int(_loc3_[_loc7_]);
            _loc6_ = 0;
            while(_loc6_ < this.soulSectActiveList.length)
            {
               _loc8_ = int(_loc3_[_loc7_]);
               _loc6_++;
            }
            _loc6_ = 0;
            while(_loc6_ < this.soulSectActiveList.length)
            {
               _loc2_ = this.soulSectActiveList[_loc6_];
               if(_loc2_ && _loc2_.soulId == _loc8_)
               {
                  _loc5_ += SECT_POINT[_loc2_.quality];
                  break;
               }
               _loc6_++;
            }
            _loc7_++;
         }
         return _loc5_;
      }
      
      public function getSoulSectLevel(param1:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Object = this.m_sectXmlDic[param1];
         var _loc5_:Array = StringUtil.extractStringToIntArray(_loc2_["SoulList"]);
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            if(this.checkSoulActive(int(_loc5_[_loc4_])))
            {
               _loc3_++;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function checkSoulActive(param1:int) : int
      {
         var _loc2_:SoulSectData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.soulSectActiveList.length)
         {
            _loc2_ = this.soulSectActiveList[_loc3_];
            if(_loc2_ && _loc2_.soulId == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function openSectListPanel() : void
      {
         if(!this.m_sectListPanel)
         {
            this.m_sectListPanel = new SoulSectListPanel();
         }
         if(!this.m_sectListPanel.isPopUp)
         {
            this.m_sectListPanel.show();
         }
      }
      
      public function setSelectSectData(param1:Object) : void
      {
         this.m_sectListPanel.selectSectData(param1);
      }
      
      public function getSelectSectData() : Object
      {
         return this.m_sectListPanel.getSelectSectData();
      }
      
      public function getSelectSoul() : int
      {
         return this.m_sectInfoPanel.soulId;
      }
      
      public function setSelectSoul(param1:int) : void
      {
         this.m_sectInfoPanel.setSoul(param1);
      }
      
      public function forceSelectSoul(param1:int) : void
      {
         this.m_sectInfoPanel.forceSelectSoul(param1);
      }
      
      public function refreshSectList() : void
      {
         if(this.m_sectListPanel && this.m_sectListPanel.isPopUp)
         {
            this.m_sectListPanel.update();
         }
      }
      
      public function openSectInfoPanel() : void
      {
         if(!this.m_sectInfoPanel)
         {
            this.m_sectInfoPanel = new SoulSectInfoPanel();
         }
         if(!this.m_sectInfoPanel.isPopUp)
         {
            this.m_sectInfoPanel.show();
         }
      }
      
      public function openWindCloudPanel() : void
      {
         if(!this.m_windCloudPanel)
         {
            this.m_windCloudPanel = new WindCloudRecordPanel();
         }
         if(!this.m_windCloudPanel.isPopUp)
         {
            this.m_windCloudPanel.show();
         }
         Send.requestWindCloudRewardData();
      }
      
      public function refreshWindCloudPanel() : void
      {
         if(this.m_windCloudPanel && this.m_windCloudPanel.isPopUp)
         {
            this.m_windCloudPanel.refreshView();
         }
      }
      
      public function getSoulSectTips() : String
      {
         return "1、在英雄志中，拥有相同特质或相关关系的武魂会开启相关流派，每个武魂都拥有一个或多个流派，小武将可以在英雄志中查看武魂的相关流派和流派生效情况。\n\n2、当小武将将武魂等级提升至100级、战力提升至2200时，即可前往流派谱提升相关流派等级，任一羁绊每有一个武魂魂力达到要求时，可以放入武魂将该流派等级提升一级（相同武魂不重复计算），并提升基于武魂品质的风华点数，拥有多个流派的武魂达到要求时，可以提升所有相关流派等级和奥义点数。\n\n3、提升流派等级后，流派内的所有武魂将获得魂力突破资格（可以消耗突破丹提升魂力等级上限）和基于流派等级和风华点数的属性加成。\n\n4、风云录会统计小武将的总风华点数，每提升10级可以解锁一份奖励和属性加成（pve生效）， 总风华点数达到一定程度，可以解锁终级大奖，小武将不要忘记领取哦。";
      }
   }
}

