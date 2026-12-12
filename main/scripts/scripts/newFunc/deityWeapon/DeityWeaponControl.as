package newFunc.deityWeapon
{
   import data.soul.DeityWeaponXmlData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import ui.soul.SoulControl;
   import utils.StringUtil;
   
   public class DeityWeaponControl
   {
      
      private static var m_instance:DeityWeaponControl;
      
      public var deityWeaponList:Array = [];
      
      public var weaponData:DeityWeaponData = new DeityWeaponData();
      
      public var inlayHole:int = 0;
      
      public var inlaySpecId:String = "";
      
      public var decomposeAlert:Boolean = false;
      
      public var luckBlueProtect:int = 0;
      
      public var blueProtect:int = 0;
      
      public var luckPurpleProtect:int = 0;
      
      public var purpleProtect:int = 0;
      
      private var m_makePanel:DeityWeaponMakePanel;
      
      private var m_outPanel:DeityWeaponOutOrbmentPanel;
      
      private var m_bagPanel:DeityWeaponBagPanel;
      
      private var m_selectSkillPanel:DeityWeaponSelectSkillPanel;
      
      public function DeityWeaponControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : DeityWeaponControl
      {
         if(!m_instance)
         {
            m_instance = new DeityWeaponControl();
         }
         return m_instance;
      }
      
      public function openMakePanel(param1:int, param2:int = 2) : void
      {
         if(!m_makePanel)
         {
            m_makePanel = new DeityWeaponMakePanel();
         }
         m_makePanel.soulId = param1;
         if(!m_makePanel.isPopUp)
         {
            m_makePanel.show();
            m_makePanel.switchTab(param2);
         }
      }
      
      public function closeMakePanel() : void
      {
         if(m_makePanel && m_makePanel.isPopUp)
         {
            m_makePanel.hide();
         }
      }
      
      public function openOutPanel(param1:Object) : void
      {
         if(!m_outPanel)
         {
            m_outPanel = new DeityWeaponOutOrbmentPanel();
         }
         m_outPanel.m_data = param1;
         if(!m_outPanel.isPopUp)
         {
            m_outPanel.show();
         }
      }
      
      public function closeOutPanel() : void
      {
         if(m_outPanel && m_outPanel.isPopUp)
         {
            m_outPanel.hide();
         }
      }
      
      public function openBagPanel() : void
      {
         if(!m_bagPanel)
         {
            m_bagPanel = new DeityWeaponBagPanel();
         }
         if(!m_bagPanel.isPopUp)
         {
            m_bagPanel.show();
         }
      }
      
      public function closeBagPanel() : void
      {
         if(m_bagPanel && m_bagPanel.isPopUp)
         {
            m_bagPanel.hide();
         }
      }
      
      public function openSelectSkillPanel() : void
      {
         if(!m_selectSkillPanel)
         {
            m_selectSkillPanel = new DeityWeaponSelectSkillPanel();
         }
         if(!m_selectSkillPanel.isPopUp)
         {
            m_selectSkillPanel.show();
         }
      }
      
      public function closeSelectSkillPanel() : void
      {
         if(m_selectSkillPanel && m_selectSkillPanel.isPopUp)
         {
            m_selectSkillPanel.hide();
         }
      }
      
      public function updateSelectPassiveList(param1:Array) : void
      {
         if(m_selectSkillPanel && m_selectSkillPanel.isPopUp)
         {
            m_selectSkillPanel.updatePanel(param1);
         }
      }
      
      public function addDeityWeapon(param1:String, param2:int, param3:int, param4:int, param5:int, param6:Array) : void
      {
         var _loc7_:DeityWeaponData = new DeityWeaponData();
         _loc7_.specId = param1;
         _loc7_.itemId = param2;
         _loc7_.isWear = param4;
         _loc7_.setQuality(param3);
         _loc7_.holeOpenCount = param5;
         _loc7_.orbmentList = param6;
         this.deityWeaponList.push(_loc7_);
      }
      
      public function removeDeityWeapon(param1:String) : void
      {
         var _loc2_:DeityWeaponData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.deityWeaponList.length)
         {
            _loc2_ = this.deityWeaponList[_loc3_];
            if(param1 == _loc2_.specId)
            {
               this.deityWeaponList.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
      
      public function getDeityWeaponList(param1:SoulSlotData) : Array
      {
         var _loc2_:Array = [];
         this.getDefaultDeityWeapon(param1);
         _loc2_.push(this.weaponData);
         this.getSoulDeityWeaponList(_loc2_,param1);
         _loc2_.sort(compare);
         return _loc2_;
      }
      
      public function getHoleDeityWeaponList(param1:SoulSlotData) : Array
      {
         var _loc3_:DeityWeaponData = null;
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         var _loc5_:Array = [];
         this.getDefaultDeityWeapon(param1);
         _loc2_.push(this.weaponData);
         this.getSoulDeityWeaponList(_loc2_,param1);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.quality >= 3)
            {
               _loc5_.push(_loc3_);
            }
            _loc4_++;
         }
         _loc5_.sort(compare);
         return _loc5_;
      }
      
      private function compare(param1:DeityWeaponData, param2:DeityWeaponData) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         if(param1.isDefault == param2.isDefault)
         {
            if(param1.isWear == param2.isWear)
            {
               if(param1.quality == param2.quality)
               {
                  if(param1.holeOpenCount == param2.holeOpenCount)
                  {
                     _loc4_ = param1.getInlayCount();
                     _loc3_ = param2.getInlayCount();
                     if(_loc4_ == _loc3_)
                     {
                        return param1.itemId - param2.itemId;
                     }
                     return _loc3_ - _loc4_;
                  }
                  return param2.holeOpenCount - param1.holeOpenCount;
               }
               return param2.quality - param1.quality;
            }
            return param2.isWear - param1.isWear;
         }
         return param2.isDefault - param1.isDefault;
      }
      
      public function getSoulDeityWeaponList(param1:Array, param2:SoulSlotData) : void
      {
         var _loc3_:DeityWeaponData = null;
         var _loc5_:DeityWeaponXmlData = null;
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < this.deityWeaponList.length)
         {
            _loc3_ = this.deityWeaponList[_loc4_];
            if(_loc3_)
            {
               _loc5_ = SoulModel.getInstance().getDeityWeapon().getValue(_loc3_.itemId);
               if(_loc5_ && _loc5_.soulId == param2.itemId)
               {
                  if(_loc3_.isWear == 1)
                  {
                     if(_loc3_.specId == param2.ball.deityWeaponId)
                     {
                        param1.push(_loc3_);
                     }
                  }
                  else
                  {
                     param1.push(_loc3_);
                  }
               }
            }
            _loc4_++;
         }
      }
      
      public function getDefaultDeityWeapon(param1:SoulSlotData) : DeityWeaponData
      {
         var _loc2_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(param1.itemId);
         if(_loc2_ && _loc2_.deityWeaponId > 0)
         {
            this.weaponData.specId = "";
            this.weaponData.itemId = _loc2_.deityWeaponId;
            if(param1.ball.deityWeaponId == "")
            {
               this.weaponData.isWear = 1;
            }
            else
            {
               this.weaponData.isWear = 0;
            }
            this.weaponData.isDefault = 1;
            this.weaponData.quality = param1.ball.quality;
            this.weaponData.holeOpenCount = param1.ball.deityWeaponHoleCount;
            this.weaponData.orbmentList = param1.ball.deityWeaponOrbmentList;
         }
         return undefined;
      }
      
      public function getWearDeityWeapon(param1:SoulSlotData) : DeityWeaponData
      {
         var _loc2_:DeityWeaponData = null;
         var _loc3_:int = 0;
         if(param1.ball.deityWeaponId == "")
         {
            return this.weaponData;
         }
         _loc3_ = 0;
         while(_loc3_ < this.deityWeaponList.length)
         {
            _loc2_ = this.deityWeaponList[_loc3_];
            if(_loc2_ && _loc2_.isWear == 1 && _loc2_.specId == param1.ball.deityWeaponId)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return undefined;
      }
      
      public function getDeityWeaponData(param1:String) : DeityWeaponData
      {
         var _loc2_:DeityWeaponData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.deityWeaponList.length)
         {
            _loc2_ = this.deityWeaponList[_loc3_];
            if(_loc2_.specId == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function changeWeaponWearSuit(param1:String, param2:int) : void
      {
         var _loc3_:DeityWeaponData = null;
         var _loc4_:int = 0;
         if(param1 == weaponData.specId)
         {
            this.weaponData.isWear = param2;
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < this.deityWeaponList.length)
            {
               _loc3_ = this.deityWeaponList[_loc4_];
               if(_loc3_.specId == param1)
               {
                  _loc3_.isWear = param2;
                  break;
               }
               _loc4_++;
            }
         }
      }
      
      public function getDeityWeaponBagList() : Array
      {
         var _loc2_:DeityWeaponData = null;
         var _loc3_:int = 0;
         var _loc1_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < this.deityWeaponList.length)
         {
            _loc2_ = this.deityWeaponList[_loc3_];
            if(_loc2_ && _loc2_.isWear == 0)
            {
               _loc1_.push(_loc2_);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function checkDeityWeaponExitPassiveSkill(param1:SoulSlotData) : Boolean
      {
         var _loc2_:DeityWeaponData = null;
         if(param1.ball.deityWeaponId != "")
         {
            _loc2_ = this.getDeityWeaponData(param1.ball.deityWeaponId);
            if(_loc2_)
            {
               return _loc2_.quality == 4;
            }
         }
         return false;
      }
      
      public function getMakeWeaponList(param1:int) : Array
      {
         var _loc2_:Array = [];
         for each(var _loc3_:DeityWeaponXmlData in SoulModel.getInstance().getDeityWeapon().content)
         {
            if(_loc3_.soulId == param1)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public function selectMakeWeapon(param1:int) : void
      {
         if(this.m_makePanel && this.m_makePanel.isPopUp)
         {
            this.m_makePanel.selectMakeWeapon(param1);
         }
      }
      
      public function selectHoleWeapon(param1:int) : void
      {
         if(this.m_makePanel && this.m_makePanel.isPopUp)
         {
            this.m_makePanel.selectHoleWeapon(param1,true);
         }
      }
      
      public function checkCanUseLuckItem(param1:int) : int
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         for each(var _loc3_:Object in SoulModel.getInstance().getDeityWeaponLuck().content)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               if(_loc3_["WeaponId"] !== "")
               {
                  _loc2_ = StringUtil.extractStringToIntArray(_loc3_["WeaponId"]);
                  if(_loc2_)
                  {
                     _loc4_ = 0;
                     while(_loc4_ < _loc2_.length)
                     {
                        if(param1 == int(_loc2_[_loc4_]))
                        {
                           return _loc3_["ItemId"];
                        }
                        _loc4_++;
                     }
                  }
               }
            }
         }
         return 0;
      }
      
      public function makeWeaponSuccess() : void
      {
         if(this.m_makePanel && this.m_makePanel.isPopUp)
         {
            this.m_makePanel.updateMaterial();
         }
      }
      
      public function decomposeWeaponSuccess(param1:String) : void
      {
         this.removeDeityWeapon(param1);
         SoulControl.getInstance().deityWeaponDecompose();
      }
      
      public function getHoleWeaponItemId(param1:DeityWeaponData, param2:SoulSlotData) : int
      {
         if(param1.isDefault == 1)
         {
            for each(var _loc3_:DeityWeaponXmlData in SoulModel.getInstance().getDeityWeapon().content)
            {
               if(_loc3_.soulId == param2.itemId)
               {
                  return _loc3_.weaponId;
               }
            }
            return undefined;
         }
         return param1.itemId;
      }
      
      public function getHoleWeaponItemCount(param1:int, param2:int, param3:String, param4:Boolean = false) : int
      {
         var _loc5_:DeityWeaponData = null;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < this.deityWeaponList.length)
         {
            _loc5_ = this.deityWeaponList[_loc7_];
            if(param3 != _loc5_.specId && _loc5_.isWear != 1 && _loc5_.isDefault != 1)
            {
               if(_loc5_.itemId == param1 && _loc5_.quality == param2 && !this.checkHoleInlayOrbment(_loc5_))
               {
                  if(!param4)
                  {
                     if(_loc5_.holeOpenCount == 0)
                     {
                        _loc6_++;
                     }
                  }
                  else
                  {
                     _loc6_++;
                  }
               }
            }
            _loc7_++;
         }
         return _loc6_;
      }
      
      public function checkHoleInlayOrbment(param1:DeityWeaponData) : Boolean
      {
         var _loc2_:int = 0;
         if(param1 && param1.orbmentList && param1.orbmentList.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.orbmentList.length)
            {
               if(param1.orbmentList[_loc2_] > 0)
               {
                  return true;
               }
               _loc2_++;
            }
         }
         return false;
      }
      
      public function getHoleStatus(param1:DeityWeaponData, param2:int) : int
      {
         var _loc3_:int = 1;
         if(param1.holeOpenCount < param2)
         {
            return 1;
         }
         if(param1.orbmentList[param2 - 1] > 0)
         {
            return 3;
         }
         return 2;
      }
      
      public function refreshHoleInfo() : void
      {
         if(this.m_makePanel && this.m_makePanel.isPopUp)
         {
            this.m_makePanel.refreshHoleWeaponList();
         }
      }
      
      public function refreshHoleInlayList() : void
      {
         if(this.m_makePanel && this.m_makePanel.isPopUp)
         {
            this.m_makePanel.refreshHoleList();
         }
      }
      
      public function updateDeityWeaponMaterial() : void
      {
         if(this.m_makePanel && this.m_makePanel.isPopUp)
         {
            this.m_makePanel.updateMaterial();
         }
      }
      
      public function refreshMakeProtect() : void
      {
         if(this.m_makePanel && this.m_makePanel.isPopUp)
         {
            this.m_makePanel.refreshMakeProtect();
         }
      }
   }
}

