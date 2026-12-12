package func.traveler
{
   import Loading.LoadingConf;
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.TweenControl;
   import control.buff.BuffControl;
   import control.data.DataSkillControl;
   import control.player.ActionControl;
   import control.prompt.PromptWindowControl;
   import data.BuffData;
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import data.RoleData;
   import data.propData.PropBaseData;
   import data.soul.SoulAttrData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import func.handBook.chooseSoul.ChooseSoulPanel;
   import func.traveler.wash.TravelerWashPanel;
   import net.protocol.traveler.TravelerSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import ui.properties.TypeSetting;
   import ui.soul.SoulControl;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class TravelerControll implements ITween
   {
      
      private static var m_instance:TravelerControll;
      
      public static const ITEM_WASH_ITEM:int = 12212;
      
      public static const ITEM_WASH_LOCK:int = 12214;
      
      public static const SKILL_HELP_DESC:Array = ["(1)、放逐状态时伤害比例130%，放逐效果持续时间30秒\n(2)、战斗获得放逐值提高40%\n(3)、3秒内未攻击或未受到伤害，每秒减1点放逐值","(1)、守护状态免伤比例提高30%\n(2)、护盾未破5秒内未受到伤害时，每秒恢复6点守护值\n(3)、护盾破碎时保护罩持续时间30秒"];
      
      private var m_iShieldVal1:Number = 0.07;
      
      private var m_iShieldVal2:Number = 0.035;
      
      private var m_shMaxData:Array = [];
      
      private var m_fzMaxData:Array = [];
      
      public var m_propKey:Array = [0,0,2,3,7,5,4,6];
      
      private var m_washAttrList:Array = [];
      
      private var m_washSkillList:Array = [];
      
      private var m_changeAttrList:Array = [];
      
      private var m_washCount:int = 0;
      
      private var m_xmlList:XMLList;
      
      private var m_lockAttrList:Array = [0,0,0];
      
      private var m_lockAttrListNew:Array = [[0,0,0],[0,0,0],[0,0,0],[0,0,0]];
      
      private var m_lockAttrListNewKey:Array = [];
      
      private var m_soulAttr:Array = [];
      
      private var m_wash:Boolean = false;
      
      private var m_washWait:Boolean = false;
      
      private var m_travelerSeletePanel:TravelerSeletePanel;
      
      private var m_travelerWashPanel:TravelerWashPanel;
      
      private var m_iSeletedItemIndex:int = 0;
      
      private var m_iType:int;
      
      private var m_iIndex:int;
      
      private var m_soul:PropBaseData;
      
      private var m_iComsume:int;
      
      private var m_iTravlerId:int;
      
      private var m_funCallBack:Function;
      
      private var m_nShieldTime:Number = 0;
      
      private var m_dicRevengeTimeRecover:Dictionary = new Dictionary();
      
      private var m_nRevengeTime:Number = 0;
      
      private var m_nShieldTimeRecover:Number = 0;
      
      private var m_dicShieldTimeRecover:Dictionary = new Dictionary();
      
      public function TravelerControll()
      {
         var _loc1_:int = 0;
         super();
         TweenControl.getInstance().addTween(this);
         initCFG();
         _loc1_ = 101;
         while(_loc1_ < 108)
         {
            m_changeAttrList[_loc1_] = 0;
            _loc1_++;
         }
         Global.g_LocalEvents.addEventListener("CHANGE_TRAVELER",onTravelChange);
      }
      
      public static function get instance() : TravelerControll
      {
         if(m_instance == null)
         {
            m_instance = new TravelerControll();
         }
         return m_instance;
      }
      
      private function initCFG() : void
      {
         var _loc1_:* = null;
         var _loc2_:XML = Global.g_ResourcesManager.getResXML("propSoulWalkerProp");
         m_xmlList = _loc2_..item;
      }
      
      public function getCostCfg(param1:int, param2:int) : XML
      {
         var _loc4_:XML = null;
         var _loc5_:Array = null;
         var _loc3_:int = int(SoulModel.getInstance().curShowSoul.ball.iTraveler);
         for each(_loc4_ in m_xmlList)
         {
            if(_loc3_ == _loc4_.@WalkerType)
            {
               if(param1 == _loc4_.@Prop)
               {
                  _loc5_ = extractToNumberArr(String(_loc4_.@CountRange).split(","));
                  if(param2 >= _loc5_[0] && param2 <= _loc5_[1])
                  {
                     return _loc4_;
                  }
               }
            }
         }
         return null;
      }
      
      public function getRangeCfg(param1:int, param2:int) : XML
      {
         var _loc6_:XML = null;
         var _loc4_:XML = null;
         var _loc8_:Array = null;
         var _loc7_:Array = null;
         var _loc3_:int = int(SoulModel.getInstance().curShowSoul.ball.iTraveler);
         var _loc5_:int = 0;
         for each(_loc6_ in m_xmlList)
         {
            if(_loc3_ == _loc6_.@WalkerType)
            {
               if(param1 == _loc6_.@Prop)
               {
                  _loc8_ = extractToNumberArr(String(_loc6_.@Cost).split(","));
                  if(_loc8_[1] == param2)
                  {
                     _loc7_ = extractToNumberArr(String(_loc6_.@CountRange).split(","));
                     if(_loc7_[1] > _loc5_)
                     {
                        _loc5_ = int(_loc7_[1]);
                        _loc4_ = _loc6_;
                     }
                  }
               }
            }
         }
         return _loc4_;
      }
      
      private function setMaxData(param1:Array, param2:XML) : void
      {
         var _loc4_:Array = extractToNumberArr(String(param2.@Value).split(","));
         var _loc3_:int = int(param2.@Prop);
         if(!param1[_loc3_])
         {
            param1[_loc3_] = _loc4_[1];
         }
         else if(param1[_loc3_] < _loc4_[1])
         {
            param1[_loc3_] = _loc4_[1];
         }
      }
      
      public function getBaseAttrValue(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Array = SoulModel.getInstance().curShowSoul.ball.travelerBaseList;
         _loc2_ = 0;
         while(_loc2_ < _loc4_.length)
         {
            if(_loc4_[_loc2_])
            {
               if(param1 == _loc4_[_loc2_][0])
               {
                  _loc3_ = int(_loc4_[_loc2_][1]);
                  break;
               }
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function getMaxWashValue(param1:int) : int
      {
         if(SoulModel.getInstance().curShowSoul.ball.iTraveler == 2)
         {
            return m_shMaxData[param1];
         }
         if(SoulModel.getInstance().curShowSoul.ball.iTraveler == 3)
         {
            return m_fzMaxData[param1];
         }
         return 0;
      }
      
      public function get washAttrList() : Array
      {
         return m_washAttrList;
      }
      
      public function get washSkillList() : Array
      {
         return m_washSkillList;
      }
      
      public function checkCanSaveWash() : Boolean
      {
         return m_washAttrList.length > 0;
      }
      
      public function get washProp() : int
      {
         if(SoulModel.getInstance().curShowSoul.ball.travelerBaseList)
         {
            if(SoulModel.getInstance().curShowSoul.ball.travelerBaseList.length > 0)
            {
               return SoulModel.getInstance().curShowSoul.ball.travelerBaseList[0][0];
            }
         }
         return 0;
      }
      
      public function saveWashData() : void
      {
         SoulModel.getInstance().curShowSoul.ball.travelerBaseList = m_washAttrList;
         SoulModel.getInstance().curShowSoul.ball.travelerSkillList = m_washSkillList;
         m_washAttrList = [];
         m_washSkillList = [];
         updateTravelerData();
      }
      
      public function clearWashData(param1:ByteArray) : void
      {
         m_washAttrList = [];
         m_washSkillList = [];
         m_washCount = param1.readUnsignedInt();
      }
      
      public function get washCount() : int
      {
         if(m_washCount > 250)
         {
            return 250;
         }
         return m_washCount;
      }
      
      public function checkNewCurBallLockAttr() : Array
      {
         var _loc1_:String = null;
         var _loc2_:int = int(SoulModel.getInstance().curShowSoul.slotId);
         if(_loc2_ && _loc2_ >= 1 && _loc2_ <= 4)
         {
            _loc1_ = SoulModel.getInstance().curShowSoul.ball.specId;
            if(_loc1_ != m_lockAttrListNewKey[_loc2_])
            {
               m_lockAttrListNewKey[_loc2_] = _loc1_;
               m_lockAttrListNew[_loc2_] = [0,0,0];
            }
            m_lockAttrList = m_lockAttrListNew[_loc2_];
         }
         return m_lockAttrList;
      }
      
      private function setCurBallLockAttr(param1:Array) : void
      {
         var _loc2_:String = null;
         var _loc3_:int = int(SoulModel.getInstance().curShowSoul.slotId);
         if(_loc3_ && _loc3_ >= 1 && _loc3_ <= 4)
         {
            _loc2_ = SoulModel.getInstance().curShowSoul.ball.specId;
            if(_loc2_ != m_lockAttrListNewKey[_loc3_])
            {
               m_lockAttrListNewKey[_loc3_] = _loc2_;
               m_lockAttrListNew[_loc3_] = [0,0,0];
            }
            m_lockAttrListNew[_loc3_] = param1;
         }
      }
      
      public function setLockAttr(param1:int, param2:Boolean) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < m_lockAttrList.length)
         {
            if(param2)
            {
               if(m_lockAttrList[_loc3_] == 0)
               {
                  m_lockAttrList[_loc3_] = param1;
                  break;
               }
            }
            else if(m_lockAttrList[_loc3_] == param1)
            {
               m_lockAttrList[_loc3_] = 0;
               break;
            }
            _loc3_++;
         }
         setCurBallLockAttr(m_lockAttrList);
         m_travelerWashPanel.refreshLockCount();
      }
      
      public function getCanLockCount() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = 1;
         _loc2_ = 0;
         while(_loc2_ < m_lockAttrList.length)
         {
            if(m_lockAttrList[_loc2_] > 0)
            {
               _loc1_ += 1;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function checkPropLockSelect(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_lockAttrList.length)
         {
            if(m_lockAttrList[_loc2_] == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function checkPropLockStatus(param1:int) : Boolean
      {
         var _loc6_:int = 0;
         var _loc3_:Boolean = false;
         var _loc7_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < m_lockAttrList.length)
         {
            if(m_lockAttrList[_loc6_] == param1)
            {
               return true;
            }
            if(m_lockAttrList[_loc6_] > 0)
            {
               _loc7_ += 1;
            }
            _loc6_++;
         }
         var _loc2_:int = m_washCount + 1;
         if(_loc2_ > 250)
         {
            _loc2_ = 250;
         }
         var _loc5_:XML = TravelerControll.instance.getCostCfg(this.washProp,_loc2_);
         var _loc4_:Array = TravelerControll.instance.extractToNumberArr(String(_loc5_.@Cost).split(","));
         return _loc4_[1] - _loc7_ > 0;
      }
      
      public function get lockAttrList() : Array
      {
         return m_lockAttrList;
      }
      
      public function clearAllLock() : void
      {
         m_lockAttrListNew = [[0,0,0],[0,0,0],[0,0,0],[0,0,0]];
         m_lockAttrListNewKey = [];
         m_lockAttrList = [0,0,0];
      }
      
      public function updateTravelerData() : void
      {
         if(m_travelerWashPanel && m_travelerWashPanel.isPopUp)
         {
            m_travelerWashPanel.refreshSaveData();
            SoulControl.getInstance().updateSoulAttr();
         }
      }
      
      public function get wash() : Boolean
      {
         return m_wash;
      }
      
      public function set washWait(param1:Boolean) : void
      {
         m_washWait = param1;
      }
      
      public function get washWait() : Boolean
      {
         return m_washWait;
      }
      
      public function setWashData(param1:ByteArray, param2:Boolean = false) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         m_washAttrList = [];
         m_washSkillList = [];
         m_wash = param2;
         m_washWait = false;
         m_washCount = param1.readUnsignedInt();
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            m_washAttrList[_loc3_] = [param1.readUnsignedInt(),param1.readUnsignedInt()];
            _loc3_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            m_washSkillList[_loc4_] = [param1.readUnsignedInt(),param1.readUnsignedInt()];
            _loc4_++;
         }
      }
      
      public function checkChangeValue(param1:int, param2:int) : int
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(washAttrList)
         {
            _loc3_ = 0;
            while(_loc3_ < washAttrList.length)
            {
               if(washAttrList[_loc3_])
               {
                  if(param1 == m_washAttrList[_loc3_][0])
                  {
                     _loc4_ = param2 - getBaseAttrValue(param1);
                  }
               }
               _loc3_++;
            }
         }
         m_changeAttrList[param1] = _loc4_;
         return _loc4_;
      }
      
      public function getBasicAttrValue(param1:int) : int
      {
         var _loc2_:SoulAttrData = SoulModel.getInstance().getSoulAttr(SoulModel.getInstance().curShowSoul.ball);
         switch(param1 - 1)
         {
            case 0:
               return _loc2_.hp;
            case 1:
               return _loc2_.atk;
            case 2:
               return _loc2_.def;
            case 3:
               return _loc2_.hit;
            case 4:
               return _loc2_.jouk;
            case 5:
               return _loc2_.knowing;
            case 6:
               return _loc2_.ten;
            default:
               return 0;
         }
      }
      
      public function get changeValueList() : Array
      {
         return m_changeAttrList;
      }
      
      public function getTravlerWashSpecialValue(param1:RoleData, param2:int, param3:int) : int
      {
         var _loc5_:SoulSlotData = null;
         var _loc6_:int = 0;
         var _loc7_:int = param3;
         var _loc4_:Array = [];
         if(param1.id == GameData.me.id)
         {
            _loc5_ = SoulModel.getInstance().getSoul(GameData.me.slotID);
            if(_loc5_)
            {
               _loc4_ = _loc5_.ball.travelerSkillList;
            }
         }
         else
         {
            _loc4_ = (param1 as PlayerData).travelerSkillList;
         }
         if(_loc4_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               if(param2 == _loc4_[_loc6_][0])
               {
                  switch(param2)
                  {
                     case 210:
                     case 212:
                     case 310:
                     case 311:
                     case 312:
                        if(_loc4_[_loc6_][1] > 0)
                        {
                           _loc7_ = int(_loc4_[_loc6_][1]);
                        }
                        break;
                     case 211:
                  }
               }
               _loc6_++;
            }
         }
         return _loc7_;
      }
      
      public function getChangeCombat() : int
      {
         return int((m_changeAttrList[101] + m_changeAttrList[102] * 40 + m_changeAttrList[103] * 8 + (m_changeAttrList[104] + m_changeAttrList[105] + m_changeAttrList[106] + m_changeAttrList[107]) * 6) / 15);
      }
      
      public function extractToNumberArr(param1:Array) : Array
      {
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         _loc3_.length = param1.length;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_[_loc2_] = Number(param1[_loc2_]);
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function getSkillDesc(param1:int, param2:int) : String
      {
         var _loc6_:BuffData = null;
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         _loc6_ = null;
         var _loc3_:String = "";
         if(SoulModel.getInstance().curShowSoul.ball.iTraveler == 3)
         {
            switch(param1 - 310)
            {
               case 0:
                  _loc6_ = DataSkillControl.getInstance().readBuffCFG(param2);
                  if(_loc6_)
                  {
                     _loc5_ = StringUtil.extractStringToArray(_loc6_.valuesForMonster[0]);
                     _loc4_ = Number(_loc5_[2]) * 100;
                     _loc3_ = "放逐状态时伤害比例" + _loc4_ + "%，放逐效果持续时间" + _loc6_.totalTime / 1000 + "秒";
                  }
                  break;
               case 1:
                  _loc3_ = "战斗获得放逐值提高" + (param2 - 10000) / 100 + "%";
                  break;
               case 2:
                  _loc3_ = "3秒内未攻击或未受到伤害，每秒减" + param2 + "点放逐值";
            }
         }
         else
         {
            switch(param1 - 210)
            {
               case 0:
                  _loc6_ = DataSkillControl.getInstance().readBuffCFG(param2);
                  if(_loc6_)
                  {
                     _loc3_ = "护盾破碎时保护罩持续时间" + _loc6_.totalTime / 1000 + "秒";
                  }
                  break;
               case 1:
                  _loc3_ = "守护状态免伤比例提高" + (param2 - 10000) / 100 + "%";
                  break;
               case 2:
                  _loc3_ = "护盾未破5秒内未受到伤害时，每秒恢复" + param2 + "点守护值";
            }
         }
         return _loc3_;
      }
      
      public function onOpenSeletePanel() : void
      {
         if(m_travelerSeletePanel == null)
         {
            m_travelerSeletePanel = new TravelerSeletePanel();
         }
         if(!m_travelerSeletePanel.isPopUp)
         {
            m_travelerSeletePanel.show();
         }
      }
      
      public function onOpenWashPanel() : void
      {
         if(m_travelerWashPanel == null)
         {
            m_travelerWashPanel = new TravelerWashPanel();
         }
         if(!m_travelerWashPanel.isPopUp)
         {
            m_travelerWashPanel.show();
         }
         m_wash = false;
         m_washWait = false;
         TravelerSend.sendTravelerWash(3);
      }
      
      public function closeWashPanel() : void
      {
         if(m_travelerWashPanel.isPopUp)
         {
            m_travelerWashPanel.hide();
         }
      }
      
      public function get iSeletedItemIndex() : int
      {
         return m_iSeletedItemIndex;
      }
      
      public function set iSeletedItemIndex(param1:int) : void
      {
         m_iSeletedItemIndex = param1;
      }
      
      public function onUpdateSeletePanel() : void
      {
         if(m_travelerSeletePanel == null)
         {
            return;
         }
         m_travelerSeletePanel.updateData();
      }
      
      public function onShowTravelerPanel(param1:int, param2:int, param3:PropBaseData, param4:int = 0) : void
      {
         m_iType = param1;
         m_iIndex = param2;
         m_soul = param3;
         m_iComsume = param4;
         if(m_iComsume > 0)
         {
            iSeletedItemIndex = 1;
         }
         var _loc5_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(m_soul.itemId);
         if(_loc5_ && _loc5_.iWalkerOpen == 1)
         {
            if(staticCFG.currentFightArea != 0)
            {
               Global.g_NetEvents.addEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",onScenetypeChange);
               return;
            }
            onOpenSeletePanel();
         }
      }
      
      private function onScenetypeChange(param1:GameEvent) : void
      {
         Global.g_NetEvents.removeEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",onScenetypeChange);
         onOpenSeletePanel();
      }
      
      public function get iType() : int
      {
         return m_iType;
      }
      
      public function get iIndex() : int
      {
         return m_iIndex;
      }
      
      public function get soul() : PropBaseData
      {
         return m_soul;
      }
      
      public function get iComsume() : int
      {
         return m_iComsume;
      }
      
      private function showTip(param1:String) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         _loc2_ = new PromptMsgCanCallBack(param1,"提示");
         _loc2_.yesLabel = "我知道了";
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function travaler(param1:int, param2:Function = null) : void
      {
         var _loc4_:SoulSlotXmlData = null;
         m_iTravlerId = param1;
         m_funCallBack = param2;
         var _loc5_:Array = GameData.g_goodsList.getAllSoulItems();
         var _loc3_:Array = [];
         for each(var _loc6_:PropBaseData in _loc5_)
         {
            if(_loc6_.soulBallLv == 100)
            {
               _loc4_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc6_.itemId);
               if(_loc4_.iWalkerOpen == 1)
               {
                  _loc3_.push(_loc6_);
               }
            }
         }
         ChooseSoulPanel.getInstance().openChooseSoulPanel(chooseOneSoul);
         ChooseSoulPanel.getInstance().resetData(_loc3_,"","其它已开启行者解放能力的武魂");
      }
      
      private function chooseOneSoul(param1:PropBaseData) : void
      {
         if(m_funCallBack == null)
         {
            TravelerControll.instance.onRequestChangeTravel(m_iTravlerId,param1);
         }
         else
         {
            m_funCallBack(param1);
         }
         ChooseSoulPanel.getInstance().hide();
      }
      
      public function onRequestChangeTravel(param1:int, param2:PropBaseData) : void
      {
         var _msg:String;
         var _prompt:PromptMsgCanCallBack;
         var _soulXmlData:SoulSlotXmlData;
         var _propData:PropBaseData;
         var _index:int;
         var _itemId:int = param1;
         var _propBse:PropBaseData = param2;
         var onUseProp:* = function():void
         {
            if(_itemId == 12182)
            {
               _index = SoulModel.getInstance().getSoulIndexBySpecId(_baseData.specId);
               if(_index > 0)
               {
                  TravelerControll.instance.onShowTravelerPanel(1,_index,_baseData,1);
               }
               else
               {
                  TravelerControll.instance.onShowTravelerPanel(2,_baseData.index,_baseData,1);
               }
            }
            else if(_itemId == 12183)
            {
               _index = SoulModel.getInstance().getSoulIndexBySpecId(_baseData.specId);
               if(_index > 0)
               {
                  TravelerControll.instance.onShowTravelerPanel(1,_index,_baseData,2);
               }
               else
               {
                  TravelerControll.instance.onShowTravelerPanel(2,_baseData.index,_baseData,2);
               }
            }
            else if(_itemId == 12215)
            {
               _index = SoulModel.getInstance().getSoulIndexBySpecId(_baseData.specId);
               if(_index > 0)
               {
                  TravelerControll.instance.onShowTravelerPanel(1,_index,_baseData,3);
               }
               else
               {
                  TravelerControll.instance.onShowTravelerPanel(2,_baseData.index,_baseData,3);
               }
            }
         };
         var _baseData:PropBaseData = _propBse;
         if(_baseData == null)
         {
            return;
         }
         _soulXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(_baseData.itemId);
         _propData = GameData.g_propList.getProp(_itemId);
         if(_soulXmlData.iWalkerOpen != 1)
         {
            showTip("当前选中武魂还没有开启行者解放的能力");
            return;
         }
         if(_baseData.iTraveler > 0)
         {
            if(_itemId == 12215)
            {
               if(_baseData.soulBallLv < 50)
               {
                  showTip("武魂达到50级之后才可使用黄泉密卷");
                  return;
               }
               if(_baseData.soulBallLv <= 60 && _baseData.soulBallLv >= 50)
               {
                  _msg = "是否对" + TypeSetting.nameQuality("[" + _soulXmlData.name + "]",_baseData.quality) + "使用" + TypeSetting.nameQuality("[" + _propData.name + "]",_propData.quality);
                  _prompt = new PromptMsgCanCallBack(_msg,"提示",2,onUseProp);
                  PromptWindowControl.getInstance().prompt(_prompt);
                  return;
               }
               showTip("该道具在武魂50-60级可进行行者解放才可使用");
               return;
            }
            if(_baseData.soulBallLv < 100)
            {
               showTip("武魂达到100级之后才可使用黄泉道具");
               return;
            }
         }
         if(_baseData.soulBallLv < 50)
         {
            showTip("该武魂50-60级可免费进行行者解放");
            return;
         }
         if(_baseData.soulBallLv <= 60 && _baseData.soulBallLv >= 50)
         {
            _index = int(SoulModel.getInstance().getSoulIndexBySpecId(_baseData.specId));
            if(_index > 0)
            {
               TravelerControll.instance.onShowTravelerPanel(1,_index,_baseData);
            }
            else
            {
               TravelerControll.instance.onShowTravelerPanel(2,_baseData.index,_baseData);
            }
            return;
         }
         if(_baseData.soulBallLv < 100 && _baseData.soulBallLv >= 60)
         {
            showTip("当武魂达到100级之后才可使用黄泉道具");
            return;
         }
         if(_itemId == 12215)
         {
            showTip("该道具在武魂50-60级可进行行者解放才可使用");
            return;
         }
         _msg = "是否对" + TypeSetting.nameQuality("[" + _soulXmlData.name + "]",_baseData.quality) + "使用" + TypeSetting.nameQuality("[" + _propData.name + "]",_propData.quality);
         _prompt = new PromptMsgCanCallBack(_msg,"提示",2,onUseProp);
         PromptWindowControl.getInstance().prompt(_prompt);
      }
      
      public function culTravelerSkill(param1:IroleData, param2:int, param3:IroleData) : void
      {
         culShieldVal(param1,param2);
         culRevengeVal(param1,param2,param3);
      }
      
      private function culShieldVal(param1:IroleData, param2:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:RoleData = param1 as RoleData;
         if(_loc3_ == null)
         {
            return;
         }
         updateShieldTime(_loc3_);
         isShowShieldEffect(_loc3_);
         if(_loc3_.id != GameData.me.id)
         {
            return;
         }
         if(_loc3_.iShieldStatus == 1)
         {
            _loc5_ = _loc3_.maxHP * m_iShieldVal1;
            if(param2 > _loc5_)
            {
               TravelerSend.requestWalkerShieldActive(2);
               return;
            }
            _loc4_ = _loc3_.maxHP * m_iShieldVal2;
            if(param2 > _loc4_)
            {
               TravelerSend.requestWalkerShieldActive(3);
               return;
            }
         }
         else if(_loc3_.iShieldStatus != 2)
         {
            if(_loc3_.iShieldStatus == 3)
            {
            }
         }
      }
      
      private function isShowShieldEffect(param1:RoleData) : void
      {
         if(param1.iShieldStatus == 3 || param1.iShieldStatus == 2)
         {
            BuffControl.getInstance().addBuff(61212,param1.id,0,0,100);
         }
      }
      
      private function culRevengeVal(param1:IroleData, param2:int, param3:IroleData) : void
      {
         var _loc4_:RoleData = param1 as RoleData;
         if(_loc4_ == null)
         {
            return;
         }
         updateRevengeTime(_loc4_,param3.id);
      }
      
      private function updateRevengeTime(param1:RoleData = null, param2:int = 0) : void
      {
         var _loc9_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc10_:int = 0;
         var _loc4_:Number = NaN;
         var _loc5_:RoleData = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(param1)
         {
            m_dicRevengeTimeRecover[param1.id] = DateManage.getInstance().getTime().getTime();
            if(param1.id == GameData.me.id && param1.iRevengeStatus == 2)
            {
               onUseTravelerSkill(param1);
            }
            m_dicRevengeTimeRecover[param2] = DateManage.getInstance().getTime().getTime();
         }
         else
         {
            _loc9_ = Number(DateManage.getInstance().getTime().getTime());
            _loc3_ = 0;
            for(var _loc8_:String in m_dicRevengeTimeRecover)
            {
               _loc10_ = int(_loc8_);
               _loc3_ = Number(m_dicRevengeTimeRecover[_loc10_]);
               _loc4_ = _loc9_ - _loc3_;
               if(_loc4_ > 3000)
               {
                  m_dicRevengeTimeRecover[_loc10_] = _loc9_ - 2000;
                  _loc5_ = GameData.g_playerList.getPlayer(_loc10_);
                  if(!(_loc5_ == null || _loc5_.iRevengeStatus == 0 || _loc5_.iRevengeStatus == 3))
                  {
                     _loc6_ = getTravlerWashSpecialValue(_loc5_,312,2);
                     _loc7_ = _loc5_.iRevenVal - _loc6_;
                     if(_loc7_ < 0)
                     {
                        _loc7_ = 0;
                     }
                     if(!LoadingConf.g_releaseVer)
                     {
                        PromptControl.getInstance().autoDestroyText("每秒减少放逐值:" + _loc6_);
                        PromptControl.getInstance().autoDestroyText("当前剩余放逐值:" + _loc7_);
                     }
                     _loc5_.iRevenVal = _loc7_;
                     if(_loc5_.id == GameData.me.id)
                     {
                        RoleInfoManager.updateMineAttr();
                     }
                     RoleInfoManager.updateRole(_loc5_);
                  }
               }
            }
         }
      }
      
      private function clearRevengeTime() : void
      {
         for(var _loc1_:String in m_dicRevengeTimeRecover)
         {
            delete m_dicRevengeTimeRecover[_loc1_];
         }
      }
      
      public function onUseTravelerSkill(param1:RoleData) : void
      {
         var _loc3_:Array = [];
         var _loc2_:int = getTravlerWashSpecialValue(param1,310,420001);
         _loc3_.push(_loc2_);
         if(!LoadingConf.g_releaseVer)
         {
            PromptControl.getInstance().autoDestroyText("触发放逐技能:" + _loc2_);
         }
         _loc3_.push(GameData.me.panelDir);
         _loc3_.push(GameData.me.x);
         _loc3_.push(GameData.me.y);
         _loc3_.push(GameData.me.h);
         _loc3_.push(GameData.me.skillReleaseX);
         _loc3_.push(GameData.me.skillReleaseY);
         _loc3_.push(0);
         Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_PLAY_THROW",_loc3_));
      }
      
      private function updateShieldTime(param1:RoleData = null) : void
      {
         var _loc8_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc9_:int = 0;
         var _loc3_:Number = NaN;
         var _loc4_:RoleData = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(param1)
         {
            m_dicShieldTimeRecover[param1.id] = DateManage.getInstance().getTime().getTime();
         }
         else
         {
            _loc8_ = Number(DateManage.getInstance().getTime().getTime());
            _loc2_ = 0;
            for(var _loc7_:String in m_dicShieldTimeRecover)
            {
               _loc9_ = int(_loc7_);
               _loc2_ = Number(m_dicShieldTimeRecover[_loc9_]);
               _loc3_ = _loc8_ - _loc2_;
               if(_loc3_ > 5000)
               {
                  m_dicShieldTimeRecover[_loc9_] = _loc8_ - 4000;
                  _loc4_ = GameData.g_playerList.getPlayer(_loc9_);
                  if(!(_loc4_ == null || _loc4_.iShieldStatus == 0 || _loc4_.iShieldStatus == 4))
                  {
                     _loc5_ = getTravlerWashSpecialValue(_loc4_,212,4);
                     _loc6_ = _loc4_.iShieldVal + _loc5_;
                     if(!LoadingConf.g_releaseVer)
                     {
                        PromptControl.getInstance().autoDestroyText("每秒增加放逐值:" + _loc5_);
                        PromptControl.getInstance().autoDestroyText("当前剩余守护值:" + _loc6_);
                     }
                     if(_loc6_ > 100)
                     {
                        _loc6_ = 100;
                     }
                     _loc4_.iShieldVal = _loc6_;
                     if(_loc4_.id == GameData.me.id)
                     {
                        RoleInfoManager.updateMineAttr();
                     }
                     RoleInfoManager.updateRole(_loc4_);
                  }
               }
            }
         }
      }
      
      private function clearShieldTime() : void
      {
         for(var _loc1_:String in m_dicShieldTimeRecover)
         {
            delete m_dicShieldTimeRecover[_loc1_];
         }
      }
      
      private function refreshShield(param1:int) : void
      {
         m_nShieldTimeRecover += param1;
         if(m_nShieldTimeRecover < 1000)
         {
            return;
         }
         m_nShieldTimeRecover = 0;
         if(staticCFG.currentFightArea != 0)
         {
            updateShieldTime();
            updateRevengeTime();
         }
         else
         {
            clearShieldTime();
            clearRevengeTime();
         }
      }
      
      private function onTravelChange(param1:LocalEvent) : void
      {
         var _loc2_:RoleData = param1.Parameter as RoleData;
         if(_loc2_)
         {
            _loc2_.actID = 12;
            ActionControl.getInstance().directlySendMove(_loc2_);
            BuffControl.getInstance().addBuff(7015,_loc2_.id,0,0,500);
         }
      }
      
      public function onTestBuff() : void
      {
         BuffControl.getInstance().addBuff(7015,GameData.me.id,0,0,500);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         refreshShield(param1);
      }
      
      public function destroy() : void
      {
      }
      
      public function get iShieldVal1() : Number
      {
         return m_iShieldVal1;
      }
      
      public function set iShieldVal1(param1:Number) : void
      {
         m_iShieldVal1 = param1;
      }
      
      public function get iShieldVal2() : Number
      {
         return m_iShieldVal2;
      }
      
      public function set iShieldVal2(param1:Number) : void
      {
         m_iShieldVal2 = param1;
      }
   }
}

