package data
{
   import utils.StringUtil;
   
   public class SoulAvatarData
   {
      
      public var index:int;
      
      public var name:String;
      
      public var avatarName:String;
      
      public var bodyName:String;
      
      public var bodyX:int;
      
      public var bodyY:int;
      
      public var avatarFight:String;
      
      public var avatarX:int;
      
      public var gaineName:String;
      
      public var gaineX:int;
      
      public var gaineY:int;
      
      private var m_weaponX:int;
      
      private var m_weaponY:int;
      
      public var orbmentSkillX:int;
      
      public var orbmentSkillY:int;
      
      public var orbmentSkillDir:int;
      
      public var battleAvatar:String;
      
      public var circleBattleAvatar:String;
      
      public var smallCircleBattleAvatar:String;
      
      public var bodyLeftScale:int;
      
      public var bodyRightScale:int;
      
      public var zhanguiAvatar:String;
      
      private var m_weaponAvatar:String;
      
      private var m_weaponType:int;
      
      private var m_godWeaponRes:String;
      
      private var m_godWeaponX:int;
      
      private var m_godWeaponY:int;
      
      private var m_maskIdlePos:Array = [];
      
      private var m_maskWalkPos:Array = [];
      
      private var m_maskJumpPos:Array = [];
      
      private var m_skinPosition:Array = [];
      
      public function SoulAvatarData()
      {
         super();
      }
      
      public function get weaponY() : int
      {
         return this.m_weaponY;
      }
      
      public function get weaponX() : int
      {
         return this.m_weaponX;
      }
      
      public function get weaponAvatar() : String
      {
         return this.m_weaponAvatar;
      }
      
      public function get godWeaponRes() : String
      {
         return this.m_godWeaponRes;
      }
      
      public function get godWeaponX() : int
      {
         return this.m_godWeaponX;
      }
      
      public function get godWeaponY() : int
      {
         return this.m_godWeaponY;
      }
      
      public function get skinPosition() : Array
      {
         return this.m_skinPosition;
      }
      
      public function get maskIdlePos() : Array
      {
         return this.m_maskIdlePos;
      }
      
      public function get maskWalkPos() : Array
      {
         return this.m_maskWalkPos;
      }
      
      public function get maskJumpPos() : Array
      {
         return this.m_maskJumpPos;
      }
      
      public function set maskIdlePos(param1:Array) : void
      {
         this.m_maskIdlePos = param1;
      }
      
      public function set maskWalkPos(param1:Array) : void
      {
         this.m_maskWalkPos = param1;
      }
      
      public function set maskJumpPos(param1:Array) : void
      {
         this.m_maskJumpPos = param1;
      }
      
      public function get weaponType() : int
      {
         return this.m_weaponType;
      }
      
      public function readXML(param1:XML) : void
      {
         this.index = int(param1.attribute("Index"));
         this.name = param1.attribute("Name");
         this.avatarName = param1.attribute("AvatarName");
         this.bodyName = param1.attribute("BodyName");
         this.bodyX = int(param1.attribute("BodyX"));
         this.bodyY = int(param1.attribute("BodyY"));
         this.avatarFight = param1.attribute("AvatarFight");
         this.avatarX = int(param1.attribute("AvatarX"));
         this.orbmentSkillX = int(param1.attribute("OrbmentSkillX"));
         this.orbmentSkillY = int(param1.attribute("OrbmentSkillY"));
         this.orbmentSkillDir = int(param1.attribute("OrbmentSkillDir"));
         this.gaineName = param1.attribute("GaineName");
         this.gaineX = int(param1.attribute("GaineX"));
         this.gaineY = int(param1.attribute("GaineY"));
         this.battleAvatar = String(param1.attribute("BattleAvatar"));
         this.m_weaponAvatar = String(param1.attribute("WeaponRes"));
         this.m_weaponType = int(param1.attribute("WeaponType"));
         this.circleBattleAvatar = String(param1.attribute("CircleBattleAvatar"));
         this.smallCircleBattleAvatar = String(param1.attribute("samllCircleBattleAvatar"));
         this.m_weaponX = int(param1.attribute("WeaponX"));
         this.m_weaponY = int(param1.attribute("WeaponY"));
         this.m_godWeaponRes = param1.attribute("GodWeaponRes");
         this.m_godWeaponX = int(param1.attribute("GodWeaponX"));
         this.m_godWeaponY = int(param1.attribute("GodWeaponY"));
         this.m_skinPosition = StringUtil.extractStringToArrayArr(param1.attribute("SkinPosition"));
         this.m_maskIdlePos = StringUtil.extractStringToIntArray(param1.attribute("maskIdlePos"));
         this.m_maskWalkPos = StringUtil.extractStringToIntArray(param1.attribute("maskWalkPos"));
         this.m_maskJumpPos = StringUtil.extractStringToIntArray(param1.attribute("maskJumpPos"));
         this.zhanguiAvatar = this.bodyName;
         var _loc2_:int = int(param1.attribute("BodyScale"));
         if(_loc2_ == 0 || _loc2_ == 1)
         {
            this.bodyLeftScale = 1;
            this.bodyRightScale = 1;
         }
         else if(_loc2_ == -1)
         {
            this.bodyLeftScale = -1;
            this.bodyRightScale = -1;
         }
         else if(_loc2_ == -2)
         {
            this.bodyLeftScale = -1;
            this.bodyRightScale = 1;
         }
         else if(_loc2_ == 2)
         {
            this.bodyLeftScale = 1;
            this.bodyRightScale = -1;
         }
         else
         {
            this.bodyLeftScale = 1;
            this.bodyRightScale = 1;
         }
      }
   }
}

