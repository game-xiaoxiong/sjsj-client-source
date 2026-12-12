package control.data
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.HintTextControl;
   import control.SoulChoice.SoulChoiceControl;
   import control.gp.GPControl;
   import control.mouse.IMIMoveable;
   import control.prompt.IPromptMessage;
   import control.prompt.PromptWindowControl;
   import control.prompt.message.PromptMsgThrowAwayItem;
   import control.room.RoomControl;
   import control.translateAttr.TranslateAttrControl;
   import control.translateAttrCommon.TranslateAttrComonControl;
   import data.GameData;
   import data.IDataBackpackControl;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.GameEvent;
   import event.LocalEvent;
   import func.chuochuowo.changeAbility.ChangeAbilityModule;
   import func.chuochuowo.changeEnhance.ChangeEnhanceControl;
   import func.extendBag.ExtendBagModule;
   import func.fashionRoom.FashionDataControl;
   import func.hunterCard.HunterCardControl;
   import func.orbment.OrbmentModule;
   import func.springGPReward.SpringGPRewardControl;
   import func.summon.SummonMonsterControl;
   import net.protocol.fight.Send;
   import net.protocol.goods.Send;
   import net.protocol.kingdom.KingdomSend;
   import newFunc.soulInstallment.SoulInstallmentControl;
   import newFunc.treasureBowl.TreasureBowlControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.backpack.BackpackControl;
   import ui.mainUI.MainUIContorl;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import ui.topButton.TopButtonControl;
   
   public final class DataBackpackControl extends DataPropControl implements IDataBackpackControl
   {
      
      private static var g_instance:DataBackpackControl;
      
      protected var m_maxPage:int = 4;
      
      private var m_useItemIndex:int;
      
      private var m_useItem:PropBaseData;
      
      private var m_panelBatch:BatchUseItem;
      
      public function DataBackpackControl()
      {
         super();
         if(g_instance)
         {
            throw Error("error!!");
         }
         init();
      }
      
      public static function getInstance() : DataBackpackControl
      {
         if(!g_instance)
         {
            g_instance = new DataBackpackControl();
         }
         return g_instance;
      }
      
      public static function getPropNum(param1:PropBaseData, param2:int = 0) : int
      {
         var _loc5_:int = 0;
         var _loc3_:PropBaseData = null;
         var _loc6_:Array = (param1 as PropFitData).descString;
         var _loc4_:int = 0;
         for each(var _loc7_:String in _loc6_)
         {
            _loc5_ = int(_loc7_.split(",")[0]);
            _loc3_ = GameData.g_propList.getProp(_loc5_);
            if(_loc3_)
            {
               if(param2 == 0)
               {
                  _loc4_++;
               }
               else if(!(param2 == 1 && _loc3_.ItemKind2 == 16))
               {
                  if(_loc3_.ItemKind1 == param2)
                  {
                     _loc4_++;
                  }
               }
            }
         }
         return _loc4_;
      }
      
      public function get maxPage() : int
      {
         return m_maxPage;
      }
      
      override protected function init() : void
      {
         super.init();
         m_maxItemNum = 36;
         m_curItemNum = 0;
         DataBackpackMrg.m_backpackMap = m_dic;
      }
      
      public function addFirstGetInfoListener() : void
      {
         Global.g_LocalEvents.addEventListener("RECEIVE_BACKPACK_INFO",onReceiveBackpackInfo);
      }
      
      private function onReceiveBackpackInfo(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("RECEIVE_BACKPACK_INFO",onReceiveBackpackInfo);
         net.protocol.fight.Send.getQuickKeySetting();
      }
      
      override public function set maxItemNum(param1:int) : void
      {
         trace("maxItemNum = " + maxItemNum);
         if(m_maxItemNum != param1)
         {
            m_maxItemNum = param1;
            m_maxPage = (m_maxItemNum + 36 - 1) / 36;
            if(m_maxPage < 4)
            {
               m_maxPage = 4;
            }
            BackpackControl.getInstance().updateBackPack();
         }
      }
      
      public function getCountBySubType(param1:int) : int
      {
         return GameData.g_goodsList.getCountByItemId(param1);
      }
      
      public function getPropDataBySubType(param1:int) : PropBaseData
      {
         var _loc3_:PropBaseData = null;
         for each(var _loc2_:String in m_dic)
         {
            _loc3_ = GameData.g_goodsList.getItem(_loc2_);
            if(_loc3_.itemId == param1)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function getPropDataByItemIdandType(param1:int, param2:int) : PropBaseData
      {
         var _loc4_:PropBaseData = null;
         for each(var _loc3_:String in m_dic)
         {
            _loc4_ = GameData.g_goodsList.getItem(_loc3_);
            if(_loc4_.itemId == param1 && _loc4_.quality >= param2)
            {
               return _loc4_;
            }
         }
         return null;
      }
      
      public function getPropDataByItemIdandType1(param1:int, param2:int) : PropBaseData
      {
         var _loc3_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc5_:Array = GameData.g_goodsList.getAllItemsByItemId(param1);
         if(_loc5_ != null && _loc5_.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc5_.length)
            {
               _loc4_ = _loc5_[_loc3_];
               if(_loc4_.quality >= param2)
               {
                  return _loc4_;
               }
               _loc3_++;
            }
         }
         return null;
      }
      
      public function getHaveSoulNum(param1:int, param2:int, param3:int) : int
      {
         var _loc7_:int = 0;
         var _loc8_:PropBaseData = null;
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:Array = GameData.g_goodsList.getAllItemsByItemId(param1);
         if(_loc9_ != null && _loc9_.length > 0)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc9_.length)
            {
               _loc8_ = _loc9_[_loc7_];
               if(_loc8_.soulBallLv >= param3 && _loc8_.quality >= param2)
               {
                  _loc6_ += 1;
               }
               _loc7_++;
            }
         }
         return int(_loc5_ + _loc6_);
      }
      
      public function getPropByCallback(param1:Function) : PropBaseData
      {
         var _loc3_:PropBaseData = null;
         for each(var _loc2_:String in m_dic)
         {
            _loc3_ = GameData.g_goodsList.getItem(_loc2_);
            if(param1(_loc3_))
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function validateCanPutBySubTypeAndCount(param1:int, param2:int) : Boolean
      {
         var _loc6_:int = 0;
         var _loc8_:PropBaseData = null;
         var _loc5_:int = 0;
         var _loc4_:int = int(this.getEmptyStationCount());
         var _loc3_:int = 0;
         if(param1 <= 10)
         {
            return true;
         }
         _loc5_ = int(GameData.g_propList.getProp(param1).maxHeapNum);
         for each(var _loc7_:String in m_dic)
         {
            _loc8_ = GameData.g_goodsList.getItem(_loc7_);
            if(_loc8_ && _loc8_.itemId == param1)
            {
               _loc3_ += _loc5_ - _loc8_.curHeapNum;
            }
         }
         _loc6_ = _loc4_ * _loc5_ + _loc3_;
         return _loc6_ >= param2;
      }
      
      public function validateCanSplitBefore(param1:int) : Boolean
      {
         var _loc2_:PropBaseData = getProp(param1);
         if(!_loc2_)
         {
            return false;
         }
         if(_loc2_.curHeapNum > 1)
         {
            return true;
         }
         return false;
      }
      
      public function validateCanSellBefore(param1:int) : Boolean
      {
         var _loc2_:PropBaseData = getProp(param1);
         if(!_loc2_)
         {
            return false;
         }
         if(_loc2_.SellState < 1)
         {
            return false;
         }
         if(_loc2_.buyBack < 0)
         {
            return false;
         }
         return true;
      }
      
      public function validateCanSplitAfter(param1:int, param2:int) : Boolean
      {
         var _loc3_:PropBaseData = getProp(param1);
         if(!_loc3_)
         {
            return false;
         }
         if(param2 > _loc3_.maxHeapNum)
         {
            PromptControl.getInstance().autoDestroyText("超过物品最大叠加数" + _loc3_.maxHeapNum.toString());
            return false;
         }
         if(param2 > _loc3_.curHeapNum)
         {
            PromptControl.getInstance().autoDestroyText("请输入合法数据");
            return false;
         }
         var _loc5_:int = int(m_curItemNum);
         var _loc4_:int = int(m_maxItemNum);
         if(_loc4_ - _loc5_ <= 0)
         {
            PromptControl.getInstance().autoDestroyText("背包已满，请扩充背包");
            return false;
         }
         return true;
      }
      
      public function dropPropByStation(param1:int, param2:int, param3:IMIMoveable) : void
      {
         var _loc4_:PropBaseData = null;
         if(param1 == 1)
         {
            _loc4_ = getProp(param2);
         }
         else if(param1 == 2)
         {
            _loc4_ = DataEquipmentControl.getInstance().getProp(param2);
         }
         if(!_loc4_)
         {
            return;
         }
         if(_loc4_.destroy != 1)
         {
            PromptControl.getInstance().autoDestroyText("该物品不可丢弃");
            BackpackControl.getInstance().updateIconByStations([param2]);
            return;
         }
         PromptWindowControl.getInstance().removePromptsByPromptMessage(PromptMsgThrowAwayItem);
         var _loc5_:IPromptMessage = new PromptMsgThrowAwayItem(param1,_loc4_,param3);
         PromptWindowControl.getInstance().prompt(_loc5_);
      }
      
      public function changeStation(param1:int, param2:int, param3:int, param4:int) : void
      {
         if(param1 == param2 && param3 == param4)
         {
            return;
         }
         if(param1 == 1)
         {
            if(param2 == 1)
            {
               changeStationFromBackpackToBackpack(param3,param4);
            }
            else if(param2 == 2)
            {
               changeStationFromBackpackToEquipment(param3,param4);
            }
         }
         else if(param1 == 2)
         {
            if(param2 == 1)
            {
               changeStationFromEquipmentToBackpack(param3,param4);
            }
         }
      }
      
      private function changeStationFromBackpackToBackpack(param1:int, param2:int) : void
      {
         var _loc3_:PropBaseData = getProp(param1);
         if(!_loc3_)
         {
            return;
         }
         net.protocol.goods.Send.changeProp(1,param1,param2);
      }
      
      private function changeStationFromBackpackToEquipment(param1:int, param2:int) : void
      {
         var _loc3_:PropBaseData = getProp(param1);
         if(_loc3_.type != 1)
         {
            PromptControl.getInstance().autoDestroyText("该物品不可装备");
         }
         else if(_loc3_ && ((_loc3_ as PropFitData).needSex == 2 || (_loc3_ as PropFitData).needSex == GameData.me.sex))
         {
            net.protocol.goods.Send.useFit(param1,param2);
            trace("装备时装：",param1,param2);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("该物品不可装备");
         }
      }
      
      private function changeStationFromEquipmentToBackpack(param1:int, param2:int) : void
      {
         var _loc3_:PropFitData = DataEquipmentControl.getInstance().getProp(param1) as PropFitData;
         if(!_loc3_)
         {
            return;
         }
         var _loc4_:Array = _loc3_.restrictedArea.split(/,/);
         if(_loc4_.indexOf(String(staticCFG.GameArea)) == -1)
         {
            PromptControl.getInstance().autoDestroyText("此处不能更换装备");
         }
         else
         {
            net.protocol.goods.Send.takeoffFit(param1,param2);
         }
      }
      
      public function usePropByStation(param1:int) : void
      {
         var _loc2_:PropBaseData = getProp(param1);
         if(!_loc2_)
         {
            return;
         }
         this.useProp(_loc2_);
      }
      
      public function useProp(param1:PropBaseData) : void
      {
         var _loc5_:PropFitData = null;
         var _loc6_:Array = null;
         var _loc8_:int = 0;
         var _loc7_:String = null;
         var _loc4_:PromptMsgCanCallBack = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(!param1)
         {
            return;
         }
         if(param1.itemId == 18456)
         {
            SoulChoiceControl.getInstance().OpenSoulPanel(param1);
            return;
         }
         if(param1.usePanel > 0 && param1.usePanel < 7)
         {
            SoulChoiceControl.getInstance().OpenSoulPanel(param1);
            return;
         }
         if(param1.usePanel == 7)
         {
            if(param1.curHeapNum > 1)
            {
               SoulChoiceControl.getInstance().OpenBatchUsePanel(param1);
               return;
            }
            net.protocol.goods.Send.useSoulChoose(param1.index,1);
         }
         if(param1.usePanel == 8)
         {
            ChangeAbilityModule.getInstance().m_page = 1;
            ChangeAbilityModule.getInstance().item = param1;
            _loc5_ = GameData.g_propList.getProp(param1.id) as PropFitData;
            _loc6_ = String(param1.descString).split(",");
            if(_loc6_.length > 0 && int(_loc6_[0]) > 0)
            {
               ChangeAbilityModule.getInstance().openPanel(_loc6_.length,0,0,_loc6_);
               return;
            }
         }
         if(param1.lockState == 2)
         {
            PromptControl.getInstance().autoDestroyText("该武魂已被锁定在禁武魂上，请去将其取下再出战");
            return;
         }
         if(param1.practiceLock == 1)
         {
            PromptControl.getInstance().autoDestroyText("该武魂还处于修行锁定状态中");
            return;
         }
         if(param1.lockState2 > 0)
         {
            switch(int(param1.lockState2) - 1)
            {
               case 0:
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("该武魂正在兵营里训练，请取出再使用");
                  break;
               case 10:
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("该武魂正在城墙保卫你的城池，请取出再使用");
            }
            return;
         }
         if(param1.canntUseInPass != 0 && Boolean(staticCFG.isInTdPassTower()))
         {
            HintTextControl.getInstance().showMsgById(427);
            return;
         }
         if(param1.canntUseInPK != 0 && Boolean(staticCFG.isPking()))
         {
            if(!(param1.canntUseInPK == 2 && RoomControl.getInstance().isInRoom))
            {
               HintTextControl.getInstance().showMsgById(428);
               return;
            }
            _loc8_ = RoomControl.getInstance().stateData.roomType;
            if(_loc8_ != 18)
            {
               HintTextControl.getInstance().showMsgById(428);
               return;
            }
         }
         if(param1.itemId == 12057 || param1.itemId == 12058)
         {
            SoulControl.getInstance().onRequestClearAbility(param1.itemId,GameData.me.slotID);
            return;
         }
         if(param1.itemId == 12218)
         {
            SoulSkillControl.getInstance().showDownBtn = true;
            SoulSkillControl.getInstance().openPanel();
            return;
         }
         if(param1.itemId == 12181)
         {
            if(TopButtonControl.getInstance().openTraveler == true)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("请在行者解放活动中使用该道具！");
            }
            else
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("行者活动已结束，请下次在行者活动中使用");
            }
            return;
         }
         if(param1.itemId == 12182 || param1.itemId == 12183)
         {
            if(TopButtonControl.getInstance().openTraveler == true)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("请在行者解放活动中使用该道具！");
            }
            else
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("行者活动已结束，请下次在行者活动中使用");
            }
            return;
         }
         if(param1.itemId == 12215)
         {
            if(TopButtonControl.getInstance().openTraveler == true)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("请在行者解放活动中使用该道具！");
            }
            else
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("行者活动已结束，请下次在行者活动中使用");
            }
            return;
         }
         if(param1.itemId == 12154)
         {
            HunterCardControl.getInstance().showAnimation(param1);
            return;
         }
         if(param1.itemId == 12211 || param1.itemId == 12219 || param1.itemId == 12220 || param1.itemId == 12221 || param1.itemId == 12228 || param1.itemId == 12230 || param1.itemId == 12231 || param1.itemId == 12237 || param1.itemId == 12233 || param1.itemId == 12248 || param1.itemId == 12249 || param1.itemId == 12250 || param1.itemId == 12254 || param1.itemId == 12258)
         {
            ChangeAbilityModule.getInstance().m_page = 1;
            ChangeAbilityModule.getInstance().item = param1;
            switch(param1.itemId)
            {
               case 12219:
                  ChangeAbilityModule.getInstance().openPanel(1,10);
                  break;
               case 12220:
                  ChangeAbilityModule.getInstance().openPanel(1,9);
                  break;
               case 12221:
                  ChangeAbilityModule.getInstance().openPanel(1,8);
                  break;
               case 12228:
                  ChangeAbilityModule.getInstance().openPanel(1,11);
                  break;
               case 12230:
                  ChangeAbilityModule.getInstance().openPanel(1,12);
                  break;
               case 12248:
                  ChangeAbilityModule.getInstance().openPanel(1,13);
                  break;
               case 12249:
                  ChangeAbilityModule.getInstance().openPanel(1,14);
                  break;
               case 12250:
                  ChangeAbilityModule.getInstance().openPanel(3,0,10);
                  break;
               case 12254:
                  ChangeAbilityModule.getInstance().openPanel(1,15);
                  break;
               case 12258:
                  ChangeAbilityModule.getInstance().openPanel(1,16);
                  break;
               case 12231:
                  ChangeAbilityModule.getInstance().openPanel(4,0);
                  break;
               case 12233:
                  ChangeAbilityModule.getInstance().openPanel(0,0);
                  break;
               case 12237:
                  ChangeAbilityModule.getInstance().openPanel(5,0);
                  break;
               default:
                  ChangeAbilityModule.getInstance().openPanel();
            }
            return;
         }
         if(param1.itemId == 12217)
         {
            SoulChoiceControl.getInstance().item = param1.index;
            SoulChoiceControl.getInstance().openPanel(1);
            return;
         }
         if(param1.itemId == 18337)
         {
            SoulChoiceControl.getInstance().item = param1.index;
            SoulChoiceControl.getInstance().openPanel(2);
            return;
         }
         if(param1.itemId == 18404)
         {
            SoulChoiceControl.getInstance().item = param1.index;
            SoulChoiceControl.getInstance().openPanel(3);
            return;
         }
         if(param1.itemId == 18779)
         {
            SoulChoiceControl.getInstance().item = param1.index;
            SoulChoiceControl.getInstance().openPanel(12);
            return;
         }
         if(param1.itemId == 18449 || param1.itemId == 18451 || param1.itemId == 18452)
         {
            SoulChoiceControl.getInstance().item = param1.index;
            SoulChoiceControl.getInstance().openPanel(0);
            return;
         }
         if(param1.itemId == 710001)
         {
            SoulChoiceControl.getInstance().item = param1.index;
            SoulChoiceControl.getInstance().openPanel(4);
            return;
         }
         if(param1.itemId == 640021)
         {
            SoulChoiceControl.getInstance().item = param1.index;
            SoulChoiceControl.getInstance().OpenItemGmTxtPanel(param1);
            return;
         }
         if(param1.itemId == 550000)
         {
            SoulChoiceControl.getInstance().item = param1.index;
            SoulChoiceControl.getInstance().openPanel(5);
            return;
         }
         if(param1.itemId >= 410000 && param1.itemId <= 410015)
         {
            SoulChoiceControl.getInstance().item = param1.index;
            SoulChoiceControl.getInstance().openPanel(6);
            return;
         }
         if(param1.itemId == 18092)
         {
            if(SpringGPRewardControl.getInstance().rewardData.month <= 0)
            {
               _loc7_ = "活动时间：10.17-10.30\n在活动期间购买任意时间GP即可开启此礼包";
               _loc4_ = new PromptMsgCanCallBack(_loc7_,"系统提示",3,GPControl.getInstance().openQuickPayPanel);
               _loc4_.yesLabel = "开通GP";
               PromptWindowControl.getInstance().prompt(_loc4_);
               return;
            }
         }
         if(param1.itemId == 18110 || param1.itemId == 18111 || param1.itemId == 18112)
         {
            TranslateAttrControl.getInstance().openPanel(param1.itemId,param1.itemId + 1 - 18110);
            return;
         }
         if(param1.itemId == 18287 || param1.itemId == 18288 || param1.itemId == 18289)
         {
            TranslateAttrControl.getInstance().openPanel(param1.itemId,param1.itemId + 1 - 18287);
            return;
         }
         if(param1.itemId == 18541 || param1.itemId == 18542 || param1.itemId == 18543)
         {
            TranslateAttrControl.getInstance().openPanel(param1.itemId,param1.itemId + 1 - 18541);
            return;
         }
         if(param1.itemId == 18513 || param1.itemId == 18514 || param1.itemId == 18515)
         {
            TranslateAttrControl.getInstance().openPanel(param1.itemId,param1.itemId + 1 - 18513);
            return;
         }
         if(param1.itemId == 18608 || param1.itemId == 18609 || param1.itemId == 18610)
         {
            TranslateAttrControl.getInstance().openPanel(param1.itemId,param1.itemId + 1 - 18608);
            return;
         }
         if(param1.itemId == 18626 || param1.itemId == 18627 || param1.itemId == 18628)
         {
            TranslateAttrControl.getInstance().openPanel(param1.itemId,param1.itemId + 1 - 18626);
            return;
         }
         if(param1.itemId == 18667 || param1.itemId == 18668 || param1.itemId == 18669 || param1.itemId == 18678 || param1.itemId == 18679)
         {
            TranslateAttrControl.getInstance().openPanel(param1.itemId,param1.itemId + 1 - 18667);
            return;
         }
         if(param1.itemId == 18723 || param1.itemId == 18724 || param1.itemId == 18725 || param1.itemId == 18726 || param1.itemId == 18727)
         {
            TranslateAttrControl.getInstance().openPanel(param1.itemId,param1.itemId + 1 - 18723);
            return;
         }
         if(param1.itemId == 18682 || param1.itemId == 18683 || param1.itemId == 18684 || param1.itemId == 18685 || param1.itemId == 18686)
         {
            TranslateAttrComonControl.getInstance().openPanel(param1.itemId,param1.itemId + 1 - 18682);
            return;
         }
         if(param1.itemId == 23059 || param1.itemId == 23060 || param1.itemId == 23061 || param1.itemId == 23062)
         {
            TreasureBowlControl.getInstance().rewardId = param1.itemId;
            TreasureBowlControl.getInstance().openPanel();
            return;
         }
         if(param1.itemId == 24)
         {
            ExtendBagModule.getInstance().useLevelUpCard();
            return;
         }
         if(param1.itemId == 18115 || param1.itemId == 18116)
         {
            _loc3_ = getCountBySubType(param1.itemId);
            _loc2_ = param1.itemId == 18115 ? 4 : 5;
            KingdomSend.sendExchangeItem(_loc2_,_loc3_);
            PromptControl.getInstance().autoDestroyText("成功转移，可在城池中进行净化");
            return;
         }
         switch(param1.ItemKind1)
         {
            case 1:
               switch(int(param1.ItemKind2) - 7)
               {
                  case 0:
                  case 1:
                  case 2:
                  case 3:
                  case 13:
                  case 14:
                  case 15:
                  case 16:
                     DataBackpackControl.getInstance().changeStation(1,2,param1.index,param1.ItemKind2);
                     break;
                  case 4:
                     net.protocol.goods.Send.useFit(param1.index,11);
                     break;
                  case 7:
                  case 8:
                     useFitProp(param1 as PropFitData);
                     break;
                  case 9:
                     if(param1.isStagePay && staticCFG.backpackDoubleClick)
                     {
                        SoulInstallmentControl.getInstance().m_prop = param1;
                        SoulInstallmentControl.getInstance().openSubPanel();
                     }
                     else if(param1.stagePayOver || Boolean(param1.veteranOver))
                     {
                        PromptControl.getInstance().autoDestroyTextAtMousePosition("该武魂已过期");
                     }
                     else
                     {
                        SoulControl.getInstance().equipSoulBall(param1);
                     }
                     staticCFG.backpackDoubleClick = false;
               }
               return;
            case 2:
            case 7:
               switch(param1.ItemKind2)
               {
                  case 155:
                  case 204:
                  case 226:
                     this.soulFragSynth(param1);
                     break;
                  case 228:
                     ChangeEnhanceControl.getInstance().openPanel(param1);
                     break;
                  default:
                     this.useRenew(param1);
               }
               break;
            case 3:
               break;
            case 0:
            case 4:
            case 5:
            case 6:
            case 8:
            case 10:
               break;
            case 17:
               if(param1.ItemKind2 == 103)
               {
                  useRenew(param1);
               }
               else if(param1.ItemKind2 == 105)
               {
                  useRenew(param1);
               }
               else if(param1.ItemKind2 == 106)
               {
                  useRenew(param1);
               }
               else if(param1.ItemKind2 == 107)
               {
                  this.useRenew(param1);
               }
               break;
            case 19:
               this.useAwakeItem(param1);
               break;
            case 21:
               this.useSpiritItem(param1);
         }
      }
      
      private function useSpiritItem(param1:PropBaseData) : void
      {
         switch(int(param1.ItemKind2) - 156)
         {
            case 0:
            case 2:
               if(DataWeaponGhostControl.getInstance().emptyGrids <= 0)
               {
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("器灵背包已满");
                  return;
               }
               break;
            case 1:
         }
         this.useRenew(param1);
      }
      
      private function useAwakeItem(param1:PropBaseData) : void
      {
         var _slotId:int;
         var _checkIsAwakeUp:*;
         var _checkCanAwakeUp:*;
         var item:PropBaseData = param1;
         var _soulId:int = DataSoulControl.getInstance().getSoulIdByAwakeItem(item.itemId);
         if(_soulId > 0)
         {
            _checkIsAwakeUp = function(param1:PropBaseData):Boolean
            {
               return param1.awakeLevel < 0;
            };
            _checkCanAwakeUp = function(param1:PropBaseData):Boolean
            {
               if(param1.soulBallQuality < PropBaseData.QUALITY_FACTOR_ARRAY[3])
               {
                  return false;
               }
               if(param1.soulBallLv < 50)
               {
                  return false;
               }
               return param1.awakeLevel < 0;
            };
            _slotId = int(SoulModel.getInstance().getSoulIndexBySoulId(_soulId,_checkCanAwakeUp));
            if(_slotId == 0)
            {
               _slotId = int(SoulModel.getInstance().getSoulIndexBySoulId(_soulId,_checkIsAwakeUp));
            }
            if(_slotId == 0)
            {
               _slotId = int(SoulModel.getInstance().getSoulIndexBySoulId(_soulId));
            }
            if(_slotId > 0)
            {
               SoulModel.getInstance().curShowSoul = SoulModel.getInstance().getSoul(_slotId);
               MainUIContorl.getInstance().selectIndex = 2;
               SoulControl.getInstance().openPanel();
               SoulControl.getInstance().checkAwakeUseItem();
            }
            else
            {
               SoulControl.getInstance().showAwakeHint(1,[item,GameData.g_propList.getProp(_soulId)]);
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("神秘的物品");
         }
      }
      
      private function soulFragSynth(param1:PropBaseData) : void
      {
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var _soulBall:PropBaseData;
         var fragHeap:PropBaseData;
         var item:PropBaseData = param1;
         var checkFragHeapIsRight:* = function(param1:PropBaseData):Boolean
         {
            if(param1.itemId == item.itemId && param1.curHeapNum == param1.maxHeapNum)
            {
               return true;
            }
            return false;
         };
         var itemNum:int = int(GameData.g_goodsList.getCountByItemId(item.itemId));
         if(item.curHeapNum < item.maxHeapNum)
         {
            if(itemNum >= item.maxHeapNum)
            {
               PromptControl.getInstance().autoDestroyText("请整理一下背包再操作");
            }
            _str = "用" + item.maxHeapNum + "个" + item.name + "可以合成1个";
            _prompt = new PromptMsgCanCallBack(_str,"系统提示");
            _prompt.yesLabel = "再接再厉";
            _prompt.tipContent = "当前碎片数目不足，还差" + (item.maxHeapNum - item.curHeapNum) + "个";
            _soulBall = GameData.g_propList.getProp(int(String(PropFitData(item).descString[0]).split(",")[0]));
            if(_soulBall)
            {
               _prompt.pustProp(_soulBall);
            }
            PromptWindowControl.getInstance().prompt(_prompt);
            return;
         }
         fragHeap = this.getPropByCallback(checkFragHeapIsRight);
         if(fragHeap)
         {
            m_useItemIndex = item.index;
            _str = "用" + item.maxHeapNum + "个" + item.name + "可以合成1个";
            _prompt = new PromptMsgCanCallBack(_str,"系统提示",3,sendSoulFragSynth);
            _prompt.yesLabel = "合成";
            _soulBall = GameData.g_propList.getProp(int(String(PropFitData(item).descString[0]).split(",")[0]));
            if(_soulBall)
            {
               _prompt.pustProp(_soulBall);
            }
            PromptWindowControl.getInstance().prompt(_prompt);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("请整理一下背包再操作");
         }
      }
      
      private function sendSoulFragSynth() : void
      {
         net.protocol.goods.Send.soulFragSynth(m_useItemIndex);
      }
      
      private function useRenew(param1:PropBaseData) : void
      {
         var _loc2_:int = 0;
         var _loc4_:SoulSlotData = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         m_useItem = param1;
         if(param1 && (int(GameData.g_propCool.getValue(param1.itemId)) > 0 || int(GameData.g_propCool.getValue("type" + param1.coolType)) > 0))
         {
            PromptControl.getInstance().autoDestroyText("物品还在冷却中");
         }
         else if(GameData.me.HP <= 0 && param1 && (param1.ItemKind1 == 2 || param1.ItemKind1 == 11))
         {
            if(param1.ItemKind1 == 2)
            {
               PromptControl.getInstance().autoDestroyText("角色已死亡，无法使用该物品");
            }
            else if(param1.ItemKind1 == 11)
            {
               PromptControl.getInstance().autoDestroyText("角色已死亡，无法打开扭蛋");
            }
         }
         else if(GameData.me.modelId == 4 && param1 && (param1.ItemKind1 == 2 || param1.ItemKind1 == 11))
         {
            if(param1.ItemKind1 == 2)
            {
               PromptControl.getInstance().autoDestroyText("角色已变成亡灵，无法使用该物品");
            }
            else if(param1.ItemKind1 == 11)
            {
               PromptControl.getInstance().autoDestroyText("角色已变成亡灵，无法打开扭蛋");
            }
         }
         else
         {
            if(param1.ItemKind2 == 50)
            {
               SummonMonsterControl.summonByItemId(param1.itemId,param1.index);
               return;
            }
            _loc2_ = int(GameData.me.slotID);
            _loc4_ = SoulModel.getInstance().getSoul(_loc2_);
            if(_loc4_ && _loc4_.ball.soulBallLv >= param1.levelLimit)
            {
               if(param1.ItemKind1 == 7)
               {
                  _loc5_ = getPropNum(param1,1);
                  if(FashionDataControl.getInstance().getEmptyStationCount() < _loc5_)
                  {
                     HintTextControl.getInstance().showMsgById(805);
                     return;
                  }
                  if(!OrbmentModule.getInstance().usePropCheck(param1))
                  {
                     HintTextControl.getInstance().showMsgById(2703,OrbmentModule.getInstance().openPanel);
                     return;
                  }
                  if(_loc5_ > 0)
                  {
                     PromptControl.getInstance().autoDestroyText("包裹里的时装请到装扮屋查看！");
                  }
               }
               if(param1.itemId == 22338)
               {
                  _loc6_ = "女性别";
                  if(GameData.me.sex == 0)
                  {
                     _loc6_ = "男性别";
                  }
                  _loc3_ = new PromptMsgCanCallBack("是否消耗1个<font color=\'#FF0000\'>" + param1.name + "</font>道具把当前角色性别转换为<font color=\'#FF0000\'>" + _loc6_ + "</font>？","提示",4);
                  _loc3_.yesLabel = "确定";
                  _loc3_.yesCallBack = doUseRenew;
                  _loc3_.noLabel = "取消";
                  PromptWindowControl.getInstance().prompt(_loc3_);
               }
               else
               {
                  doUseRenew();
               }
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("您的武魂等级不够，不能使用");
            }
         }
      }
      
      private function doUseRenew() : void
      {
         net.protocol.goods.Send.useRenew(m_useItem.index);
         addNewCD(m_useItem.itemId,false);
      }
      
      public function addNewCD(param1:int, param2:Boolean, param3:int = -1) : void
      {
         var _loc4_:PropBaseData = null;
         if(param3 < 0)
         {
            _loc4_ = GameData.g_propList.getProp(param1);
            addCD(param1,_loc4_.coolTime,param2);
            addCD("type" + _loc4_.coolType,_loc4_.coolCommonTime,param2);
         }
         else
         {
            addCD(param1,param3,param2);
         }
      }
      
      private function addCD(param1:*, param2:int, param3:Boolean) : void
      {
         if(!param3 && int(GameData.g_propCool.getValue(param1)) > 0)
         {
            return;
         }
         if(param2 > 0)
         {
            GameData.g_propCool.put(param1,param2 * 1000 + 500);
         }
      }
      
      private function useFitProp(param1:PropFitData) : void
      {
         net.protocol.goods.Send.useFit(param1.index,param1.ItemKind2);
      }
      
      public function tidyBackpack() : void
      {
         BackpackControl.getInstance().closeRelatedWindowWhenUpdateProp();
         net.protocol.goods.Send.sendSortPackage(1);
         Global.g_LocalEvents.dispatchEvent(new GameEvent("NEW_GUIDE_SORT_BACKPACK"));
      }
      
      public function getMaxLevel() : int
      {
         var _loc2_:PropBaseData = null;
         var _loc1_:int = 0;
         for each(_loc2_ in m_dic)
         {
            if(_loc2_)
            {
               if(_loc2_.ItemKind1 == 1 && _loc2_.ItemKind2 == 16)
               {
                  if(_loc2_.soulBallLv > _loc1_)
                  {
                     _loc1_ = int(_loc2_.soulBallLv);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      override public function getExtraStationWithItem(param1:int, param2:int) : int
      {
         var _loc3_:PropBaseData = GameData.g_propList.getProp(param1);
         if(_loc3_.ItemKind1 == 1 && _loc3_.ItemKind2 != 16)
         {
            return 0;
         }
         return super.getExtraStationWithItem(param1,param2);
      }
      
      private function onShowBatchUseItem(param1:PropBaseData) : void
      {
         if(m_panelBatch == null)
         {
            m_panelBatch = new BatchUseItem();
         }
         m_panelBatch.updateBuyProp(param1);
         m_panelBatch.show();
      }
   }
}

