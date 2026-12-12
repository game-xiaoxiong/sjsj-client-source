package data
{
   import flash.utils.ByteArray;
   
   public class ShootData
   {
      
      private var m_id:int;
      
      private var m_shootid:int;
      
      private var m_x:Number;
      
      private var m_y:Number;
      
      private var m_h:Number;
      
      private var m_dir:int;
      
      private var m_sendPlayerID:int;
      
      private var m_targetID:int;
      
      private var m_status:uint;
      
      private var m_hitDelayTime:int;
      
      private var m_attacked:Boolean;
      
      private var m_attackOne:int;
      
      private var m_shootType:int;
      
      private var m_hurtEffect:int;
      
      private var m_shootMovieID:int;
      
      public var shootCurMovieID:int;
      
      private var m_skinMovieId:Array;
      
      private var m_speedX:Number;
      
      private var m_speedY:Number;
      
      private var m_speedZ:Number;
      
      private var m_placeX:Number;
      
      private var m_placeY:Number;
      
      private var m_placeZ:Number;
      
      private var m_rangeX:Number;
      
      private var m_rangeY:Number;
      
      private var m_rangeZ:Number;
      
      private var m_rangeR:Number;
      
      private var m_hitSpace:uint;
      
      private var m_nextHitTime:int;
      
      private var m_lifecycle:int;
      
      private var m_numeration:int;
      
      private var m_disappearMoed:int;
      
      private var m_hittedAnyTarget:Boolean;
      
      public var quiverID:int;
      
      public var quiverTime:int;
      
      public var hitType:int;
      
      public var social:int;
      
      public var checkKey:String;
      
      public var checkAnswer:String;
      
      public var isHung:int;
      
      public var throwSubItem:int;
      
      public var subFlyItem:Array;
      
      public var disappearGroup:Array;
      
      public var disappearHitGroup:Array;
      
      public var changeRoleHeight:Array;
      
      public var blockArea:Array;
      
      public var showDelayTime:int;
      
      private var m_startHitDelay:int;
      
      public var destoryFlyItem:int;
      
      public var destoryFilyItemType:int;
      
      public var m_trajectory:int = 0;
      
      public var disappearDropId:Array;
      
      public var disappearDebuff:Array;
      
      public var callFlyItemPath:Array;
      
      public var hitAutoCastSkillId:int = 0;
      
      public var destoryEvent:Array;
      
      public var checkAction:Array;
      
      public var checkActionAppear:Array;
      
      public var buffPos:Array;
      
      public var hitNextBuff:Array;
      
      public var isPosMap:Boolean;
      
      public var movieScale:Number = 0;
      
      public var flyTarget:Object;
      
      public var isBlockMove:Boolean;
      
      private var m_showTime:int;
      
      private var m_removeShoot:int;
      
      public var duration:Array;
      
      public var canHurtGround:Boolean = false;
      
      public var canAtkUpBuff:Boolean = false;
      
      public var attackDown:Boolean;
      
      public var hasHeight:Boolean = false;
      
      public var hitTurnDir:Boolean = false;
      
      public var notMeColor:Boolean = false;
      
      public var shootFlip:Boolean = false;
      
      public var noHeight:Boolean = false;
      
      public var roleHeight:Boolean = false;
      
      public var floorLayer:Boolean = false;
      
      public var floorUp:Boolean = false;
      
      public var hitActNext:Boolean = false;
      
      public var blockAction:Boolean = false;
      
      public var blockAttackAction:Boolean = false;
      
      public var addHurtTime:int;
      
      public var cacheInitPoint:Boolean;
      
      public var disappearHitBlock:Boolean;
      
      public var hurtMoveLens:Array;
      
      public var hitStop:int;
      
      public var damageDelay:Array;
      
      public var hitStopTime:int;
      
      private var m_hurtAction:int;
      
      private var m_hurtActionTime:int;
      
      public var hitCompleteSkillId:int;
      
      public var isBack:int;
      
      public var pauseCalculateLifeCycle:Array;
      
      public var destoryMixAndCreate:Array;
      
      public var flyItemHitGatherEnemy:Array;
      
      public var rangeExpand:Array;
      
      public var rangeExpandTimes:int;
      
      public var bindFlyitem:int;
      
      public var skinHurtEffect:Array;
      
      public function ShootData()
      {
         super();
      }
      
      public function get trajectory() : int
      {
         return this.m_trajectory;
      }
      
      public function set trajectory(param1:int) : void
      {
         this.m_trajectory = param1;
      }
      
      public function set skinMovie(param1:Array) : void
      {
         this.m_skinMovieId = param1;
      }
      
      public function getSkinMovieId(param1:int) : int
      {
         var _loc2_:int = 0;
         if(Boolean(this.m_skinMovieId) && this.m_skinMovieId.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < this.m_skinMovieId.length)
            {
               if(this.m_skinMovieId[_loc2_][0] == param1)
               {
                  return this.m_skinMovieId[_loc2_][1];
               }
               _loc2_++;
            }
         }
         return 0;
      }
      
      public function getSkinHurtEffect(param1:int) : int
      {
         var _loc2_:int = 0;
         if(Boolean(this.skinHurtEffect) && this.skinHurtEffect.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < this.skinHurtEffect.length)
            {
               if(this.skinHurtEffect[_loc2_][0] == param1)
               {
                  return this.skinHurtEffect[_loc2_][1];
               }
               _loc2_++;
            }
         }
         return 0;
      }
      
      public function get showTime() : int
      {
         return this.m_showTime;
      }
      
      public function set showTime(param1:int) : void
      {
         this.m_showTime = param1;
      }
      
      public function get removeShoot() : int
      {
         return this.m_removeShoot;
      }
      
      public function set removeShoot(param1:int) : void
      {
         this.m_removeShoot = param1;
      }
      
      public function get hurtActionTime() : int
      {
         return this.m_hurtActionTime;
      }
      
      public function set hurtActionTime(param1:int) : void
      {
         this.m_hurtActionTime = param1;
      }
      
      public function get hurtAction() : int
      {
         return this.m_hurtAction;
      }
      
      public function set hurtAction(param1:int) : void
      {
         this.m_hurtAction = param1;
      }
      
      public function get hurtEffect() : int
      {
         var _loc1_:int = 0;
         if(this.shootCurMovieID > 0)
         {
            _loc1_ = this.getSkinHurtEffect(this.shootCurMovieID);
            if(_loc1_ > 0)
            {
               return _loc1_;
            }
         }
         return this.m_hurtEffect;
      }
      
      public function set hurtEffect(param1:int) : void
      {
         this.m_hurtEffect = param1;
      }
      
      public function get hitDelayTime() : int
      {
         return this.m_hitDelayTime;
      }
      
      public function set hitDelayTime(param1:int) : void
      {
         this.m_hitDelayTime = param1;
      }
      
      public function get hittedAnyTarget() : Boolean
      {
         return this.m_hittedAnyTarget;
      }
      
      public function set hittedAnyTarget(param1:Boolean) : void
      {
         this.m_hittedAnyTarget = param1;
      }
      
      public function get shootid() : int
      {
         return this.m_shootid;
      }
      
      public function set shootid(param1:int) : void
      {
         this.m_shootid = param1;
      }
      
      public function get shootType() : int
      {
         return this.m_shootType;
      }
      
      public function set shootType(param1:int) : void
      {
         this.m_shootType = param1;
      }
      
      public function get status() : uint
      {
         return this.m_status;
      }
      
      public function set status(param1:uint) : void
      {
         this.m_status = param1;
      }
      
      public function get hitSpace() : uint
      {
         return this.m_hitSpace;
      }
      
      public function set hitSpace(param1:uint) : void
      {
         this.m_hitSpace = param1;
      }
      
      public function get nextHitTime() : int
      {
         return this.m_nextHitTime;
      }
      
      public function set nextHitTime(param1:int) : void
      {
         this.m_nextHitTime = param1;
      }
      
      public function get sendPlayerID() : int
      {
         return this.m_sendPlayerID;
      }
      
      public function set sendPlayerID(param1:int) : void
      {
         this.m_sendPlayerID = param1;
      }
      
      public function get targetPlayerID() : int
      {
         return this.m_targetID;
      }
      
      public function set targetPlayerID(param1:int) : void
      {
         this.m_targetID = param1;
      }
      
      public function get hitTestMode() : int
      {
         return this.m_numeration;
      }
      
      public function set hitTestMode(param1:int) : void
      {
         this.m_numeration = param1;
      }
      
      public function get disappearMoed() : int
      {
         return this.m_disappearMoed;
      }
      
      public function set disappearMoed(param1:int) : void
      {
         this.m_disappearMoed = param1;
      }
      
      public function get attackOne() : int
      {
         return this.m_attackOne;
      }
      
      public function set attackOne(param1:int) : void
      {
         this.m_attackOne = param1;
      }
      
      public function get attacked() : Boolean
      {
         return this.m_attacked;
      }
      
      public function set attacked(param1:Boolean) : void
      {
         this.m_attacked = param1;
      }
      
      public function get lifecycle() : int
      {
         return this.m_lifecycle;
      }
      
      public function set lifecycle(param1:int) : void
      {
         this.m_lifecycle = param1;
      }
      
      public function get rangeR() : Number
      {
         return this.m_rangeR;
      }
      
      public function set rangeR(param1:Number) : void
      {
         this.m_rangeR = param1;
      }
      
      public function get rangeZ() : Number
      {
         return this.m_rangeZ;
      }
      
      public function set rangeZ(param1:Number) : void
      {
         this.m_rangeZ = param1;
      }
      
      public function get rangeY() : Number
      {
         return this.m_rangeY;
      }
      
      public function set rangeY(param1:Number) : void
      {
         this.m_rangeY = param1;
      }
      
      public function get rangeX() : Number
      {
         return this.m_rangeX;
      }
      
      public function set rangeX(param1:Number) : void
      {
         this.m_rangeX = param1;
      }
      
      public function get speedZ() : Number
      {
         return this.m_speedZ;
      }
      
      public function set speedZ(param1:Number) : void
      {
         this.m_speedZ = param1;
      }
      
      public function get speedY() : Number
      {
         return this.m_speedY;
      }
      
      public function set speedY(param1:Number) : void
      {
         this.m_speedY = param1;
      }
      
      public function get speedX() : Number
      {
         return this.m_speedX;
      }
      
      public function set speedX(param1:Number) : void
      {
         this.m_speedX = param1;
      }
      
      public function get shootMovieID() : int
      {
         return this.m_shootMovieID;
      }
      
      public function set shootMovieID(param1:int) : void
      {
         this.m_shootMovieID = param1;
      }
      
      public function get dir() : int
      {
         return this.m_dir;
      }
      
      public function set dir(param1:int) : void
      {
         this.m_dir = param1;
      }
      
      public function get y() : Number
      {
         return this.m_y;
      }
      
      public function set y(param1:Number) : void
      {
         this.m_y = param1;
      }
      
      public function get x() : Number
      {
         return this.m_x;
      }
      
      public function set x(param1:Number) : void
      {
         this.m_x = param1;
      }
      
      public function get h() : Number
      {
         return this.m_h;
      }
      
      public function set h(param1:Number) : void
      {
         this.m_h = param1;
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function set id(param1:int) : void
      {
         this.m_id = param1;
      }
      
      public function get placeX() : Number
      {
         return this.m_placeX;
      }
      
      public function set placeX(param1:Number) : void
      {
         this.m_placeX = param1;
      }
      
      public function get placeY() : Number
      {
         return this.m_placeY;
      }
      
      public function set placeY(param1:Number) : void
      {
         this.m_placeY = param1;
      }
      
      public function get placeZ() : Number
      {
         return this.m_placeZ;
      }
      
      public function set placeZ(param1:Number) : void
      {
         this.m_placeZ = param1;
      }
      
      public function clone() : ShootData
      {
         var _loc1_:ShootData = new ShootData();
         _loc1_.id = this.m_id;
         _loc1_.shootid = this.m_shootid;
         _loc1_.x = this.m_x;
         _loc1_.y = this.m_y;
         _loc1_.h = this.m_h;
         _loc1_.dir = this.m_dir;
         _loc1_.sendPlayerID = this.m_sendPlayerID;
         _loc1_.status = this.m_status;
         _loc1_.hitDelayTime = this.m_hitDelayTime;
         _loc1_.attacked = this.m_attacked;
         _loc1_.attackOne = this.m_attackOne;
         _loc1_.shootType = this.m_shootType;
         _loc1_.hurtEffect = this.m_hurtEffect;
         _loc1_.shootMovieID = this.m_shootMovieID;
         _loc1_.skinMovie = this.m_skinMovieId;
         _loc1_.speedX = this.m_speedX;
         _loc1_.speedY = this.m_speedY;
         _loc1_.speedZ = this.m_speedZ;
         _loc1_.placeX = this.m_placeX;
         _loc1_.placeY = this.m_placeY;
         _loc1_.placeZ = this.m_placeZ;
         _loc1_.rangeX = this.m_rangeX;
         _loc1_.rangeY = this.m_rangeY;
         _loc1_.rangeZ = this.m_rangeZ;
         _loc1_.rangeR = this.m_rangeR;
         _loc1_.rangeExpand = this.rangeExpand;
         _loc1_.rangeExpandTimes = this.rangeExpandTimes;
         _loc1_.bindFlyitem = this.bindFlyitem;
         _loc1_.hitSpace = this.m_hitSpace;
         _loc1_.lifecycle = this.m_lifecycle;
         _loc1_.hurtAction = this.m_hurtAction;
         _loc1_.hurtActionTime = this.m_hurtActionTime;
         _loc1_.hitTestMode = this.m_numeration;
         _loc1_.disappearMoed = this.m_disappearMoed;
         _loc1_.hittedAnyTarget = this.m_hittedAnyTarget;
         _loc1_.quiverID = this.quiverID;
         _loc1_.quiverTime = this.quiverTime;
         _loc1_.hitType = this.hitType;
         _loc1_.isHung = this.isHung;
         _loc1_.destoryFlyItem = this.destoryFlyItem;
         _loc1_.destoryFilyItemType = this.destoryFilyItemType;
         _loc1_.throwSubItem = this.throwSubItem;
         _loc1_.showDelayTime = this.showDelayTime;
         _loc1_.startHitDelay = this.startHitDelay;
         _loc1_.trajectory = this.trajectory;
         _loc1_.floorLayer = this.floorLayer;
         _loc1_.floorUp = this.floorUp;
         _loc1_.blockAction = this.blockAction;
         _loc1_.blockAttackAction = this.blockAttackAction;
         _loc1_.disappearDropId = this.disappearDropId;
         _loc1_.disappearDebuff = this.disappearDebuff;
         _loc1_.callFlyItemPath = this.callFlyItemPath;
         _loc1_.hitAutoCastSkillId = this.hitAutoCastSkillId;
         _loc1_.movieScale = this.movieScale;
         _loc1_.cacheInitPoint = this.cacheInitPoint;
         _loc1_.addHurtTime = this.addHurtTime;
         _loc1_.isBlockMove = this.isBlockMove;
         _loc1_.notMeColor = this.notMeColor;
         _loc1_.shootFlip = this.shootFlip;
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeObject(this.duration);
         _loc2_.position = 0;
         _loc1_.duration = _loc2_.readObject();
         _loc2_.position = 0;
         _loc2_.writeObject(this.subFlyItem);
         _loc2_.position = 0;
         _loc1_.subFlyItem = _loc2_.readObject();
         _loc1_.canHurtGround = this.canHurtGround;
         _loc1_.canAtkUpBuff = this.canAtkUpBuff;
         _loc1_.attackDown = this.attackDown;
         _loc1_.hasHeight = this.hasHeight;
         _loc1_.noHeight = this.noHeight;
         _loc1_.roleHeight = this.roleHeight;
         _loc1_.hitActNext = this.hitActNext;
         _loc1_.checkAnswer = this.checkAnswer;
         _loc1_.checkKey = this.checkKey;
         _loc1_.hitStop = this.hitStop;
         _loc1_.damageDelay = this.damageDelay;
         _loc1_.hitCompleteSkillId = this.hitCompleteSkillId;
         _loc1_.isBack = this.isBack;
         _loc2_ = new ByteArray();
         _loc2_.writeObject(this.hurtMoveLens);
         _loc2_.position = 0;
         _loc1_.hurtMoveLens = _loc2_.readObject();
         _loc1_.showTime = this.showTime;
         _loc1_.removeShoot = this.removeShoot;
         _loc1_.disappearGroup = this.disappearGroup;
         _loc1_.disappearHitGroup = this.disappearHitGroup;
         _loc1_.changeRoleHeight = this.changeRoleHeight;
         _loc1_.blockArea = this.blockArea;
         _loc1_.destoryMixAndCreate = this.destoryMixAndCreate;
         _loc1_.pauseCalculateLifeCycle = this.pauseCalculateLifeCycle;
         _loc1_.flyItemHitGatherEnemy = this.flyItemHitGatherEnemy;
         _loc1_.disappearHitBlock = this.disappearHitBlock;
         _loc1_.destoryEvent = this.destoryEvent;
         _loc1_.checkAction = this.checkAction;
         _loc1_.checkActionAppear = this.checkActionAppear;
         _loc1_.hitNextBuff = this.hitNextBuff;
         _loc1_.buffPos = this.buffPos;
         _loc1_.isPosMap = this.isPosMap;
         _loc1_.skinHurtEffect = this.skinHurtEffect;
         return _loc1_;
      }
      
      public function get startHitDelay() : int
      {
         return this.m_startHitDelay;
      }
      
      public function set startHitDelay(param1:int) : void
      {
         this.m_startHitDelay = param1;
      }
   }
}

