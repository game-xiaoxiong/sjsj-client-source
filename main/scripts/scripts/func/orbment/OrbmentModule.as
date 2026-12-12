package func.orbment
{
   import cfg.Global;
   import control.MoneyControl;
   import control.prompt.PromptWindowControl;
   import data.ButtonLogCfg;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import event.LocalEvent;
   import func.OrbmentStoneActivity.OrbmentStoneControl;
   import func.gradualOpen.GradualOpenModule;
   import func.mallActivity.orbmentQuickBuy.MallOrbmentControl;
   import func.mission.MissionModule;
   import func.newOrbment.NewOrbmentControl;
   import func.orbment.skill.OrbmentSkillConfig;
   import func.orbment.skill.OrbmentSkillPanel;
   import net.protocol.orbment.Send;
   import ui.prompt.PromptControl;
   import ui.soul.soulInfo.weaponSoul.SoulTreasureControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class OrbmentModule
   {
      
      private static var g_instance:OrbmentModule;
      
      public static const SEPITH_ID_START:int = 30;
      
      public static const SEPITH_TYPE_COUNT:int = 7;
      
      public static const SEPITH_TYPE_ATTR_COUNT:int = 14;
      
      public static const STONE_TYPE_COUNT:int = 7;
      
      public static const ORBMENT_FEFRESH_ALL:int = 0;
      
      public static const ORBMENT_FEFRESH_SYNTH:int = 1;
      
      public static const ORBMENT_FEFRESH_INLAY:int = 2;
      
      public static const ORBMENT_FEFRESH_HOLE:int = 3;
      
      public static const ORBMENT_REFRESH_ANIMATION:int = 4;
      
      public static const ORBMENT_REFRESH_COUNT:int = 5;
      
      public static var Orbment_Guide:int;
      
      public static var Is_InGuide:Boolean;
      
      public static var Orbment__resolveTimes:int;
      
      public static const SEPITH_NAME:Array = ["Fla_OrangeSepith_Png","Fla_BlueSepith_Png","Fla_RedSepith_Png","Fla_GreenSepith_Png","Fla_PurpleSepith_Png","Fla_YellowSepith_Png","Fla_WhiteSepith_Png"];
      
      public static const STONE_NAME:Array = ["Fla_OrangeStone_Png","Fla_BlueStone_Png","Fla_RedStone_Png","Fla_GreenStone_Png","Fla_PurpleStone_Png","Fla_YellowStone_Png","Fla_WhiteStone_Png"];
      
      public static const ATTR_NAME:Array = ["Fla_OrangeAttr_Png","Fla_BlueAttr_Png","Fla_RedAttr_Png","Fla_GreenAttr_Png","Fla_PurpleAttr_Png","Fla_YellowAttr_Png","Fla_WhiteAttr_Png"];
      
      public static const STONE_LIMIT_NAME:Array = ["无","地","水","火","风","暗","电","冰","土","未","未","未","未","未","霜"];
      
      public var orbmentUseWay:int;
      
      public var cacheorbmentUseGet:String;
      
      private var m_panelData:OrbmentPanelData;
      
      private var m_OrbmentPanel:OrbmentPanel;
      
      private var m_itemCountArr:Array;
      
      private var m_orbmentSkillPanel:OrbmentSkillPanel;
      
      private var m_selectedSlot:int;
      
      private var m_animationTween:OrbmentAnimationTween;
      
      private var m_currentEquipSkill:int;
      
      private var m_currentSkillArr:Array;
      
      private var m_hasNewSkill:Boolean;
      
      private var m_backUpItemArr:Array;
      
      private var m_hasBackUp:Boolean;
      
      private var m_itemResolveCountArr:Array;
      
      public function OrbmentModule()
      {
         super();
         if(g_instance)
         {
            throw new Error("OrbmentModel是单例");
         }
         initData();
      }
      
      public static function getInstance() : OrbmentModule
      {
         if(g_instance == null)
         {
            g_instance = new OrbmentModule();
         }
         return g_instance;
      }
      
      public static function calculateLine(param1:PropBaseData) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc4_:int = int(param1.itemId);
         var _loc3_:Array = param1.orbmentSlotList;
         var _loc2_:Array = getLineCountArr(_loc3_,_loc4_);
         if(_loc2_)
         {
            param1.getLineCountArr(_loc2_);
         }
      }
      
      private static function getLineCountArr(param1:Array, param2:int) : Array
      {
         var _loc11_:Object = null;
         var _loc12_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc8_:OneOrbmentStone = null;
         var _loc3_:int = 0;
         var _loc13_:int = 0;
         var _loc9_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(param2);
         if(!_loc9_)
         {
            return null;
         }
         var _loc7_:Array = _loc9_.lineArr;
         if(!param1 || !_loc7_)
         {
            return null;
         }
         var _loc10_:Array = [];
         for each(_loc11_ in _loc7_)
         {
            _loc12_ = _loc11_.lineArr;
            if(!_loc10_[_loc11_.lineId])
            {
               _loc10_[_loc11_.lineId] = [];
            }
            _loc4_ = 0;
            while(_loc4_ < _loc12_.length)
            {
               _loc5_ = _loc12_[_loc4_] % 10;
               _loc6_ = param1[_loc5_];
               if(_loc6_ && _loc6_.item != 0)
               {
                  _loc8_ = OrbmentConfig.getInstance().getStoneById(_loc6_.item);
                  if(_loc8_)
                  {
                     _loc3_ = 1;
                     while(_loc3_ <= 14)
                     {
                        _loc13_ = _loc8_.getAttrByColor(_loc3_);
                        if(_loc13_ > 0)
                        {
                           _loc10_[_loc11_.lineId][_loc3_] = int(_loc10_[_loc11_.lineId][_loc3_]) + _loc13_;
                        }
                        _loc3_++;
                     }
                  }
               }
               _loc4_++;
            }
         }
         return _loc10_;
      }
      
      private function initData() : void
      {
         m_itemCountArr = [];
         m_itemResolveCountArr = [];
         m_panelData = new OrbmentPanelData();
         m_animationTween = new OrbmentAnimationTween();
      }
      
      public function getStoneCountByType(param1:int) : int
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         if(param1 > 0)
         {
            if(this.m_itemCountArr[param1])
            {
               return (this.m_itemCountArr[param1] as Array).length;
            }
            return 0;
         }
         for each(_loc2_ in this.m_itemCountArr)
         {
            _loc3_ += _loc2_.length;
         }
         return _loc3_;
      }
      
      public function getStoneIdByTypeAndIndex(param1:int, param2:int) : int
      {
         var _loc9_:Array = null;
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         _loc9_ = null;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         if(param1 > 0)
         {
            _loc9_ = OrbmentModule.getInstance().sortOrbmentList(param1);
            if(_loc9_)
            {
               return _loc9_[param2];
            }
            return 0;
         }
         _loc4_ = [];
         _loc6_ = 1;
         while(_loc6_ <= 7)
         {
            _loc9_ = [];
            if(m_itemCountArr[_loc6_])
            {
               _loc9_ = m_itemCountArr[_loc6_];
            }
            _loc8_ = 0;
            while(_loc8_ < _loc9_.length)
            {
               _loc4_.push(_loc9_[_loc8_]);
               _loc8_++;
            }
            _loc6_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length - 1)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc4_.length - 1)
            {
               if(_loc4_[_loc7_] < _loc4_[_loc7_ + 1])
               {
                  _loc3_ = int(_loc4_[_loc7_]);
                  _loc4_[_loc7_] = _loc4_[_loc7_ + 1];
                  _loc4_[_loc7_ + 1] = _loc3_;
               }
               _loc7_++;
            }
            _loc5_++;
         }
         return _loc4_[param2];
      }
      
      public function sortOrbmentList(param1:*) : Array
      {
         var _loc5_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         if(m_itemCountArr[param1])
         {
            _loc5_ = m_itemCountArr[param1];
            _loc3_ = 0;
            while(_loc3_ < _loc5_.length - 1)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc5_.length - 1)
               {
                  if(_loc5_[_loc4_] < _loc5_[_loc4_ + 1])
                  {
                     _loc2_ = int(_loc5_[_loc4_]);
                     _loc5_[_loc4_] = _loc5_[_loc4_ + 1];
                     _loc5_[_loc4_ + 1] = _loc2_;
                  }
                  _loc4_++;
               }
               _loc3_++;
            }
            return _loc5_;
         }
         return [];
      }
      
      public function getResolveStoneIdByTypeAndIndex(param1:int, param2:int) : int
      {
         var _loc3_:Array = null;
         if(param1 > 0)
         {
            if(this.m_itemResolveCountArr[param1])
            {
               return this.m_itemResolveCountArr[param1][param2];
            }
            return 0;
         }
         for each(_loc3_ in this.m_itemResolveCountArr)
         {
            if(_loc3_.length > param2)
            {
               return _loc3_[param2];
            }
            param2 -= _loc3_.length;
         }
         return 0;
      }
      
      public function getResolveStoneCountByType(param1:int) : int
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         if(param1 > 0)
         {
            if(this.m_itemResolveCountArr[param1])
            {
               return (this.m_itemResolveCountArr[param1] as Array).length;
            }
            return 0;
         }
         for each(_loc2_ in this.m_itemResolveCountArr)
         {
            _loc3_ += _loc2_.length;
         }
         return _loc3_;
      }
      
      public function receiveNewData(param1:int, param2:int, param3:Boolean = true) : void
      {
         var _loc5_:OneOrbmentStone = null;
         var _loc8_:int = 0;
         var _loc7_:OneOrbmentSynth = null;
         var _loc10_:String = null;
         var _loc13_:String = null;
         var _loc14_:SoulSlotData = null;
         var _loc12_:String = null;
         var _loc9_:String = null;
         var _loc4_:Array = null;
         var _loc6_:int = int(GameData.g_orbmentList[param1]);
         GameData.g_orbmentList[param1] = param2;
         if(m_hasBackUp && param3)
         {
            this.m_backUpItemArr[param1] = param2;
         }
         var _loc11_:PropBaseData = GameData.g_propList.getProp(param1);
         if(!_loc11_)
         {
            PromptControl.getInstance().debugText("收到不存在的星魂物品数量:" + param1);
            return;
         }
         if(param2 > 9000)
         {
            PromptControl.getInstance().autoDestroyText(_loc11_.name + "星魂碎片数目快达上限：" + param2 + "/9999");
         }
         if(_loc6_ == 0)
         {
            if(param2 != 0 && _loc11_.ItemKind2 == 41)
            {
               if(param2 > 0)
               {
                  OrbmentConfig.getInstance().getNewStone(param1);
               }
               _loc5_ = OrbmentConfig.getInstance().getStoneById(param1);
               _loc7_ = OrbmentConfig.getInstance().getSynthDataByTargetId(param1);
               if(_loc5_)
               {
                  _loc8_ = _loc5_.color;
                  if(!this.m_itemCountArr[_loc8_])
                  {
                     this.m_itemCountArr[_loc8_] = [param1];
                  }
                  else
                  {
                     (this.m_itemCountArr[_loc8_] as Array).push(param1);
                  }
                  if(param1 < 8000 && _loc7_ != null)
                  {
                     if(_loc7_.decomposeList[0].id != 0)
                     {
                        if(!this.m_itemResolveCountArr[_loc8_])
                        {
                           this.m_itemResolveCountArr[_loc8_] = [param1];
                        }
                        else
                        {
                           (this.m_itemResolveCountArr[_loc8_] as Array).push(param1);
                        }
                     }
                  }
               }
            }
         }
         else if(param2 == 0 && _loc11_.ItemKind2 == 41)
         {
            _loc5_ = OrbmentConfig.getInstance().getStoneById(param1);
            if(_loc5_)
            {
               _loc8_ = _loc5_.color;
               if(this.m_itemCountArr[_loc8_])
               {
                  (this.m_itemCountArr[_loc8_] as Array).splice((this.m_itemCountArr[_loc8_] as Array).indexOf(param1),1);
               }
               if(this.m_itemResolveCountArr[_loc8_])
               {
                  (this.m_itemResolveCountArr[_loc8_] as Array).splice((this.m_itemResolveCountArr[_loc8_] as Array).indexOf(param1),1);
               }
            }
         }
         if(_loc6_ > param2)
         {
            _loc10_ = _loc11_.name + "|" + param1;
            _loc13_ = "未知";
            switch(orbmentUseWay - 1)
            {
               case 0:
                  _loc13_ = "合成";
                  break;
               case 1:
                  _loc13_ = "孔升级";
               case 2:
                  _loc13_ = "星魂石升级";
            }
            _loc14_ = SoulModel.getInstance().curShowSoul;
            _loc12_ = "";
            _loc9_ = "";
            if(_loc14_)
            {
               if(_loc14_.ball.soulRebirth > 0)
               {
                  _loc9_ = "转·";
               }
               _loc12_ = _loc9_ + _loc14_.ball.name + "|" + _loc14_.ball.specId;
            }
            _loc4_ = new Array({
               "lineId":ServerList.lineId,
               "uid":GameData.me.id,
               "soulName":_loc12_,
               "userName":GameData.me.name,
               "date":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "orbmentUse":_loc10_,
               "way":_loc13_,
               "count":_loc6_ - param2,
               "getItem":cacheorbmentUseGet
            });
            ReportLogUtils.send(_loc4_,"orbmentFragmentUse");
         }
      }
      
      public function recoverItemData(param1:int, param2:int) : void
      {
         var _loc3_:OneOrbmentStone = null;
         var _loc5_:int = 0;
         GameData.g_orbmentList[param1] = param2;
         var _loc4_:PropBaseData = GameData.g_propList.getProp(param1);
         if(!_loc4_)
         {
            PromptControl.getInstance().debugText("收到不存在的星魂物品数量:" + param1);
            return;
         }
         if(_loc4_.ItemKind2 == 41)
         {
            _loc3_ = OrbmentConfig.getInstance().getStoneById(param1);
            if(_loc3_)
            {
               _loc5_ = _loc3_.color;
               if(!this.m_itemCountArr[_loc5_])
               {
                  this.m_itemCountArr[_loc5_] = [param1];
               }
               else
               {
                  (this.m_itemCountArr[_loc5_] as Array).push(param1);
               }
               if(!this.m_itemResolveCountArr[_loc5_])
               {
                  this.m_itemResolveCountArr[_loc5_] = [param1];
               }
               else
               {
                  (this.m_itemResolveCountArr[_loc5_] as Array).push(param1);
               }
            }
         }
      }
      
      public function recheckItemCountArr() : void
      {
         var _loc1_:Array = null;
         OrbmentConfig.getInstance().recheckSynthArr();
         this.m_panelData.checkInlayMaxPage();
         this.m_panelData.checkSynthMaxPage();
         for each(_loc1_ in m_itemCountArr)
         {
            _loc1_.sort();
         }
         NewOrbmentControl.getInstance().receiveOrbmentCountChanged();
         MallOrbmentControl.getInstance().updatePanel();
         OrbmentStoneControl.getInstance().updateCrystalPanel();
         this.refresh(5);
      }
      
      public function backUpItemArr() : void
      {
         var _loc1_:String = null;
         if(m_hasBackUp)
         {
            return;
         }
         this.m_backUpItemArr = [];
         for(_loc1_ in GameData.g_orbmentList)
         {
            this.m_backUpItemArr[int(_loc1_)] = GameData.g_orbmentList[int(_loc1_)];
         }
         m_hasBackUp = true;
      }
      
      public function recoverItemArr() : void
      {
         var _loc2_:int = 0;
         var _loc1_:String = null;
         if(!m_hasBackUp)
         {
            return;
         }
         m_hasBackUp = false;
         _loc2_ = 1;
         while(_loc2_ < 7)
         {
            GameData.g_orbmentList[int(_loc2_ * 1000)] = 0;
            _loc2_++;
         }
         this.m_itemCountArr = [];
         for(_loc1_ in this.m_backUpItemArr)
         {
            this.receiveNewData(int(_loc1_),m_backUpItemArr[_loc1_]);
         }
         this.m_backUpItemArr = [];
         this.recheckItemCountArr();
      }
      
      public function getItemNum(param1:int) : int
      {
         return GameData.g_orbmentList[param1];
      }
      
      public function usePropCheck(param1:PropBaseData, param2:int = 1) : Boolean
      {
         var _loc4_:int = 0;
         var _loc7_:Array = null;
         var _loc5_:Array = null;
         var _loc3_:PropBaseData = null;
         var _loc6_:int = 0;
         if(param1.ItemKind1 == 7)
         {
            _loc7_ = (param1 as PropFitData).descString;
            for each(var _loc8_:String in _loc7_)
            {
               _loc5_ = _loc8_.split(",");
               if(_loc5_.length == 2)
               {
                  _loc4_ = int(_loc5_[0]);
                  _loc3_ = GameData.g_propList.getProp(_loc4_);
                  param2 = int(_loc5_[1]);
                  if(_loc3_ && _loc3_.ItemKind1 == 15)
                  {
                     if(!usePropCheck(_loc3_,param2))
                     {
                        return false;
                     }
                  }
                  if(_loc3_ && _loc3_.ItemKind1 == 25)
                  {
                     SoulTreasureControl.getInstance.setUseSmeltValue();
                  }
               }
               else if(_loc5_.length == 1)
               {
                  param2 = int(_loc5_[0]);
                  _loc6_ = 1;
                  while(_loc6_ < 8)
                  {
                     _loc4_ = _loc6_ * 1000;
                     if(int(GameData.g_orbmentList[_loc4_]) + param2 > 9999)
                     {
                        return false;
                     }
                     _loc6_++;
                  }
                  return true;
               }
            }
            return true;
         }
         if(param1.ItemKind1 == 15)
         {
            _loc4_ = int(param1.itemId);
            return int(GameData.g_orbmentList[_loc4_]) + param2 <= param1.maxHeapNum;
         }
         return true;
      }
      
      public function checkCanSynth(param1:int) : int
      {
         var _loc2_:OneOrbmentSynth = OrbmentConfig.getInstance().getOrbmentSynthById(param1);
         if(_loc2_)
         {
            return _loc2_.checkCanSynth();
         }
         return 3;
      }
      
      public function checkCanInlay(param1:int) : int
      {
         return this.checkCanInlayForAll(param1,this.m_panelData.slotId,this.m_selectedSlot);
      }
      
      public function checkCanInlayForAll(param1:int, param2:int, param3:int) : int
      {
         var _loc13_:Array = null;
         var _loc12_:int = 0;
         var _loc5_:Object = null;
         var _loc7_:OneOrbmentStone = null;
         var _loc11_:Array = null;
         var _loc8_:int = 0;
         if(param3 == 0)
         {
            return 1;
         }
         var _loc14_:SoulSlotData = SoulModel.getInstance().getSoul(param2);
         if(!_loc14_)
         {
            return 2;
         }
         var _loc10_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc14_.ball.itemId);
         var _loc6_:Array = _loc14_.ball.orbmentSlotList;
         var _loc9_:OneOrbmentSlot = OrbmentSoulLineConfig.getInstance().getSlotData(_loc14_.ball.itemId,param3);
         var _loc4_:OneOrbmentStone = OrbmentConfig.getInstance().getStoneById(param1);
         if(!_loc6_)
         {
            return 6;
         }
         _loc5_ = _loc6_[param3];
         if(!_loc5_)
         {
            return 6;
         }
         if(_loc5_.item != 0)
         {
            if(param1 == 0)
            {
               return 0;
            }
         }
         if(param1 == 0 && _loc5_.item == 0)
         {
            return 10;
         }
         if(!_loc9_)
         {
            return 3;
         }
         if(!_loc4_)
         {
            return 4;
         }
         if(_loc9_.limit != 0 && _loc4_.color != _loc9_.limit)
         {
            return 5;
         }
         if(_loc5_.level < _loc4_.level)
         {
            if(_loc5_.level == 0)
            {
               return 11;
            }
            return 7;
         }
         if(_loc5_.item != 0)
         {
            if(_loc5_.item == param1)
            {
               return 8;
            }
            _loc7_ = OrbmentConfig.getInstance().getStoneById(_loc5_.item);
            if(_loc7_.groupId == _loc4_.groupId)
            {
               return 0;
            }
         }
         if(_loc14_.ball.hasGetOrbmentInfo)
         {
            if(!_loc14_.ball.hasCalculateLineItem)
            {
               _loc13_ = [];
               _loc8_ = 1;
               while(_loc8_ <= 7)
               {
                  _loc5_ = _loc6_[_loc8_];
                  _loc4_ = OrbmentConfig.getInstance().getStoneById(_loc5_.item);
                  if(_loc4_)
                  {
                     _loc11_ = _loc10_.getSlotLine(_loc8_);
                     for each(_loc12_ in _loc11_)
                     {
                        if(!_loc13_[_loc12_])
                        {
                           _loc13_[_loc12_] = [];
                        }
                        _loc13_[_loc12_][_loc4_.groupId] = true;
                     }
                  }
                  _loc8_++;
               }
               _loc14_.ball.setLineItemArr(_loc13_);
            }
            _loc13_ = _loc14_.ball.getLineItemArr();
            _loc11_ = _loc10_.getSlotLine(param3);
            _loc4_ = OrbmentConfig.getInstance().getStoneById(param1);
            for each(_loc12_ in _loc11_)
            {
               if(_loc13_[_loc12_] && _loc13_[_loc12_][_loc4_.groupId])
               {
                  return 9;
               }
            }
         }
         return 0;
      }
      
      public function checkCanLevelUpBySoulSlotIdAndOrbmentSlotId(param1:int, param2:int) : int
      {
         var _loc11_:SoulSlotXmlData = null;
         var _loc10_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:Object = null;
         if(param2 == 0)
         {
            return 1;
         }
         var _loc9_:SoulSlotData = SoulModel.getInstance().getSoul(param1);
         if(!_loc9_)
         {
            return 2;
         }
         var _loc4_:Array = _loc9_.ball.orbmentSlotList;
         if(!_loc4_)
         {
            return 3;
         }
         var _loc3_:Object = _loc9_.ball.orbmentSlotList[param2];
         if(!_loc3_)
         {
            return 3;
         }
         var _loc6_:OneOrbmentSlot = OrbmentSoulLineConfig.getInstance().getSlotData(_loc9_.ball.itemId,param2);
         if(_loc9_.ball.soulBallLv < _loc6_.openLevel)
         {
            return 6;
         }
         if(_loc6_.linkOrder % 10 >= 3)
         {
            _loc11_ = GameData.g_soulKeyBox.getValue(_loc9_.ball.itemId);
            _loc10_ = int(_loc11_.getRealSlotId(param2));
            _loc7_ = int(_loc11_.getPreSlot(_loc10_));
            if(_loc7_ != -1 && (!_loc4_[int(_loc7_ % 10)] || _loc4_[int(_loc7_ % 10)].level == 0))
            {
               return 7;
            }
         }
         var _loc8_:Array = OrbmentSoulLineConfig.getInstance().getSoulLevelUpCostByLinkOrder(_loc6_.linkOrder,_loc3_.level + 1);
         for each(_loc5_ in _loc8_)
         {
            if(_loc5_.id >= 1 && _loc5_.id <= 4)
            {
               if(_loc5_.id == 2)
               {
                  if(MoneyControl.getInstance().getMoneyByType(2) + MoneyControl.getInstance().getMoneyByType(1) < _loc5_.count)
                  {
                     return 4;
                  }
               }
               else if(MoneyControl.getInstance().getMoneyByType(_loc5_.id) < _loc5_.count)
               {
                  return 4;
               }
            }
            else if(OrbmentModule.getInstance().getItemNum(_loc5_.id) < _loc5_.count)
            {
               return 5;
            }
         }
         return 0;
      }
      
      public function checkCanLevelUp() : int
      {
         return this.checkCanLevelUpBySoulSlotIdAndOrbmentSlotId(this.m_panelData.slotId,this.m_selectedSlot);
      }
      
      public function get panelData() : OrbmentPanelData
      {
         if(!m_panelData)
         {
            m_panelData = new OrbmentPanelData();
         }
         return this.m_panelData;
      }
      
      public function changeSlot(param1:int) : void
      {
         var _loc2_:PromptMessageSaveOrbment = null;
         if(this.m_panelData.slotId == param1)
         {
            return;
         }
         if(this.checkShouldSave())
         {
            _loc2_ = new PromptMessageSaveOrbment(4,[param1]);
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         this.m_panelData.slotId = param1;
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(param1);
         if(_loc3_ && !_loc3_.ball.hasGetOrbmentInfo)
         {
            Send.requestSoulOrbmentInfo(param1);
         }
         this.m_selectedSlot = 1;
         this.m_hasNewSkill = false;
         this.refresh(0);
      }
      
      public function openPanel() : void
      {
         NewOrbmentControl.getInstance().openOrbmentPanel();
      }
      
      public function synthPageChange(param1:int) : void
      {
         this.m_panelData.changeSynthPage(param1);
         this.refresh(1);
      }
      
      public function requestSynth() : void
      {
         if(this.m_panelData.nowSynthId != 0)
         {
            PromptControl.getInstance().autoDestroyText("正在等待之前的合成结束");
            return;
         }
         var _loc1_:int = this.checkCanSynth(this.m_panelData.synthSelected);
         switch(_loc1_)
         {
            case 0:
               Send.requestUpdateOrbmentSynth(this.m_panelData.synthSelected);
               this.m_panelData.nowSynthId = this.m_panelData.synthSelected;
               this.startAnimation(0);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("星魂碎片不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("铜币不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("没有选定要合成的物品");
         }
      }
      
      public function selectSynth(param1:int) : void
      {
         this.m_panelData.synthSelected = param1;
         this.refresh(1);
      }
      
      public function selectInlay(param1:int) : void
      {
         if(this.m_panelData.inlaySelected != param1)
         {
            this.m_panelData.inlaySelected = param1;
            this.refresh(2);
         }
      }
      
      public function unSelectInlay(param1:int) : void
      {
         if(this.m_panelData.inlaySelected == param1)
         {
            this.m_panelData.inlaySelected = 0;
            this.refresh(2);
         }
      }
      
      public function refresh(param1:int = 0) : void
      {
         if(m_OrbmentPanel && m_OrbmentPanel.isPopUp)
         {
            m_OrbmentPanel.refresh(param1);
         }
         this.refreshSkillPanel();
      }
      
      public function receiveSynthResult(param1:int, param2:int) : void
      {
         if(this.m_panelData.nowSynthId == param1)
         {
            this.m_panelData.nowSynthId = 0;
            switch(param2)
            {
               case 0:
                  PromptControl.getInstance().autoDestroyText("合成成功");
                  break;
               case 1:
                  PromptControl.getInstance().autoDestroyText("合成失败");
                  break;
               case 20:
                  PromptControl.getInstance().autoDestroyText("星魂功能未开启");
                  break;
               default:
                  PromptControl.getInstance().autoDestroyText("合成失败");
            }
         }
      }
      
      public function setSynthKind(param1:int) : void
      {
         this.m_panelData.synthKind = param1;
         this.refresh(1);
      }
      
      public function setInlayKind(param1:int) : void
      {
         this.m_panelData.inlayKind = param1;
         this.refresh(2);
      }
      
      public function setCurrentPanel(param1:int) : void
      {
         var _loc2_:PromptMessageSaveOrbment = null;
         if(this.m_panelData.currentShowType == param1)
         {
            return;
         }
         if(this.checkShouldSave())
         {
            _loc2_ = new PromptMessageSaveOrbment(2,[param1]);
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         this.m_panelData.currentShowType = param1;
         switch(param1 - 1)
         {
            case 0:
               this.m_panelData.synthSelected;
               break;
            case 1:
               this.m_selectedSlot = 1;
               break;
            case 2:
               this.m_selectedSlot = 1;
         }
         this.m_panelData.inlayKind = 0;
         this.m_panelData.synthKind = 0;
         this.m_hasNewSkill = false;
         this.refresh(0);
      }
      
      public function changeToHoleView() : void
      {
         var _loc1_:PromptMessageSaveOrbment = null;
         if(this.checkShouldSave())
         {
            _loc1_ = new PromptMessageSaveOrbment(5);
            PromptWindowControl.getInstance().prompt(_loc1_);
            return;
         }
         this.m_panelData.currentShowType = 3;
         this.m_panelData.inlayKind = 0;
         this.m_panelData.synthKind = 0;
         this.refresh(0);
      }
      
      public function changeInlayPage(param1:int) : void
      {
         this.m_panelData.changeInlayPage(this.m_panelData.currentInlayPage + param1);
         this.refresh(2);
      }
      
      public function setSelectedSlot(param1:int) : void
      {
         if(this.m_selectedSlot != param1)
         {
            this.m_selectedSlot = param1;
            this.refresh(this.m_panelData.currentShowType);
         }
      }
      
      public function get selectedSlot() : int
      {
         return this.m_selectedSlot;
      }
      
      public function get currentSelectedSlotObj() : Object
      {
         var _loc1_:SoulSlotData = null;
         if(this.m_selectedSlot != 0)
         {
            _loc1_ = SoulModel.getInstance().getSoul(this.m_panelData.slotId);
            if(_loc1_ && _loc1_.ball.hasGetOrbmentInfo)
            {
               if(_loc1_.ball.orbmentSlotList)
               {
                  return _loc1_.ball.orbmentSlotList[this.m_selectedSlot];
               }
            }
         }
         return null;
      }
      
      public function requestLevelUpForAll(param1:int, param2:int) : void
      {
         var _loc3_:int = this.checkCanLevelUpBySoulSlotIdAndOrbmentSlotId(param1,param2 % 10);
         switch(_loc3_)
         {
            case 0:
               Send.requestSoulOrbmentUpgrade(param1,param2);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("还没有选择插槽");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("没有选择武魂");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("武魂的星魂信息未获得");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("铜币不足");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("星魂碎片不足");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("武魂等级不够");
               break;
            case 7:
               PromptControl.getInstance().autoDestroyText("前置插槽未开");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("未知错误，无法升级");
         }
      }
      
      public function requestLevelUp() : void
      {
         var _loc1_:int = this.checkCanLevelUp();
         switch(_loc1_)
         {
            case 0:
               Send.requestSoulOrbmentUpgrade(this.m_panelData.slotId,this.realSelectedSlot);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("还没有选择插槽");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("没有选择武魂");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("武魂的星魂信息未获得");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("铜币不足");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("星魂碎片不足");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("武魂等级不够");
               break;
            case 7:
               PromptControl.getInstance().autoDestroyText("前置插槽未开");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("未知错误，无法升级");
         }
      }
      
      public function requestSetItem(param1:int) : void
      {
         var _loc2_:int = this.requestSetItemForAll(param1,this.m_panelData.slotId,this.m_selectedSlot);
         if(_loc2_ == 0)
         {
            this.refresh(2);
         }
      }
      
      public function requestSetItemForAll(param1:int, param2:int, param3:int) : int
      {
         var _loc7_:Array = null;
         var _loc4_:int = 0;
         var _loc8_:SoulSlotData = null;
         var _loc9_:Object = null;
         var _loc5_:int = 0;
         var _loc6_:int;
         switch(_loc6_ = this.checkCanInlayForAll(param1,param2,param3))
         {
            case 0:
               m_hasNewSkill = false;
               _loc7_ = this.checkOrbmentSkillForAll(param1,param2,param3);
               _loc4_ = int(_loc7_[0]);
               this.m_hasNewSkill = _loc7_[1];
               _loc8_ = SoulModel.getInstance().getSoul(param2);
               _loc8_.ball.backUpInfo();
               this.backUpItemArr();
               _loc9_ = _loc8_.ball.orbmentSlotList[param3];
               if(_loc9_)
               {
                  _loc5_ = int(_loc9_.item);
                  _loc8_.ball.receiveOrbmentSlotItem(param3,param1);
                  if(_loc5_ != 0)
                  {
                     OrbmentModule.getInstance().receiveNewData(_loc5_,this.getItemNum(_loc5_) + 1,false);
                  }
                  if(param1 != 0)
                  {
                     OrbmentModule.getInstance().receiveNewData(param1,this.getItemNum(param1) - 1,false);
                  }
                  this.recheckItemCountArr();
                  _loc8_.ball.orbmentSkill = _loc4_;
               }
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("还没有选择插槽");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("没有选择武魂");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("当前插槽不存在");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("当前星魂石不存在");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("该星魂石不符合颜色限定");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("未收到武魂星魂信息");
               break;
            case 7:
               PromptControl.getInstance().autoDestroyText("星魂石等级高于插槽等级");
               break;
            case 8:
               PromptControl.getInstance().autoDestroyText("星盘上已经镶嵌了这种星魂石了");
               break;
            case 9:
               PromptControl.getInstance().autoDestroyText("同一条线上已经有同种类的星魂石");
               break;
            case 10:
               PromptControl.getInstance().autoDestroyText("插槽上没有星魂石，无法拆下");
               break;
            case 11:
               PromptControl.getInstance().autoDestroyText("插槽未开封，请先开封再嵌入星魂石");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("未知错误，无法镶嵌");
         }
         return _loc6_;
      }
      
      public function requestSave() : void
      {
      }
      
      public function receiveSetItemResult(param1:int, param2:int) : void
      {
         this.panelData.isSetItem = false;
         switch(param2)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("保存成功");
               NewOrbmentControl.getInstance().closeWakeUpHint();
               NewOrbmentControl.getInstance().closeImprintHint();
               break;
            case 11:
               PromptControl.getInstance().autoDestroyText("在该位置无武魂");
               break;
            case 12:
               PromptControl.getInstance().autoDestroyText("无该石头");
               break;
            case 13:
               PromptControl.getInstance().autoDestroyText("星魂石等级高于插槽等级");
               break;
            case 14:
               PromptControl.getInstance().autoDestroyText("该星魂石不符合颜色限定");
               break;
            case 15:
               PromptControl.getInstance().autoDestroyText("同一条线上已经有同种类的星魂石");
               break;
            case 20:
               PromptControl.getInstance().autoDestroyText("星魂系统未开放");
               break;
            case 21:
               PromptControl.getInstance().debugText("正在冷却中");
         }
      }
      
      private function checkOrbmentSkillForAll(param1:int, param2:int, param3:int) : Array
      {
         var _loc4_:* = null;
         var _loc6_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:SoulSlotData = SoulModel.getInstance().getSoul(param2);
         if(!_loc13_.ball.hasCalculateLine)
         {
            calculateLine(_loc13_.ball);
         }
         var _loc7_:Array = _loc13_.ball.lineCountArr;
         var _loc9_:Array = [];
         _loc6_ = 1;
         while(_loc6_ <= 3)
         {
            if(_loc7_[_loc6_])
            {
               _loc9_[_loc6_] = _loc7_[_loc6_].concat();
            }
            _loc6_++;
         }
         var _loc10_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc13_.ball.itemId);
         if(!_loc10_)
         {
            return [0,false];
         }
         var _loc11_:Array = _loc10_.getSlotLine(param3);
         if(!_loc11_)
         {
            return [0,false];
         }
         var _loc5_:OneOrbmentStone = OrbmentConfig.getInstance().getStoneById(_loc13_.ball.orbmentSlotList[param3].item);
         var _loc8_:OneOrbmentStone = OrbmentConfig.getInstance().getStoneById(param1);
         for each(_loc12_ in _loc11_)
         {
            _loc6_ = 1;
            while(_loc6_ <= 7)
            {
               if(_loc5_ && _loc5_.getAttrByColor(_loc6_) != 0)
               {
                  _loc9_[_loc12_][_loc6_] = int(_loc9_[_loc12_][_loc6_]) - _loc5_.getAttrByColor(_loc6_);
               }
               if(_loc8_ && _loc8_.getAttrByColor(_loc6_) != 0)
               {
                  _loc9_[_loc12_][_loc6_] = int(_loc9_[_loc12_][_loc6_]) + _loc8_.getAttrByColor(_loc6_);
               }
               _loc6_++;
            }
         }
         return OrbmentSkillConfig.getInstance().checkBestSkill(_loc7_,_loc9_,_loc13_.ball.orbmentSkill,param1);
      }
      
      private function checkOrbmentSkill(param1:int) : Array
      {
         return this.checkOrbmentSkillForAll(param1,this.m_panelData.slotId,this.m_selectedSlot);
      }
      
      private function get realSelectedSlot() : int
      {
         var _loc1_:int = 0;
         var _loc2_:SoulSlotData = SoulModel.getInstance().getSoul(this.m_panelData.slotId);
         if(_loc2_)
         {
            return int(_loc2_.ball.itemId * 10 + this.m_selectedSlot);
         }
         return 0;
      }
      
      private function startAnimation(param1:int) : void
      {
         m_animationTween.start(param1);
      }
      
      public function get animationCount() : int
      {
         return this.m_animationTween.animationCount;
      }
      
      public function get hasAnimation() : Boolean
      {
         return this.m_animationTween.isInAnimation;
      }
      
      public function get animationType() : int
      {
         return this.m_animationTween.animationType;
      }
      
      public function requestOrbmentInfo(param1:int) : void
      {
         Send.requestSoulOrbmentInfo(param1);
      }
      
      public function get currentEquipSkill() : int
      {
         return this.m_currentEquipSkill;
      }
      
      public function set currentEquipSkill(param1:int) : void
      {
         this.m_currentEquipSkill = param1;
      }
      
      public function requestEquipSkill(param1:int) : void
      {
         Send.requestSoulOrbmentActiveSkill(this.m_panelData.slotId,param1);
      }
      
      public function setCanShowSkillArr(param1:Array) : void
      {
         m_currentSkillArr = param1;
      }
      
      public function get currentSkillArr() : Array
      {
         return this.m_currentSkillArr;
      }
      
      public function get hasNewSkill() : Boolean
      {
         return this.m_hasNewSkill;
      }
      
      public function set hasNewSkill(param1:Boolean) : void
      {
         this.m_hasNewSkill = param1;
      }
      
      public function showSkillPanel() : void
      {
         var _loc1_:PromptMessageSaveOrbment = null;
         if(this.checkShouldSave())
         {
            _loc1_ = new PromptMessageSaveOrbment(1);
            PromptWindowControl.getInstance().prompt(_loc1_);
            return;
         }
         if(!m_orbmentSkillPanel)
         {
            m_orbmentSkillPanel = new OrbmentSkillPanel();
         }
         this.m_hasNewSkill = false;
         this.refresh(2);
         var _loc2_:SoulSlotData = SoulModel.getInstance().getSoul(this.m_panelData.slotId);
         if(_loc2_)
         {
            if(!_loc2_.ball.hasCalculateLine)
            {
               calculateLine(_loc2_.ball);
            }
            m_orbmentSkillPanel.show();
            m_orbmentSkillPanel.resetSkillData(_loc2_);
         }
      }
      
      public function hideSkillPanel() : void
      {
         if(this.m_orbmentSkillPanel && this.m_orbmentSkillPanel.isPopUp)
         {
            this.m_orbmentSkillPanel.hide();
         }
      }
      
      public function refreshSkillPanel() : void
      {
         var _loc1_:SoulSlotData = null;
         if(this.m_orbmentSkillPanel && this.m_orbmentSkillPanel.isPopUp)
         {
            _loc1_ = SoulModel.getInstance().getSoul(this.m_panelData.slotId);
            if(!_loc1_.ball.hasCalculateLine)
            {
               calculateLine(_loc1_.ball);
            }
            m_orbmentSkillPanel.resetSkillData(_loc1_);
         }
      }
      
      public function checkShouldSave() : Boolean
      {
         var _loc1_:SoulSlotData = SoulModel.getInstance().getSoul(this.m_panelData.slotId);
         if(_loc1_)
         {
            return _loc1_.ball.checkNeedToSave();
         }
         return false;
      }
      
      public function clearBackUp() : void
      {
         this.recoverItemArr();
         var _loc1_:SoulSlotData = SoulModel.getInstance().getSoul(this.m_panelData.slotId);
         if(_loc1_)
         {
            _loc1_.ball.recover();
         }
      }
      
      public function closeOrbmentPanel() : void
      {
         var _loc1_:PromptMessageSaveOrbment = null;
         if(this.checkShouldSave())
         {
            _loc1_ = new PromptMessageSaveOrbment(3);
            PromptWindowControl.getInstance().prompt(_loc1_);
            return;
         }
         if(this.m_OrbmentPanel)
         {
            this.m_OrbmentPanel.hide();
         }
      }
      
      public function isItemFull(param1:int, param2:int) : Boolean
      {
         var _loc3_:PropBaseData = GameData.g_propList.getProp(param1);
         if(_loc3_.ItemKind1 == 15)
         {
            if(int(GameData.g_orbmentList[param1]) + param2 > _loc3_.maxHeapNum)
            {
               return true;
            }
         }
         return false;
      }
   }
}

