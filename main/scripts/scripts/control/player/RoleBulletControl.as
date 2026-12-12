package control.player
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.MessageControl;
   import control.RenderControl;
   import control.data.DataActionControl;
   import control.data.DataSkillControl;
   import control.map.MapControl;
   import control.map.MapGridControl;
   import control.pass.PassControl;
   import control.skill.HitTestCampManage;
   import control.skill.SkillActControl;
   import control.vibrate.VibrateControl;
   import data.GameData;
   import data.IDisplayData;
   import data.IroleData;
   import data.RoleData;
   import data.ShootData;
   import data.passData.PassData;
   import flash.events.Event;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import net.protocol.fight.Send;
   import net.protocol.game.Send;
   import render.IRenderItem;
   import render.item.Bullet;
   import utils.RoleViewList;
   
   public final class RoleBulletControl
   {
      
      private static var g_instance:RoleBulletControl;
      
      private var m_bulletDisplayList:RoleViewList;
      
      private var m_enemyBlockMoveBulletList:Array = [];
      
      public var cachePositionX:int;
      
      public var cachePositionY:int;
      
      public var cacheInitPositionX:int;
      
      public var cacheInitPositionY:int;
      
      public var cacheBulletList:Array = [];
      
      public function RoleBulletControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : RoleBulletControl
      {
         if(g_instance == null)
         {
            g_instance = new RoleBulletControl();
         }
         return g_instance;
      }
      
      private static function hasEnemyBulletAround(param1:int, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number, param7:Number) : Boolean
      {
         if(GameData.g_shootList == null)
         {
            return false;
         }
         if(!isFinite(param5) || param5 < 0 || !isFinite(param6) || param6 < 0 || !isFinite(param7) || param7 < 0)
         {
            return false;
         }
         var _loc10_:Array = HitTestCampManage.getEnemyMap(param1);
         var _loc8_:Array = getEnemyBullet(_loc10_);
         for each(var _loc9_:ShootData in _loc8_)
         {
            if(_loc9_ != null)
            {
               if(Math.abs(_loc9_.x - param2) <= param5)
               {
                  if(Math.abs(_loc9_.y - param3) <= param6)
                  {
                     if(Math.abs(_loc9_.h - param4) <= param7)
                     {
                        return true;
                     }
                  }
               }
            }
         }
         return false;
      }
      
      private function init() : void
      {
         m_bulletDisplayList = new RoleViewList();
      }
      
      public function addBullet(param1:int, param2:int, param3:int, param4:Object, param5:int, param6:int, param7:int, param8:Object, param9:int, param10:int = 0, param11:int = 0) : void
      {
         var _loc22_:RoleData = null;
         var _loc15_:RoleData = null;
         var _loc20_:IroleData = null;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc19_:Point = null;
         var _loc17_:Point = null;
         var _loc26_:Point = null;
         var _loc23_:PassData = null;
         var _loc18_:Boolean = false;
         var _loc16_:Array = null;
         var _loc21_:int = 0;
         var _loc12_:ShootData = DataSkillControl.getInstance().getShootSkillData(param1,param2,param3,param4,param5,param6);
         if(_loc12_ == null)
         {
            return;
         }
         if(_loc12_.removeShoot > 0)
         {
            removeBulletByShootId(_loc12_.sendPlayerID,_loc12_.removeShoot);
         }
         var _loc25_:int = 0;
         if(param7 == 0)
         {
            _loc25_ = param3;
         }
         else
         {
            _loc25_ = param7;
         }
         if(_loc25_ > 0)
         {
            _loc22_ = GameData.g_playerList.getPlayer(_loc25_);
         }
         else if(_loc25_ < 0)
         {
            _loc22_ = GameData.g_monsterList.getMonster(_loc25_);
         }
         _loc12_.bindFlyitem = param10;
         if(param10 > 0)
         {
            _loc12_.showDelayTime = 9999000;
         }
         if(_loc12_.buffPos && _loc12_.buffPos.length > 0)
         {
            if(_loc12_.sendPlayerID > 0)
            {
               _loc15_ = GameData.g_playerList.getPlayer(_loc12_.sendPlayerID);
            }
            else if(_loc12_.sendPlayerID < 0)
            {
               _loc15_ = GameData.g_monsterList.getMonster(_loc12_.sendPlayerID);
            }
            if(_loc15_)
            {
               _loc20_ = MessageControl.getInstance().getEnemyExsitBuff(_loc12_.buffPos,_loc15_.social,_loc15_);
               if(_loc20_)
               {
                  _loc12_.x = _loc20_.x;
                  _loc12_.y = _loc20_.y;
               }
            }
         }
         if(_loc12_.trajectory == 8)
         {
            if(_loc12_.shootid != 700002042)
            {
               if(_loc22_)
               {
                  _loc12_.x = _loc22_.x + _loc12_.placeX * _loc12_.dir;
                  _loc12_.y = _loc22_.y + _loc12_.placeY;
                  if(_loc12_.shootid == 700003032)
                  {
                     _loc12_.h = _loc12_.placeZ;
                     if(_loc12_.sendPlayerID == GameData.me.id)
                     {
                        net.protocol.game.Send.sendSynsTargetXY(param7,_loc22_.x,_loc22_.y);
                     }
                  }
                  else
                  {
                     _loc12_.h = _loc22_.h + _loc12_.placeZ;
                  }
               }
            }
         }
         else if(_loc12_.trajectory == 12)
         {
            _loc22_ = MessageControl.getInstance().getNearEnemy(_loc12_.sendPlayerID);
            if(_loc22_)
            {
               param7 = int(_loc22_.id);
            }
         }
         else if(_loc12_.trajectory != 10 && _loc12_.trajectory != 11)
         {
            _loc12_.x += _loc12_.placeX * _loc12_.dir;
            _loc12_.y -= _loc12_.placeY;
            if(_loc22_ && _loc12_.roleHeight)
            {
               _loc12_.h += _loc12_.placeZ + _loc22_.h;
            }
            else
            {
               _loc12_.h += _loc12_.placeZ;
            }
            if(_loc12_.shootid == 21160501)
            {
               _loc13_ = MapGridControl.getInstance().mapBoardCheckX(GameData.me.x,GameData.me.y,_loc12_.x,_loc12_.y);
               _loc14_ = MapGridControl.getInstance().mapBoardCheckY(GameData.me.x,GameData.me.y,_loc12_.x,_loc12_.y);
               if(MapGridControl.getInstance().checkCanMove(_loc13_,_loc14_))
               {
                  _loc12_.x = _loc13_;
                  _loc12_.y = _loc14_;
               }
               else
               {
                  _loc19_ = new Point(GameData.me.x,GameData.me.y);
                  _loc17_ = new Point(_loc12_.x,_loc12_.y);
                  _loc26_ = MapGridControl.getInstance().checkMoveEndValue(_loc19_,GameData.me.panelDir,_loc17_);
                  _loc12_.x = _loc26_.x;
                  _loc12_.y = _loc26_.y;
               }
            }
            if(_loc12_.shootid == 11850201 || _loc12_.shootid == 11850202)
            {
               _loc12_.x = param4.x - _loc12_.rangeX / 2 * _loc12_.dir;
               _loc12_.y = param4.y + _loc12_.rangeY / 2;
            }
         }
         if(param11 == 1)
         {
            _loc12_.x = param4.x;
            _loc12_.y = param4.y;
            _loc12_.x += _loc12_.placeX * _loc12_.dir;
            _loc12_.y -= _loc12_.placeY;
         }
         if(_loc12_.isPosMap)
         {
            _loc12_.x = _loc12_.placeX;
            _loc12_.y = _loc12_.placeY;
            _loc12_.dir = 1;
         }
         _loc12_.flyTarget = param8;
         _loc12_.targetPlayerID = param7;
         if(param9 > 0)
         {
            _loc12_.shootCurMovieID = param9;
         }
         SkillActControl.getInstance().actBullet(_loc12_);
         var _loc24_:IRenderItem = new Bullet(_loc12_,Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         m_bulletDisplayList.addRole(param1,_loc24_);
         if(_loc12_.isBlockMove)
         {
            if(_loc12_.sendPlayerID > 0)
            {
               _loc15_ = GameData.g_playerList.getPlayer(_loc12_.sendPlayerID);
            }
            else if(_loc12_.sendPlayerID < 0)
            {
               _loc15_ = GameData.g_monsterList.getMonster(_loc12_.sendPlayerID);
            }
            if(_loc15_ && _loc15_.social != GameData.me.social)
            {
               this.m_enemyBlockMoveBulletList.push(_loc12_);
            }
         }
         if(_loc12_.floorLayer && (MapControl.getInstance().mapData.id != 21206 && MapControl.getInstance().mapData.id != 21207 && MapControl.getInstance().mapData.id != 28007 && MapControl.getInstance().mapData.id != 28009 && MapControl.getInstance().mapData.id != 22619))
         {
            Global.g_SceneManager.addChildToScene(_loc24_.self,2);
         }
         else if(_loc12_.floorUp)
         {
            Global.g_SceneManager.addUpLayer(_loc24_.self);
            Global.g_SceneManager.addChildToScene(_loc24_.self,3);
         }
         else
         {
            Global.g_SceneManager.addChildToScene(_loc24_.self,3);
         }
         staticCFG.pushSpriteList(_loc24_.self);
         _loc24_.addEventListener("complete",onBulletComplete);
         if(_loc12_.quiverTime > 0 && _loc12_.quiverID != 0)
         {
            VibrateControl.getInstance().addVibrateByCFGID(param1,Global.g_SceneManager,_loc12_.quiverID,_loc12_.quiverTime);
         }
         if(GameData.me && GameData.me.id == _loc12_.sendPlayerID)
         {
            if(_loc12_.shootid == 710001082 || _loc12_.shootid > 71000100 && _loc12_.shootid < 71000109 || _loc12_.shootid > 73010015 && _loc12_.shootid < 73010023)
            {
               _loc23_ = PassControl.getInstance().cachePassData;
               if(_loc23_)
               {
                  _loc18_ = true;
                  _loc21_ = 0;
                  while(_loc21_ < _loc23_.activeElement.length)
                  {
                     _loc16_ = _loc23_.activeElement[_loc21_];
                     if(_loc16_[0] == _loc12_.shootid)
                     {
                        _loc18_ = false;
                        _loc16_[1] += 1;
                        break;
                     }
                     _loc21_++;
                  }
                  if(_loc18_)
                  {
                     _loc23_.activeElement.push([_loc12_.shootid,1]);
                  }
               }
            }
         }
         else if(_loc12_.notMeColor)
         {
            _loc24_.self.filters = [new GlowFilter(16711680,1,2,2,5,1)];
         }
      }
      
      private function onBulletComplete(param1:Event) : void
      {
         var _loc2_:Bullet = param1.target as Bullet;
         removeBullet(_loc2_.uniqueID);
      }
      
      public function getBullet(param1:int) : IRenderItem
      {
         return m_bulletDisplayList.getRole(param1);
      }
      
      public function checkShootExit(param1:int) : Boolean
      {
         var _loc3_:IRenderItem = null;
         if(param1 > 0)
         {
            for each(var _loc2_:ShootData in GameData.g_shootList.getValues())
            {
               if(_loc2_.shootid == param1 && _loc2_.sendPlayerID == GameData.me.id)
               {
                  _loc3_ = this.getBullet(_loc2_.id);
                  if(_loc3_)
                  {
                     if(_loc3_.self.parent)
                     {
                        return true;
                     }
                  }
               }
            }
         }
         return false;
      }
      
      public function checkShootExitOrient(param1:int, param2:int) : Array
      {
         var _loc4_:IRenderItem = null;
         if(param1 > 0)
         {
            for each(var _loc3_:ShootData in GameData.g_shootList.getValues())
            {
               if(_loc3_.shootid == param1 && _loc3_.sendPlayerID == GameData.me.id)
               {
                  _loc4_ = this.getBullet(_loc3_.id);
                  if(_loc4_ && _loc4_.self.parent)
                  {
                     if(param2 == 0)
                     {
                        return [0,_loc4_.x,_loc4_.y,_loc3_.dir];
                     }
                     if(Math.abs((GameData.me.x - _loc4_.x) * param2) <= 50 || (GameData.me.x - _loc4_.x) * param2 > 0)
                     {
                        return [0,_loc4_.x,_loc4_.y];
                     }
                  }
               }
            }
         }
         return [1,1,1];
      }
      
      public function checkDelayBulletAppear(param1:int, param2:int, param3:int, param4:RoleData, param5:Boolean = false) : void
      {
         var _loc7_:IRenderItem = null;
         if(param1 > 0)
         {
            for each(var _loc6_:ShootData in GameData.g_shootList.getValues())
            {
               if(_loc6_.shootid == param1 && _loc6_.sendPlayerID == param4.id)
               {
                  _loc7_ = this.getBullet(_loc6_.id);
                  if(_loc7_ && _loc7_.self.parent)
                  {
                     if(!param5)
                     {
                        param2 += _loc6_.placeX * _loc6_.dir;
                        param3 += _loc6_.placeY;
                     }
                     trace("出现位置  ",param2,param3);
                     (_loc7_ as Bullet).setXYShow(param2,param3,0);
                  }
               }
            }
         }
      }
      
      public function checkDelayBulletAppearType5(param1:int, param2:int, param3:int, param4:RoleData, param5:int) : void
      {
         var _loc7_:IRenderItem = null;
         if(param1 > 0)
         {
            for each(var _loc6_:ShootData in GameData.g_shootList.getValues())
            {
               if(param5 == _loc6_.bindFlyitem && _loc6_.shootid == param1 && _loc6_.sendPlayerID == param4.id)
               {
                  _loc7_ = this.getBullet(_loc6_.id);
                  if(_loc7_ && _loc7_.self.parent)
                  {
                     (_loc7_ as Bullet).setXYShow(param2 + _loc6_.placeX * _loc6_.dir,param3 - _loc6_.placeY,0);
                     _loc6_.bindFlyitem = 0;
                     net.protocol.fight.Send.sendPlayerSetFlyitemAppear(_loc6_.id);
                  }
               }
            }
         }
      }
      
      public function getShootByIdAndSender(param1:int, param2:int) : IRenderItem
      {
         var _loc4_:IRenderItem = null;
         if(param1 > 0)
         {
            for each(var _loc3_:ShootData in GameData.g_shootList.getValues())
            {
               if(_loc3_.shootid == param1 && _loc3_.sendPlayerID == param2)
               {
                  _loc4_ = this.getBullet(_loc3_.id);
                  if(_loc4_)
                  {
                     if(_loc4_.self.parent)
                     {
                        return _loc4_;
                     }
                  }
               }
            }
         }
         return null;
      }
      
      public function getAllBulletByIdAndSender(param1:Array, param2:int) : Array
      {
         var _loc6_:IRenderItem = null;
         var _loc5_:int = 0;
         var _loc3_:Array = [];
         var _loc7_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc7_ = int(param1[_loc5_]);
            for each(var _loc4_:ShootData in GameData.g_shootList.getValues())
            {
               if(_loc4_.shootid == _loc7_ && _loc4_.sendPlayerID == param2)
               {
                  _loc6_ = this.getBullet(_loc4_.id);
                  if(_loc6_)
                  {
                     if(_loc6_.self.parent)
                     {
                        _loc3_.push(_loc6_);
                     }
                  }
               }
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public function checkExitShootBlockArea(param1:Number, param2:Number) : Boolean
      {
         var _loc9_:IRenderItem = null;
         var _loc4_:ShootData = null;
         var _loc8_:int = 0;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < this.m_enemyBlockMoveBulletList.length)
         {
            _loc4_ = this.m_enemyBlockMoveBulletList[_loc8_];
            _loc9_ = m_bulletDisplayList.getRole(_loc4_.id);
            if(_loc9_ && _loc9_.self.parent)
            {
               _loc6_ = Number(_loc4_.x);
               _loc7_ = _loc4_.x + _loc4_.rangeX * _loc4_.dir;
               if(_loc4_.dir == -1)
               {
                  _loc6_ = _loc4_.x + _loc4_.rangeX * _loc4_.dir;
                  _loc7_ = Number(_loc4_.x);
               }
               if(_loc4_.rangeY > 0)
               {
                  _loc3_ = _loc4_.y - _loc4_.rangeY;
                  _loc5_ = int(_loc4_.y);
               }
               else
               {
                  _loc5_ = _loc4_.y - _loc4_.rangeY;
                  _loc3_ = int(_loc4_.y);
               }
               if(GameData.me.x >= _loc6_ && GameData.me.x <= _loc7_ && (_loc5_ >= GameData.me.y && GameData.me.y >= _loc3_))
               {
                  if(param1 < _loc6_ || param1 > _loc7_ || (param2 < _loc3_ || param2 > _loc5_))
                  {
                     return true;
                  }
               }
               else if(param1 >= _loc6_ && param1 <= _loc7_ && (param2 <= _loc5_ && param2 >= _loc3_))
               {
                  return true;
               }
            }
            _loc8_++;
         }
         return false;
      }
      
      public function clearBlockMove(param1:ShootData) : void
      {
         var _loc2_:ShootData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.m_enemyBlockMoveBulletList)
         {
            _loc2_ = this.m_enemyBlockMoveBulletList[_loc3_];
            if(param1.id == _loc2_.id)
            {
               this.m_enemyBlockMoveBulletList.splice(_loc3_);
               break;
            }
            _loc3_++;
         }
      }
      
      public function removeBullet(param1:int, param2:int = 0) : void
      {
         var _loc3_:IRenderItem = m_bulletDisplayList.removeRole(param1);
         if(_loc3_)
         {
            if(_loc3_.self.parent)
            {
               _loc3_.self.parent.removeChild(_loc3_.self);
            }
            if(param2 == 1)
            {
               net.protocol.game.Send.sendFlyItemDisappearDropItem((_loc3_ as Bullet).getShootData().id,_loc3_.x,_loc3_.y);
            }
            _loc3_.removeEventListener("complete",onBulletComplete);
            staticCFG.popSpriteList(_loc3_.self);
            _loc3_.destroy();
         }
      }
      
      public function removeBulletByShootId(param1:int, param2:int) : void
      {
         if(param2 > 0)
         {
            for each(var _loc3_:ShootData in GameData.g_shootList.getValues())
            {
               if(_loc3_.sendPlayerID == param1)
               {
                  if(_loc3_.shootid == param2)
                  {
                     this.removeBullet(_loc3_.id);
                  }
               }
            }
         }
      }
      
      public function removeBulletByPlayer(param1:int) : void
      {
         for each(var _loc2_:ShootData in GameData.g_shootList.getValues())
         {
            if(_loc2_.sendPlayerID == param1)
            {
               this.removeBullet(_loc2_.id);
            }
         }
      }
      
      public function removeBulletByHurt(param1:int) : void
      {
         for each(var _loc2_:ShootData in GameData.g_shootList.getValues())
         {
            if(param1 == _loc2_.sendPlayerID)
            {
               if(_loc2_.changeRoleHeight && _loc2_.changeRoleHeight.length > 0 && _loc2_.changeRoleHeight[0] != 0)
               {
                  this.removeBullet(_loc2_.id);
               }
            }
         }
      }
      
      public function getEnemyBullet(param1:Array) : Array
      {
         var _loc4_:IDisplayData = null;
         var _loc5_:IRenderItem = null;
         var _loc2_:Array = [];
         for each(var _loc3_:ShootData in GameData.g_shootList.getValues())
         {
            for each(roleMap in param1)
            {
               for each(_loc4_ in roleMap.content)
               {
                  if(_loc4_ is IroleData && (_loc4_ as IroleData).id == _loc3_.sendPlayerID)
                  {
                     _loc5_ = m_bulletDisplayList.getRole(_loc3_.id);
                     if(_loc5_ && _loc5_.self.parent)
                     {
                        _loc2_.push(_loc3_);
                     }
                  }
               }
            }
         }
         return _loc2_;
      }
      
      public function removeCacheBullet(param1:ShootData) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.cacheBulletList.length)
         {
            if(param1.id == ShootData(this.cacheBulletList[_loc2_]).id)
            {
               this.cacheBulletList.splice(_loc2_,1);
            }
            _loc2_++;
         }
      }
      
      public function clear() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in m_bulletDisplayList.map.content)
         {
            removeBullet(int(_loc1_));
         }
         m_bulletDisplayList.map.clear();
         GameData.g_shootList.clearShoot();
         m_enemyBlockMoveBulletList = [];
         cacheBulletList = [];
      }
   }
}

