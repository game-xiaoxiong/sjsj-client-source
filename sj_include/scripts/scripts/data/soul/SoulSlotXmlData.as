package data.soul
{
   import control.data.DataSoulAvatarControl;
   
   public class SoulSlotXmlData
   {
      
      public var name:String;
      
      public var itemId:int;
      
      public var intMax:int;
      
      public var group:int;
      
      public var index:int;
      
      public var desc:String;
      
      public var condition:String;
      
      public var activated:Boolean;
      
      public var fighted:Boolean;
      
      public var spiritParam:String;
      
      public var country:int;
      
      private var m_soulType:int;
      
      private var m_awakeItem:Array;
      
      public var soulSex:int;
      
      public var weaponType:int;
      
      public var soulInt:Array;
      
      public var startParam:Array;
      
      public var activeSkills:Array;
      
      public var talentSkills:Array;
      
      public var passiveSkills:Array;
      
      public var weaponKind:String;
      
      public var show:Boolean;
      
      public var selected:Boolean;
      
      public var isGPSoul:Boolean;
      
      private var m_lineArr:Array;
      
      private var m_slotLine:Array;
      
      private var m_preSlotArr:Array;
      
      private var m_realSlotIdArr:Array;
      
      private var m_awakeSkill:int;
      
      private var m_weaponGhostOpen:Boolean;
      
      private var m_iWalkerOpen:int;
      
      private var m_bIsLegend:Boolean;
      
      private var m_iMpMode:int;
      
      private var m_soulballExp:Array;
      
      private var m_soulballItem:Array;
      
      private var m_skinList:Array;
      
      private var m_awakeMode:int;
      
      private var m_awakeType:int;
      
      private var m_subType:int;
      
      private var m_rebirth:int;
      
      private var m_sealItem:int;
      
      private var m_IsGhost:int;
      
      public var runAndJump:Boolean;
      
      public var modelLayer:Boolean;
      
      private var m_hKeySkillId:int;
      
      public var hKeyCostItem:Array = [];
      
      public var triggerHSkill:Array = [];
      
      public var doubleHitTriggerHSkill:Boolean = false;
      
      public var hSkillProtect:int;
      
      public var extraSkillConsume:Array = [];
      
      public var personalityActKeyCode:Array = [];
      
      public var spSkillId:int;
      
      public var deityWeaponId:int;
      
      public var deityWeaponStartParam:Array = [];
      
      public var deityWeaponInt:Array = [];
      
      private var m_balanceRatio:Array = [];
      
      public var soulCastingItem:int;
      
      public var soulCastingSkill:Array = [];
      
      public var keyBuff:Array = [];
      
      public var actInt:Array;
      
      public var actType:int;
      
      public function SoulSlotXmlData()
      {
         super();
         this.fighted = false;
         this.activated = false;
         this.selected = false;
         this.show = false;
      }
      
      public function set balanceRatio(param1:Array) : void
      {
         this.m_balanceRatio = param1;
      }
      
      public function get balanceRatio() : Array
      {
         return this.m_balanceRatio;
      }
      
      public function set hKeySkillId(param1:int) : void
      {
         this.m_hKeySkillId = param1;
      }
      
      public function get hKeySkillId() : int
      {
         return this.m_hKeySkillId;
      }
      
      public function set isGhost(param1:int) : void
      {
         this.m_IsGhost = param1;
      }
      
      public function get isGhost() : int
      {
         return this.m_IsGhost;
      }
      
      public function set rebirth(param1:int) : void
      {
         this.m_rebirth = param1;
      }
      
      public function get rebirth() : int
      {
         return this.m_rebirth;
      }
      
      public function set sealItem(param1:int) : void
      {
         this.m_sealItem = param1;
      }
      
      public function get sealItem() : int
      {
         return this.m_sealItem;
      }
      
      public function set subType(param1:int) : void
      {
         this.m_subType = param1;
      }
      
      public function get subType() : int
      {
         return this.m_subType;
      }
      
      public function set soulballExp(param1:Array) : void
      {
         this.m_soulballExp = param1;
      }
      
      public function get soulballExp() : Array
      {
         return this.m_soulballExp;
      }
      
      public function set soulballItem(param1:Array) : void
      {
         this.m_soulballItem = param1;
      }
      
      public function get soulballItem() : Array
      {
         return this.m_soulballItem;
      }
      
      public function set isLegend(param1:Boolean) : void
      {
         this.m_bIsLegend = param1;
      }
      
      public function get isLegend() : Boolean
      {
         return this.m_bIsLegend;
      }
      
      public function set mpMode(param1:int) : void
      {
         this.m_iMpMode = param1;
      }
      
      public function get mpMode() : int
      {
         return this.m_iMpMode;
      }
      
      public function set skinList(param1:Array) : void
      {
         this.m_skinList = param1;
      }
      
      public function get skinList() : Array
      {
         return this.m_skinList;
      }
      
      public function set awakeMode(param1:int) : void
      {
         this.m_awakeMode = param1;
      }
      
      public function get awakeMode() : int
      {
         return this.m_awakeMode;
      }
      
      public function set awakeType(param1:int) : void
      {
         this.m_awakeType = param1;
      }
      
      public function get awakeType() : int
      {
         return this.m_awakeType;
      }
      
      public function set weaponGhostOpen(param1:Boolean) : void
      {
         this.m_weaponGhostOpen = param1;
      }
      
      public function get weaponGhostOpen() : Boolean
      {
         return this.m_weaponGhostOpen;
      }
      
      public function get awakeSkill() : int
      {
         return this.m_awakeSkill;
      }
      
      public function set awakeSkill(param1:int) : void
      {
         this.m_awakeSkill = param1;
      }
      
      public function get awakeItem() : Array
      {
         return this.m_awakeItem;
      }
      
      public function set awakeItem(param1:Array) : void
      {
         this.m_awakeItem = param1;
      }
      
      public function get soulType() : int
      {
         return this.m_soulType;
      }
      
      public function set soulType(param1:int) : void
      {
         this.m_soulType = param1;
      }
      
      public function checkCanAwake() : Boolean
      {
         if(this.m_awakeMode > 0)
         {
            return true;
         }
         if(this.m_awakeType == 4)
         {
            return true;
         }
         if(this.m_awakeType == 5)
         {
            return true;
         }
         if((this.m_soulType & 4) == 0)
         {
            return false;
         }
         return true;
      }
      
      public function get avatarSmall() : String
      {
         return DataSoulAvatarControl.getInstance().getSoulAvata(this.itemId).avatarName;
      }
      
      public function get avatarLarge() : String
      {
         return DataSoulAvatarControl.getInstance().getSoulAvata(this.itemId).bodyName;
      }
      
      public function get x() : int
      {
         return DataSoulAvatarControl.getInstance().getSoulAvata(this.itemId).bodyX;
      }
      
      public function get y() : int
      {
         return DataSoulAvatarControl.getInstance().getSoulAvata(this.itemId).bodyY;
      }
      
      public function get avatarFight() : String
      {
         return DataSoulAvatarControl.getInstance().getSoulAvata(this.itemId).avatarFight;
      }
      
      public function get avatarMX() : int
      {
         return DataSoulAvatarControl.getInstance().getSoulAvata(this.itemId).avatarX;
      }
      
      public function get lineArr() : Array
      {
         return this.m_lineArr;
      }
      
      public function getOneLine(param1:int) : Array
      {
         var _loc2_:Object = null;
         for each(_loc2_ in this.m_lineArr)
         {
            if(_loc2_.lineId == param1)
            {
               return _loc2_.lineArr;
            }
         }
         return null;
      }
      
      public function setLineArr(param1:Array) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         this.m_lineArr = param1;
         this.m_slotLine = [];
         this.m_preSlotArr = [];
         this.m_realSlotIdArr = [];
         for each(_loc2_ in param1)
         {
            _loc4_ = -1;
            for each(_loc3_ in _loc2_.lineArr)
            {
               _loc5_ = _loc3_ % 10;
               if(!this.m_slotLine[_loc5_])
               {
                  this.m_slotLine[_loc5_] = [];
               }
               (this.m_slotLine[_loc5_] as Array).push(_loc2_.lineId);
               this.m_preSlotArr[_loc3_] = _loc4_;
               _loc4_ = _loc3_;
               this.m_realSlotIdArr[_loc5_] = _loc3_;
            }
         }
      }
      
      public function getSlotLine(param1:int) : Array
      {
         if(!this.m_slotLine)
         {
            return null;
         }
         return this.m_slotLine[param1];
      }
      
      public function getPreSlot(param1:int) : int
      {
         if(Boolean(this.m_preSlotArr))
         {
            return this.m_preSlotArr[param1];
         }
         return -1;
      }
      
      public function getRealSlotId(param1:int) : int
      {
         if(Boolean(this.m_realSlotIdArr))
         {
            return this.m_realSlotIdArr[param1];
         }
         return 0;
      }
      
      public function get iWalkerOpen() : int
      {
         return this.m_iWalkerOpen;
      }
      
      public function set iWalkerOpen(param1:int) : void
      {
         this.m_iWalkerOpen = param1;
      }
   }
}

