package net.protocol.fight
{
   import cfg.staticCFG;
   import control.KeyControl;
   import control.data.DataSkillControl;
   import control.player.RoleBulletControl;
   import control.room.RoomControl;
   import control.skill.SkillActControl;
   import data.GameData;
   import data.MonsterData;
   import data.RoleData;
   import data.ShootData;
   import data.skill.SkillData;
   import data.skill.SkillReleaseData;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import render.sceneEffect.DoubleHitEffect;
   import ui.log.LogManager;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.fight.Send";
      
      private static const HIT_ITEM_MAX_COUNT:int = 20;
      
      public function Send()
      {
         super();
      }
      
      public static function sendPlayerAttackPrepare(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(36868);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function playThrow(param1:int, param2:uint, param3:Number, param4:Number, param5:Number, param6:int = 0, param7:int = 0, param8:int = 0, param9:int = 0) : void
      {
         var _loc16_:int = 0;
         var _loc10_:ShootData = null;
         var _loc15_:int = 0;
         var _loc14_:ByteArray = BufferFactory.createBufferEx(1282);
         _loc14_.writeUnsignedInt(param1);
         _loc14_.writeInt(param3);
         _loc14_.writeInt(param4);
         _loc14_.writeByte(param2);
         var _loc19_:SkillData = GameData.g_skillList.getSkill(param1);
         if(_loc19_ && _loc19_.type == 11 && SkillActControl.getInstance().lastReleaseSkillX > 0)
         {
            GameData.me.x = SkillActControl.getInstance().lastReleaseSkillX;
            GameData.me.y = SkillActControl.getInstance().lastReleaseSkillY;
            _loc14_.writeInt(SkillActControl.getInstance().lastReleaseSkillX);
            _loc14_.writeInt(SkillActControl.getInstance().lastReleaseSkillY);
         }
         else if(_loc19_ && _loc19_.type == 12 && RoleBulletControl.getInstance().cachePositionX > 0)
         {
            _loc14_.writeInt(RoleBulletControl.getInstance().cachePositionX);
            _loc14_.writeInt(RoleBulletControl.getInstance().cachePositionY);
         }
         else
         {
            _loc14_.writeInt(param6);
            _loc14_.writeInt(param7);
         }
         var _loc13_:int = 0;
         if(_loc19_ && _loc19_.boxid == 8 && _loc19_.isMoveTween)
         {
            _loc13_ = 1;
            _loc14_.writeInt(RoleBulletControl.getInstance().cacheInitPositionX);
            _loc14_.writeInt(RoleBulletControl.getInstance().cacheInitPositionY);
         }
         else if(_loc19_ && _loc19_.shootPostion)
         {
            _loc13_ = 2;
            _loc14_.writeInt(GameData.me.x);
            _loc14_.writeInt(GameData.me.y);
         }
         else
         {
            _loc14_.writeInt(0);
            _loc14_.writeInt(0);
         }
         _loc14_.writeInt(_loc13_);
         _loc14_.writeInt(param5);
         _loc14_.writeInt(param8);
         _loc14_.writeInt(param9);
         _loc14_.writeInt(DoubleHitEffect.getInstance().getDoubleHitNum());
         if(_loc19_ && _loc19_.type == 16)
         {
            _loc16_ = int(RoleBulletControl.getInstance().cacheBulletList.length);
            _loc14_.writeInt(_loc16_);
            _loc15_ = 0;
            while(_loc15_ < _loc16_)
            {
               _loc10_ = RoleBulletControl.getInstance().cacheBulletList[_loc15_];
               _loc14_.writeInt(_loc10_.x);
               _loc14_.writeInt(_loc10_.y);
               _loc15_++;
            }
         }
         else
         {
            _loc14_.writeInt(0);
         }
         var _loc11_:Boolean = Boolean(KeyControl.state[65]);
         var _loc17_:Boolean = Boolean(KeyControl.state[83]);
         var _loc12_:Boolean = Boolean(KeyControl.state[68]);
         var _loc18_:Boolean = Boolean(KeyControl.state[87]);
         _loc14_.writeBoolean(_loc11_);
         _loc14_.writeBoolean(_loc17_);
         _loc14_.writeBoolean(_loc12_);
         _loc14_.writeBoolean(_loc18_);
         SendData.sendGameData(_loc14_);
      }
      
      public static function skillReleaseEndTime(param1:SkillReleaseData) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1320);
         trace(param1);
         _loc2_.writeInt(param1.uid);
         _loc2_.writeInt(param1.absValue);
         _loc2_.writeInt(param1.realValue);
         SendData.sendGameData(_loc2_);
      }
      
      public static function playerAttack(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:ByteArray = BufferFactory.createBufferEx(36864);
         _loc3_.writeShort(param1[0]);
         _loc3_.writeShort(param1[1]);
         _loc3_.writeShort(param1[2]);
         _loc3_.writeUnsignedInt(param1[3]);
         _loc3_.writeByte(param1[4]);
         _loc3_.writeInt(param1[5]);
         var _loc7_:int = RoomControl.getInstance().stateData.roomType;
         trace(_loc7_);
         var _loc2_:int = int(param1[6].length);
         if(_loc2_ > 20)
         {
            _loc2_ = 20;
         }
         _loc3_.writeShort(_loc2_);
         if(_loc2_ > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_)
            {
               _loc3_.writeInt(param1[6][_loc4_][0]);
               _loc3_.writeInt(param1[6][_loc4_][1]);
               _loc3_.writeInt(param1[6][_loc4_][2]);
               _loc3_.writeInt(param1[6][_loc4_][4]);
               _loc3_.writeInt(param1[6][_loc4_][5]);
               if(_loc7_ && _loc7_ == 217912 || _loc7_ == 217922 || _loc7_ == 280022 || _loc7_ == 280032)
               {
                  _loc3_.writeInt(1);
               }
               else
               {
                  _loc3_.writeInt(0);
               }
               _loc3_.writeInt(param1[6][_loc4_][6]);
               _loc4_++;
            }
         }
         var _loc5_:int = int(param1[7].length);
         if(_loc5_ > 20 - _loc2_)
         {
            _loc5_ = 20 - _loc2_;
         }
         _loc3_.writeShort(_loc5_);
         if(_loc5_ > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc3_.writeInt(param1[7][_loc6_][0]);
               _loc6_++;
            }
         }
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendSkillCastSelectPoint(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:ByteArray = new ByteArray();
         _loc5_.endian = "bigEndian";
         _loc5_.writeShort(param1);
         _loc5_.writeShort(param2);
         _loc5_.writeShort(param3);
         _loc5_.writeByte(param4);
         SendData.sendGameData(_loc5_);
      }
      
      public static function learnSkill(param1:int) : void
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.endian = "bigEndian";
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function forgetSkill() : void
      {
         var _loc1_:ByteArray = new ByteArray();
         _loc1_.endian = "bigEndian";
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendChangeSkillSettiongs(param1:String) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1293);
         _loc2_.writeUTF(param1);
         SendData.sendGameData(_loc2_);
         LogManager.logTrace("net.protocol.fight.Send"," 发送玩家快捷键设置：",param1);
      }
      
      public static function flyItemHitAttack(param1:Object) : void
      {
         var _loc6_:ByteArray = BufferFactory.createBufferEx(1304);
         var _loc2_:Array = param1.hitArr;
         var _loc3_:Array = param1.hitItemArr;
         var _loc9_:int = int(param1.sendPlayerID);
         var _loc4_:ShootData = GameData.g_shootList.getShoot(param1.id);
         if(!_loc4_)
         {
            return;
         }
         try
         {
            _loc4_ = DataSkillControl.getInstance().getShootSkillDataFromListOrXML(_loc4_.shootid);
         }
         catch(error:Error)
         {
         }
         var _loc5_:RoleData = null;
         if(_loc9_ > 0)
         {
            _loc5_ = GameData.g_playerList.getPlayer(_loc9_);
         }
         else
         {
            _loc5_ = GameData.g_monsterList.getMonster(_loc9_);
         }
         if(_loc5_ == null || Boolean(_loc5_.isDead))
         {
            return;
         }
         _loc6_.writeInt(param1.id);
         _loc6_.writeInt(param1.sendPlayerID);
         _loc6_.writeShort(param1.x);
         _loc6_.writeShort(param1.y);
         _loc6_.writeShort(param1.h);
         _loc6_.writeByte(param1.dir);
         _loc6_.writeShort(param1.xRange);
         _loc6_.writeShort(param1.yRange);
         _loc6_.writeShort(param1.zRange);
         _loc6_.writeInt(_loc4_.lifecycle - param1.lifecycle);
         _loc6_.writeInt(param1.targetId);
         _loc6_.writeInt(param1.doubleHit);
         var _loc11_:int = _loc4_.lifecycle - param1.lifecycle;
         var _loc7_:uint = 0;
         var _loc8_:int = int(_loc2_.length);
         if(_loc8_ > 20)
         {
            _loc8_ = 20;
         }
         _loc6_.writeShort(_loc8_);
         while(_loc7_ < _loc8_)
         {
            _loc6_.writeInt(_loc2_[_loc7_][0]);
            _loc6_.writeInt(_loc2_[_loc7_][1]);
            _loc6_.writeInt(_loc2_[_loc7_][2]);
            _loc6_.writeInt(_loc2_[_loc7_][4]);
            _loc6_.writeInt(_loc2_[_loc7_][5]);
            _loc6_.writeInt(0);
            _loc6_.writeInt(_loc2_[_loc7_][6]);
            _loc7_++;
         }
         _loc7_ = 0;
         var _loc10_:int = int(_loc3_.length);
         if(_loc10_ > 20 - _loc8_)
         {
            _loc10_ = 20 - _loc8_;
         }
         _loc6_.writeShort(_loc10_);
         while(_loc7_ < _loc10_)
         {
            _loc6_.writeInt(_loc3_[_loc7_][0]);
            _loc7_++;
         }
         SendData.sendGameData(_loc6_);
      }
      
      public static function getQuickKeySetting() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1315);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendFlyItemAttackFlyItem(param1:ShootData, param2:ShootData, param3:int = 0) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(36880);
         _loc4_.writeInt(param1.id);
         _loc4_.writeShort(param1.x);
         _loc4_.writeShort(param1.y);
         _loc4_.writeShort(param1.h);
         _loc4_.writeByte(param1.dir);
         _loc4_.writeShort(param1.rangeX);
         _loc4_.writeShort(param1.rangeY);
         _loc4_.writeShort(param1.rangeZ);
         _loc4_.writeInt(param1.lifecycle - param1.lifecycle + param1.hitSpace - param1.nextHitTime);
         _loc4_.writeInt(param2.id);
         _loc4_.writeShort(param2.x);
         _loc4_.writeShort(param2.y);
         _loc4_.writeShort(param2.h);
         _loc4_.writeByte(param2.dir);
         _loc4_.writeShort(param2.rangeX);
         _loc4_.writeShort(param2.rangeY);
         _loc4_.writeShort(param2.rangeZ);
         _loc4_.writeInt(param2.lifecycle - param2.lifecycle + param2.hitSpace - param2.nextHitTime);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function sendAttackMove2(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(36891);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendMonsterXY(param1:MonsterData) : void
      {
         if(staticCFG.debugMode != 1)
         {
            return;
         }
      }
      
      public static function plug_in_add_buff(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1321);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendDelayBuff(param1:uint, param2:int = 0) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1339);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function log_act_body(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8356);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendPlayerSkillEventToCD() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1335);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendPlayerChangeBuff(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1345);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendPlayerSkillCdDown(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1346);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendPlayerSetFlyitemAppear(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1348);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendBuffDisappear(param1:uint) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(36885);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

