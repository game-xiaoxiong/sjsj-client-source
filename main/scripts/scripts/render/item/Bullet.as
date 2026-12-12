package render.item
{
   import control.IRenderControl;
   import control.KeyControl;
   import control.MessageControl;
   import control.buff.BuffControl;
   import control.buff.client.BuffLimitAllAction;
   import control.data.DataMonsterControl;
   import control.load.IBitmapDataHolder;
   import control.map.MapGridControl;
   import control.player.ActionControl;
   import control.player.MoveAllPlayerControl;
   import control.player.RoleBulletControl;
   import control.player.me.SkillMeActControl;
   import control.skill.HitTestCampManage;
   import data.GameData;
   import data.IActionDataHolder;
   import data.IroleData;
   import data.RoleData;
   import data.ShootData;
   import data.map.MonsterInfo;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.setTimeout;
   import func.soulSkin.SoulSkinControl;
   import net.protocol.game.Send;
   import render.IRenderItem;
   import render.cell.CellGraphicsWrapper;
   import render.cell.ICell;
   import utils.ColorTool;
   import utils.DateManage;
   import utils.HashMap;
   import utils.HitTestMath;
   
   public class Bullet extends Sprite implements IRenderItem
   {
      
      private static const MAX_BULLET_ACTION:int = 4;
      
      public static const STATE_START:int = 0;
      
      public static const STATE_FLY:int = 1;
      
      public static const STATE_BOOM:int = 2;
      
      public static const STATE_END:int = 3;
      
      public static const DISPAIR_MODE_HIT:int = 1;
      
      public static const DISPAIR_MODE_LIFECYCLE:int = 2;
      
      private var m_body:ICell;
      
      private var m_shape:Shape;
      
      private var m_bitmapDataHolder:IBitmapDataHolder;
      
      private var m_actionDataHolder:IActionDataHolder;
      
      private var m_renderManager:IRenderControl;
      
      private var m_data:ShootData;
      
      private var m_allActionDatas:Array;
      
      private var m_currentLifeStep:int = -1;
      
      private var m_showTime:int;
      
      private var m_blockBuff:BuffLimitAllAction;
      
      private var m_counter:int;
      
      private var m_callFlyItem:Boolean;
      
      private var m_pauseCalculateLifeCycle:Boolean;
      
      private var m_destoryNeedSys:Boolean;
      
      private var m_sendCreate:Boolean;
      
      private var m_sendHitGather:Boolean;
      
      private var m_sendHitBlockArea:Boolean;
      
      private var m_frameCount:int;
      
      private var m_createTime:Number;
      
      private var m_destoryEvent:Boolean;
      
      public function Bullet(param1:ShootData, param2:IBitmapDataHolder, param3:IActionDataHolder, param4:IRenderControl)
      {
         super();
         m_data = param1;
         m_renderManager = param4;
         m_bitmapDataHolder = param2;
         m_actionDataHolder = param3;
         m_showTime = m_data.showTime;
         init();
         m_createTime = DateManage.getInstance().getTime().time;
      }
      
      public function get uniqueID() : int
      {
         return m_data.id;
      }
      
      private function init() : void
      {
         var i:int;
         var roleData:RoleData;
         var _dis:int;
         var _shootMovieID:int;
         var _skinMovieId:int;
         var m_monInfo:MonsterInfo;
         var param:Array;
         var startDown:*;
         mouseChildren = false;
         mouseEnabled = false;
         this.m_counter = 0;
         this.m_sendCreate = false;
         this.m_sendHitGather = false;
         this.m_callFlyItem = false;
         this.m_destoryNeedSys = false;
         this.m_pauseCalculateLifeCycle = false;
         this.m_sendHitBlockArea = false;
         this.m_destoryEvent = false;
         if(this.m_data.callFlyItemPath && this.m_data.callFlyItemPath.length > 0)
         {
            this.m_callFlyItem = true;
         }
         m_shape = new Shape();
         addChild(m_shape);
         m_body = new CellGraphicsWrapper(m_bitmapDataHolder,m_shape.graphics,10);
         m_body.addEventListener("ActionChange",onActionChange);
         m_allActionDatas = [];
         i = 0;
         roleData = GameData.g_playerList.getPlayer(m_data.sendPlayerID);
         if(m_data.trajectory == 10)
         {
            if(roleData)
            {
               this.m_showTime = Math.abs((roleData.x - this.m_data.x) / this.m_data.speedX);
               if(roleData.x > this.m_data.x)
               {
                  this.m_data.dir = Math.abs(this.m_data.dir);
               }
               else if(this.m_data.dir > 0)
               {
                  this.m_data.dir *= -1;
               }
               this.m_data.speedY = (roleData.y - this.m_data.y - this.m_data.placeY) / this.m_showTime;
               if(this.m_data.shootid >= 21130401 && this.m_data.shootid <= 21130410)
               {
                  _dis = Point.distance(new Point(this.m_data.x,this.m_data.y),new Point(roleData.x,roleData.y));
                  this.m_showTime = _dis / 0.6;
                  this.m_data.speedY = (roleData.y - this.m_data.y) / this.m_showTime;
                  this.m_data.speedX = (roleData.x - this.m_data.x) / this.m_showTime;
                  this.m_data.speedX = Math.abs(this.m_data.speedX);
                  m_data.y += 100;
               }
               this.m_data.lifecycle = this.m_showTime;
            }
         }
         else if(m_data.trajectory == 11)
         {
            this.m_showTime = Math.abs((this.m_data.flyTarget.x - this.m_data.x) / this.m_data.speedX);
            this.m_data.speedY = (this.m_data.flyTarget.y - this.m_data.y) / this.m_showTime;
            this.m_data.lifecycle = this.m_showTime;
            if(this.m_data.flyTarget.x > this.m_data.x)
            {
               this.m_data.dir = 1;
            }
            else
            {
               this.m_data.dir = -1;
            }
         }
         _shootMovieID = int(m_data.shootMovieID);
         _skinMovieId = 0;
         if(roleData && roleData.skinItem > 0)
         {
            _skinMovieId = int(m_data.getSkinMovieId(roleData.skinItem));
         }
         else if(SoulSkinControl.getInstance().selectSkinItem > 0)
         {
            _skinMovieId = int(m_data.getSkinMovieId(SoulSkinControl.getInstance().selectSkinItem));
         }
         if(m_data.shootCurMovieID > 0)
         {
            _skinMovieId = int(m_data.getSkinMovieId(m_data.shootCurMovieID));
         }
         this.filters = null;
         if(this.m_data.movieScale > 0)
         {
            this.scaleX = this.m_data.movieScale;
            this.scaleY = this.m_data.movieScale;
         }
         else
         {
            this.scaleX = 1;
            this.scaleY = 1;
         }
         if(this.m_data.shootFlip)
         {
            this.scaleX = -1 * this.scaleX;
            this.scaleY = -1 * this.scaleY;
         }
         if(m_data.sendPlayerID < 0)
         {
            roleData = GameData.g_monsterList.getMonster(m_data.sendPlayerID);
            if(roleData)
            {
               m_monInfo = DataMonsterControl.getInstance().getMonInfo(roleData.classID);
               if(m_monInfo.filterType == 1)
               {
                  this.filters = ColorTool.FILTER_BLACK_COLOR;
               }
            }
         }
         if(_skinMovieId > 0)
         {
            _shootMovieID = _skinMovieId;
         }
         while(i < 4)
         {
            m_allActionDatas.push(m_actionDataHolder.getActionData("ACT_shootCfg",_shootMovieID,i + 1));
            i = i + 1;
         }
         m_shape.scaleX = m_data.dir;
         reset(0,true);
         m_renderManager.addItem(this);
         updatePosition();
         if(this.m_data.sendPlayerID == GameData.me.id)
         {
            if(this.m_data.blockAction)
            {
               if(!this.m_blockBuff)
               {
                  m_blockBuff = new BuffLimitAllAction(GameData.me);
                  BuffControl.getInstance().addClientBuff(m_blockBuff,GameData.me.id);
               }
            }
            if(this.m_data.blockAttackAction)
            {
               if(!this.m_blockBuff)
               {
                  m_blockBuff = new BuffLimitAllAction(GameData.me);
                  m_blockBuff.setBlockCastSkill(false);
                  BuffControl.getInstance().addClientBuff(m_blockBuff,GameData.me.id);
               }
            }
            if(this.m_data.cacheInitPoint)
            {
               RoleBulletControl.getInstance().cacheInitPositionX = this.m_data.x;
               RoleBulletControl.getInstance().cacheInitPositionY = this.m_data.y;
            }
            if(this.m_data.trajectory == 9)
            {
               RoleBulletControl.getInstance().cacheBulletList.push(this.m_data);
            }
         }
         if(this.m_data.blockArea && this.m_data.blockArea.length > 0)
         {
            if(this.m_data.targetPlayerID == GameData.me.id)
            {
               MoveAllPlayerControl.getInstance().updateMaxDis(this.m_data.blockArea[1]);
            }
         }
         if(this.m_data.changeRoleHeight && this.m_data.changeRoleHeight.length > 0)
         {
            param = this.m_data.changeRoleHeight;
            if(param[0] == 0)
            {
               startDown = function(param1:RoleData, param2:ShootData, param3:int, param4:int, param5:int):void
               {
                  param1.x = param3;
                  param1.y = param4;
                  if(param2.sendPlayerID == GameData.me.id)
                  {
                     MessageControl.getInstance().sendMeMoveCMD(0);
                     ActionControl.getInstance().startRoleDown(roleData,param5);
                  }
                  param1.noForceSysMove = false;
               };
               setTimeout(startDown,m_data.showDelayTime,roleData,m_data,m_data.x,m_data.y,param[1]);
            }
            else
            {
               ActionControl.getInstance().startRoleUp(roleData,param[0],param[1]);
            }
            roleData.noForceSysMove = true;
         }
      }
      
      private function onActionChange(param1:Event) : void
      {
         if(m_currentLifeStep == 0)
         {
            reset(1,false);
         }
         if(m_body.data.m_rid == 0)
         {
            destroy();
         }
      }
      
      private function onComplete(param1:Event) : void
      {
         dispatchEvent(new Event("complete"));
      }
      
      private function reset(param1:int, param2:Boolean = false, param3:Boolean = false) : void
      {
         m_data.status = param1;
         m_currentLifeStep = m_currentLifeStep + 1;
         m_body.reset(m_allActionDatas[param1],param3);
         m_body.addEventListener("complete",onComplete);
         if(param2 || param3)
         {
            refresh(0);
         }
      }
      
      public function set h(param1:Number) : void
      {
      }
      
      public function get h() : Number
      {
         return 0;
      }
      
      public function setXYShow(param1:int, param2:int, param3:int) : void
      {
         if(param1 == 0 && param2 == 0)
         {
            m_data.showDelayTime = param3;
            return;
         }
         m_data.x = param1;
         m_data.y = param2;
         m_data.showDelayTime = param3;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc11_:RoleData = null;
         var _loc6_:* = undefined;
         _loc11_ = null;
         var _loc14_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc16_:Boolean = false;
         var _loc4_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         _loc11_ = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc15_:Boolean = false;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         if(m_data.showDelayTime > 0)
         {
            return;
         }
         m_data.hitStopTime -= param1;
         if(m_data.hitStopTime > 0)
         {
            return;
         }
         m_shape.graphics.clear();
         m_shape.scaleX = m_data.dir;
         m_body.render(param1);
         if(m_currentLifeStep == 1)
         {
            if(!(m_showTime > 0 || m_data.lifecycle > 0))
            {
               reset(3,false,true);
               return;
            }
            this.m_pauseCalculateLifeCycle = this.checkPauseCalculateLifeCycle();
            if(!this.m_pauseCalculateLifeCycle)
            {
               m_showTime -= param1;
            }
            if(m_data.lifecycle > 0)
            {
               if(!this.m_pauseCalculateLifeCycle)
               {
                  m_data.lifecycle -= param1;
               }
               if(m_data.isHung == 0)
               {
                  if(m_data.lifecycle > 0)
                  {
                     _loc2_ = param1;
                  }
                  else
                  {
                     _loc2_ = param1 + m_data.lifecycle;
                     _loc2_ = int(_loc2_ > 0 ? _loc2_ : 0);
                  }
                  m_data.x += m_data.speedX * _loc2_ * m_data.dir;
                  m_data.y += m_data.speedY * _loc2_;
                  m_data.h -= m_data.speedZ * _loc2_;
               }
               if(m_data.disappearMoed == 1)
               {
                  m_data.hitDelayTime -= param1;
                  if(m_data.hittedAnyTarget && m_data.hitDelayTime <= 0)
                  {
                     reset(2,false,true);
                     return;
                  }
               }
               updatePosition();
               if(this.m_callFlyItem && this.m_data.sendPlayerID == GameData.me.id)
               {
                  m_counter += param1;
                  if(this.m_counter >= this.m_data.callFlyItemPath[1])
                  {
                     Send.sendFlyItemAppear(m_data.id,m_data.x,m_data.y);
                     this.m_counter = 0;
                  }
               }
               if(this.m_data.sendPlayerID == GameData.me.id)
               {
                  m_frameCount = m_frameCount + 1;
                  if(m_frameCount >= 3)
                  {
                     m_frameCount = 0;
                     checkBulletDestoryAndCreate();
                     checkBulletHitGather();
                  }
                  if(!this.m_destoryEvent)
                  {
                     if(this.m_data.destoryEvent && this.m_data.destoryEvent.length > 0)
                     {
                        _loc3_ = int(this.m_data.destoryEvent[0]);
                        switch(_loc3_ - 1)
                        {
                           case 0:
                              if(this.m_data.h > this.m_data.destoryEvent[1])
                              {
                                 this.m_destoryEvent = true;
                                 Send.sendFlyItemDisappearDropItem(m_data.id,m_data.x,m_data.y);
                              }
                              break;
                           case 1:
                              if(m_data.x < 40 || m_data.x > MapGridControl.getInstance().mapDataWidth - 40)
                              {
                                 RoleBulletControl.getInstance().removeBullet(m_data.id,0);
                                 return;
                              }
                        }
                     }
                  }
               }
               checkHitBlockArea();
               if(this.m_data.checkAction && this.m_data.checkAction.length > 0)
               {
                  if(m_data.sendPlayerID > 0)
                  {
                     _loc11_ = GameData.g_playerList.getPlayer(m_data.sendPlayerID);
                     _loc6_ = _loc11_.actID;
                     if(_loc11_.buffActId && _loc11_.buffActId != 0)
                     {
                        _loc6_ = _loc11_.buffActId;
                     }
                     if(this.m_data.checkAction.indexOf(_loc6_) < 0)
                     {
                        RoleBulletControl.getInstance().removeBullet(m_data.id,0);
                     }
                  }
               }
               if(!this.m_destoryEvent)
               {
                  if(this.m_data && this.m_data.destoryEvent && this.m_data.destoryEvent[0] == 5)
                  {
                     if(this.m_data.lifecycle <= 20)
                     {
                        _loc11_ = GameData.g_playerList.getPlayer(this.m_data.sendPlayerID);
                        RoleBulletControl.getInstance().checkDelayBulletAppearType5(this.m_data.destoryEvent[1],this.m_data.x,this.m_data.y,_loc11_,this.m_data.id);
                     }
                  }
                  if(this.m_data && this.m_data.destoryEvent && (this.m_data.destoryEvent[0] == 3 || this.m_data.destoryEvent[0] == 4))
                  {
                     _loc14_ = false;
                     _loc7_ = false;
                     _loc16_ = true;
                     _loc4_ = 1;
                     _loc12_ = 40;
                     _loc13_ = 0;
                     if(this.m_data.destoryEvent[0] == 4)
                     {
                        _loc4_ = 2;
                        _loc12_ = int(this.m_data.destoryEvent[1]);
                        if(this.m_data.dir < 0)
                        {
                           _loc13_ = -_loc12_;
                        }
                        else
                        {
                           _loc13_ = _loc12_;
                        }
                     }
                     if(this.m_data.destoryEvent[this.m_data.destoryEvent.length - 1] == 1)
                     {
                        _loc16_ = false;
                     }
                     if(this.m_data.lifecycle <= 20)
                     {
                        _loc14_ = true;
                     }
                     if(_loc16_ && (this.m_data.x + _loc13_ < 40 || this.m_data.x + _loc13_ > MapGridControl.getInstance().mapDataWidth - 40))
                     {
                        _loc14_ = true;
                        _loc7_ = true;
                     }
                     if(_loc14_)
                     {
                        this.m_destoryEvent = true;
                        _loc11_ = GameData.g_playerList.getPlayer(this.m_data.sendPlayerID);
                        if(_loc11_ && this.m_data.destoryEvent[1])
                        {
                           _loc9_ = MapGridControl.getInstance().mapBoardCheckX(_loc11_.x,_loc11_.y,m_data.x + _loc13_,_loc11_.y);
                           _loc10_ = int(m_data.y);
                           _loc15_ = false;
                           if(Math.abs(m_data.x + _loc13_ - _loc9_) > 5)
                           {
                              if(this.m_data.dir < 0)
                              {
                                 _loc9_ += _loc12_;
                              }
                              else
                              {
                                 _loc9_ -= _loc12_;
                              }
                              _loc15_ = true;
                           }
                           else
                           {
                              _loc9_ -= _loc13_;
                           }
                           _loc5_ = _loc4_;
                           while(_loc5_ < this.m_data.destoryEvent.length)
                           {
                              _loc8_ = int(this.m_data.destoryEvent[_loc5_]);
                              RoleBulletControl.getInstance().checkDelayBulletAppear(_loc8_,_loc9_,_loc10_,_loc11_,_loc15_);
                              _loc5_++;
                           }
                        }
                        if(_loc7_)
                        {
                           RoleBulletControl.getInstance().removeBullet(m_data.id,0);
                        }
                     }
                  }
               }
            }
         }
      }
      
      private function checkPauseCalculateLifeCycle() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:IRenderItem = null;
         if(this.m_data.pauseCalculateLifeCycle && this.m_data.pauseCalculateLifeCycle.length > 0)
         {
            _loc1_ = 0;
            while(_loc1_ < this.m_data.pauseCalculateLifeCycle.length)
            {
               _loc2_ = RoleBulletControl.getInstance().getShootByIdAndSender(this.m_data.pauseCalculateLifeCycle[_loc1_],this.m_data.sendPlayerID);
               if(_loc2_)
               {
                  if(HitTestMath.testBulletCubeHit2(this.m_data,Bullet(_loc2_).m_data))
                  {
                     if(!m_pauseCalculateLifeCycle)
                     {
                        if(this.m_data.sendPlayerID == GameData.me.id)
                        {
                           this.m_destoryNeedSys = true;
                           Send.sendFlyItemLifeCycle(this.m_data.id,1);
                        }
                     }
                     return true;
                  }
               }
               _loc1_++;
            }
         }
         return false;
      }
      
      private function checkBulletDestoryAndCreate() : void
      {
         var _loc1_:Array = null;
         var _loc9_:Array = null;
         var _loc2_:Array = null;
         var _loc5_:Boolean = false;
         var _loc8_:int = 0;
         var _loc4_:Array = null;
         var _loc10_:Array = null;
         var _loc3_:ShootData = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(this.m_data.destoryMixAndCreate && this.m_data.destoryMixAndCreate.length > 0 && !this.m_sendCreate)
         {
            _loc1_ = this.m_data.destoryMixAndCreate[0];
            _loc9_ = RoleBulletControl.getInstance().getAllBulletByIdAndSender(_loc1_,this.m_data.sendPlayerID);
            if(_loc9_.length >= 3)
            {
               _loc2_ = getTwoBulletIsMix(_loc9_);
               if(_loc2_.length > 0)
               {
                  _loc5_ = false;
                  _loc8_ = 0;
                  while(_loc8_ < _loc2_.length)
                  {
                     _loc4_ = _loc2_[_loc8_];
                     if(!this.checkInDataArray(_loc4_))
                     {
                        _loc5_ = checkBulletIsMix(_loc4_);
                        if(_loc5_)
                        {
                           if(!this.m_sendCreate)
                           {
                              _loc10_ = [];
                              this.m_sendCreate = true;
                              _loc10_.push(this.m_data.id);
                              _loc10_.push(Bullet(_loc4_[0]).m_data.id);
                              _loc10_.push(Bullet(_loc4_[1]).m_data.id);
                              _loc4_.push(this);
                              _loc4_.sort(compareTime);
                              _loc3_ = _loc4_[2].m_data;
                              _loc6_ = _loc3_.x + _loc3_.rangeX / 2 * _loc3_.dir;
                              _loc7_ = _loc3_.y - _loc3_.rangeY / 2;
                              Send.sendFlyItemDisappearAndCreat(_loc10_,_loc6_,_loc7_);
                           }
                           break;
                        }
                     }
                     _loc8_++;
                  }
               }
            }
         }
      }
      
      private function compareTime(param1:Bullet, param2:Bullet) : int
      {
         if(param1.createTime == param2.createTime)
         {
            return param1.m_data.id - param2.m_data.id;
         }
         return param1.createTime - param2.createTime;
      }
      
      private function checkInDataArray(param1:Array) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            if(this.m_data.id == Bullet(param1[_loc2_] as IRenderItem).m_data.id)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      private function getTwoBulletIsMix(param1:Array) : Array
      {
         var _loc6_:IRenderItem = null;
         var _loc5_:IRenderItem = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc6_ = param1[_loc3_];
            _loc4_ = _loc3_ + 1;
            while(_loc4_ < param1.length)
            {
               _loc5_ = param1[_loc4_];
               if(_loc6_ != _loc5_)
               {
                  if(HitTestMath.testBulletCubeHit2(Bullet(_loc5_).m_data,Bullet(_loc6_).m_data))
                  {
                     _loc2_.push([_loc6_,_loc5_]);
                  }
               }
               _loc4_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      private function checkBulletIsMix(param1:Array) : Boolean
      {
         var _loc3_:IRenderItem = null;
         var _loc2_:int = 0;
         if(param1.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.length)
            {
               _loc3_ = param1[_loc2_];
               if(!HitTestMath.testBulletCubeHit2(Bullet(_loc3_).m_data,this.m_data))
               {
                  return false;
               }
               _loc2_++;
            }
            return true;
         }
         return false;
      }
      
      private function checkBulletHitGather() : void
      {
         var _loc16_:int = 0;
         var _loc7_:IRenderItem = null;
         var _loc8_:Array = null;
         var _loc2_:Array = null;
         var _loc11_:HashMap = null;
         var _loc12_:int = 0;
         var _loc5_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc3_:Array = null;
         var _loc6_:Point = null;
         var _loc15_:Point = null;
         var _loc4_:int = 0;
         var _loc10_:Point = null;
         if(this.m_data.sendPlayerID == GameData.me.id && !this.m_sendHitGather)
         {
            if(this.m_data.flyItemHitGatherEnemy && this.m_data.flyItemHitGatherEnemy.length > 0)
            {
               _loc16_ = int(this.m_data.flyItemHitGatherEnemy[0]);
               _loc7_ = RoleBulletControl.getInstance().getShootByIdAndSender(_loc16_,this.m_data.sendPlayerID);
               if(_loc7_ && HitTestMath.testBulletCubeHit2(Bullet(_loc7_).m_data,this.m_data))
               {
                  _loc8_ = [];
                  _loc2_ = [];
                  _loc12_ = this.m_data.flyItemHitGatherEnemy[1] / 2;
                  _loc5_ = this.m_data.flyItemHitGatherEnemy[2] / 2;
                  _loc13_ = this.m_data.x + this.m_data.rangeX / 2 * this.m_data.dir;
                  _loc14_ = this.m_data.y - this.m_data.rangeY / 2;
                  _loc3_ = HitTestCampManage.getEnemyMap(1);
                  for each(_loc11_ in _loc3_)
                  {
                     _loc2_.push(_loc11_.content);
                     for each(var _loc9_:Dictionary in _loc2_)
                     {
                        for each(var _loc1_:IroleData in _loc9_)
                        {
                           if(Math.abs(_loc13_ - _loc1_.x) <= _loc12_ && Math.abs(_loc14_ - _loc1_.y) <= _loc5_)
                           {
                              _loc8_.push(_loc1_.id);
                           }
                        }
                     }
                  }
                  if(_loc8_.length > 0 && !this.m_sendHitGather)
                  {
                     this.m_sendHitGather = true;
                     if(MapGridControl.getInstance().checkCanMove(_loc13_,_loc14_))
                     {
                        Send.sendFlyItemHitGather(this.m_data.id,_loc13_,_loc14_,_loc8_);
                     }
                     else
                     {
                        _loc6_ = new Point(GameData.me.x,GameData.me.y);
                        _loc15_ = new Point(Math.abs(_loc13_ - _loc6_.x),_loc14_ - _loc6_.y);
                        _loc4_ = 1;
                        if(_loc6_.x > _loc13_)
                        {
                           _loc4_ = -1;
                        }
                        _loc10_ = MapGridControl.getInstance().checkMoveEndValue(_loc6_,_loc4_,_loc15_);
                        Send.sendFlyItemHitGather(this.m_data.id,_loc10_.x,_loc10_.y,_loc8_);
                     }
                  }
               }
            }
         }
      }
      
      private function updatePosition() : void
      {
         x = m_data.x;
         y = m_data.y;
         m_shape.y = m_data.h;
         if(this.ownerID == GameData.me.id && this.m_data.trajectory == 9)
         {
            if(this.m_data.shootid == 11800201 || this.m_data.shootid == 11800202)
            {
               RoleBulletControl.getInstance().cachePositionX = int(this.x) - this.m_data.placeX * this.m_data.dir;
               RoleBulletControl.getInstance().cachePositionY = int(this.y) + this.m_data.placeY;
            }
            else
            {
               RoleBulletControl.getInstance().cachePositionX = this.x;
               RoleBulletControl.getInstance().cachePositionY = this.y;
            }
         }
      }
      
      private function checkHitBlockArea() : void
      {
         if(this.m_data.sendPlayerID == GameData.me.id && Boolean(this.m_data.disappearHitBlock))
         {
            if(!m_sendHitBlockArea && !MapGridControl.getInstance().checkCanMove(this.m_data.x,this.m_data.y))
            {
               trace("hit block area");
               m_sendHitBlockArea = true;
               Send.sendFlyItemDisappearDropItem(m_data.id,m_data.x,m_data.y);
            }
         }
      }
      
      public function destroy() : void
      {
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:RoleData = null;
         _loc3_ = null;
         _loc3_ = null;
         if(m_shape == null)
         {
            return;
         }
         if(GameData.me && m_data.sendPlayerID == GameData.me.id)
         {
            if(m_data.disappearDropId && m_data.disappearDropId.length > 0)
            {
               Send.sendFlyItemDisappearDropItem(m_data.id,m_data.x,m_data.y);
            }
            if(!this.m_destoryEvent && this.m_data.destoryEvent)
            {
               switch((_loc4_ = int(this.m_data.destoryEvent[0])) - 2)
               {
                  case 0:
                     this.m_destoryEvent = true;
                     _loc1_ = MapGridControl.getInstance().mapBoardCheckX(GameData.me.x,GameData.me.y,m_data.x,m_data.y);
                     _loc2_ = MapGridControl.getInstance().mapBoardCheckY(GameData.me.x,GameData.me.y,m_data.x,m_data.y);
                     Send.sendFlyItemDisappearDropItem(m_data.id,_loc1_,_loc2_);
               }
            }
            if(m_data.blockAction || Boolean(m_data.blockAttackAction))
            {
               if(m_blockBuff)
               {
                  BuffControl.getInstance().removeBuff(GameData.me.id,m_blockBuff.id);
                  m_blockBuff = null;
               }
            }
            if(m_data.disappearDebuff && m_data.disappearDebuff.length > 0 && !m_data.disappearHitBlock)
            {
               Send.sendFlyItemDisappearDropItem(m_data.id,0,0);
            }
            if(this.m_data.callFlyItemPath)
            {
               if(this.m_data.callFlyItemPath.length > 3 && GameData.me.soulID != 10180)
               {
                  Send.sendFlyItemAppear(this.m_data.id,this.m_data.x,this.m_data.y);
               }
               else if(this.m_data.callFlyItemPath.length > 2)
               {
                  Send.sendFlyItemAppear(this.m_data.id,GameData.me.x,GameData.me.y,this.m_data.callFlyItemPath[2]);
               }
            }
            if(this.m_destoryNeedSys)
            {
               Send.sendFlyItemLifeCycle(this.m_data.id,2);
            }
            if(this.m_data.trajectory == 9)
            {
               RoleBulletControl.getInstance().removeCacheBullet(this.m_data);
            }
         }
         else if(this.m_data.blockAction)
         {
            _loc3_ = GameData.g_playerList.getPlayer(m_data.sendPlayerID);
            if(_loc3_)
            {
               _loc3_.h = 0;
            }
         }
         if(this.m_data.blockArea && this.m_data.blockArea.length > 0)
         {
            if(this.m_data.targetPlayerID == GameData.me.id)
            {
               MoveAllPlayerControl.getInstance().updateMaxDis(0);
            }
         }
         if(this.m_data.status == 3)
         {
            if(this.m_data && this.m_data.changeRoleHeight.length > 0)
            {
               if(this.m_data.changeRoleHeight[0] != 0)
               {
                  if(GameData.me.id == this.m_data.sendPlayerID)
                  {
                     SkillMeActControl.getInstance().keyDownToCastSkill(KeyControl.gAttack_6Code);
                  }
               }
            }
         }
         if(this.m_data.shootid == 70000202)
         {
            _loc3_ = GameData.g_playerList.getPlayer(m_data.sendPlayerID);
            if(_loc3_ && _loc3_.actID == -2)
            {
               _loc3_.actID = 1;
            }
         }
         if(this.m_data.shootid == 700002042)
         {
            _loc3_ = GameData.g_playerList.getPlayer(m_data.sendPlayerID);
            _loc3_.h = 0;
            _loc3_.noForceSysMove = false;
         }
         m_data.lifecycle = 0;
         m_shape.graphics.clear();
         if(m_shape.parent)
         {
            m_shape.parent.removeChild(m_shape);
         }
         m_shape = null;
         m_renderManager.removeItem(this);
         m_body.removeEventListener("complete",onComplete);
         m_body.removeEventListener("ActionChange",onActionChange);
         m_body.destroy();
         m_body = null;
         m_allActionDatas.length = 0;
         m_allActionDatas = null;
         m_actionDataHolder = null;
         m_bitmapDataHolder = null;
         m_renderManager = null;
         m_allActionDatas = null;
         this.m_callFlyItem = false;
         this.m_sendCreate = false;
         this.m_sendHitGather = false;
         this.m_destoryNeedSys = false;
         this.m_sendHitBlockArea = false;
         this.m_pauseCalculateLifeCycle = false;
         this.m_destoryEvent = false;
         this.m_counter = 0;
         if(parent)
         {
            parent.removeChild(this);
         }
         if(m_data.isBlockMove)
         {
            RoleBulletControl.getInstance().clearBlockMove(m_data);
         }
         m_data = null;
      }
      
      public function getShootData() : ShootData
      {
         return this.m_data;
      }
      
      public function get ownerID() : int
      {
         if(this.m_data)
         {
            return m_data.sendPlayerID;
         }
         return 0;
      }
      
      public function get self() : DisplayObjectContainer
      {
         return this;
      }
      
      public function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void
      {
      }
      
      public function removeEffect(param1:int) : void
      {
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function get createTime() : Number
      {
         return this.m_createTime;
      }
   }
}

