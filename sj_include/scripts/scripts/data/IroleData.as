package data
{
   import control.buff.IBuffContainer;
   import data.baseData.RolePosData;
   import flash.events.IEventDispatcher;
   
   public interface IroleData extends IEventDispatcher, IDisplayData
   {
      
      function set elementHurtEffect(param1:int) : void;
      
      function get elementHurtEffect() : int;
      
      function set elementBuffEffect(param1:int) : void;
      
      function get elementBuffEffect() : int;
      
      function set social(param1:int) : void;
      
      function get social() : int;
      
      function get name() : String;
      
      function set name(param1:String) : void;
      
      function get account() : String;
      
      function set account(param1:String) : void;
      
      function get sex() : int;
      
      function set sex(param1:int) : void;
      
      function get classID() : int;
      
      function set classID(param1:int) : void;
      
      function get bioTypeID() : int;
      
      function set bioTypeID(param1:int) : void;
      
      function get panelDir() : int;
      
      function set panelDir(param1:int) : void;
      
      function get dir() : int;
      
      function set dir(param1:int) : void;
      
      function get pos() : RolePosData;
      
      function set pos(param1:RolePosData) : void;
      
      function get desPos() : RolePosData;
      
      function set desPos(param1:RolePosData) : void;
      
      function get MP() : Number;
      
      function set MP(param1:Number) : void;
      
      function get maxMP() : Number;
      
      function set maxMP(param1:Number) : void;
      
      function get maxHP() : Number;
      
      function set maxHP(param1:Number) : void;
      
      function get speedY() : Number;
      
      function set speedY(param1:Number) : void;
      
      function get speedX() : Number;
      
      function set speedX(param1:Number) : void;
      
      function get speedZ() : Number;
      
      function set speedZ(param1:Number) : void;
      
      function get level() : int;
      
      function set level(param1:int) : void;
      
      function get mapID() : int;
      
      function set mapID(param1:int) : void;
      
      function get actID() : int;
      
      function set actID(param1:int) : void;
      
      function get bTest() : Boolean;
      
      function set bTest(param1:Boolean) : void;
      
      function get curSkillID() : int;
      
      function set curSkillID(param1:int) : void;
      
      function get pauseTime() : int;
      
      function set pauseTime(param1:int) : void;
      
      function get buffActId() : int;
      
      function set buffActId(param1:int) : void;
      
      function get buffSuitId() : int;
      
      function set buffSuitId(param1:int) : void;
      
      function get buffSoulId() : int;
      
      function set buffSoulId(param1:int) : void;
      
      function get bodyEndure() : int;
      
      function set bodyEndure(param1:int) : void;
      
      function get buffContainer() : IBuffContainer;
      
      function set buffContainer(param1:IBuffContainer) : void;
      
      function set currentColorBuffID(param1:int) : void;
      
      function get currentColorBuffID() : int;
      
      function set currentStrokeBuffID(param1:int) : void;
      
      function get currentStrokeBuffID() : int;
      
      function get jumpSpeedX() : Number;
      
      function set jumpSpeedX(param1:Number) : void;
      
      function get isRemoveFromStage() : Boolean;
      
      function set isRemoveFromStage(param1:Boolean) : void;
      
      function get skillReleaseY() : int;
      
      function set skillReleaseY(param1:int) : void;
      
      function get skillReleaseX() : int;
      
      function set skillReleaseX(param1:int) : void;
      
      function get moveSpeedX() : int;
      
      function set moveSpeedX(param1:int) : void;
      
      function get moveSpeedY() : int;
      
      function set moveSpeedY(param1:int) : void;
      
      function get isRiding() : Boolean;
      
      function set isRiding(param1:Boolean) : void;
      
      function get suitWeaponId() : int;
      
      function set suitWeaponId(param1:int) : void;
      
      function get suitBodyId() : int;
      
      function set suitBodyId(param1:int) : void;
      
      function get avatarResId() : int;
      
      function get teamState() : int;
      
      function set teamState(param1:int) : void;
      
      function get isReal() : Boolean;
      
      function set isReal(param1:Boolean) : void;
      
      function set addHurtTime(param1:int) : void;
      
      function get addHurtTime() : int;
      
      function get startTime() : Number;
      
      function get waterProof() : int;
      
      function set waterProof(param1:int) : void;
      
      function get weaponSoul() : int;
      
      function set weaponSoul(param1:int) : void;
      
      function get isRideWater() : Boolean;
      
      function set isRideWater(param1:Boolean) : void;
      
      function get isChangeHeight() : Boolean;
      
      function set isChangeHeight(param1:Boolean) : void;
      
      function get curSkillSuit() : int;
      
      function set curSkillSuit(param1:int) : void;
   }
}

