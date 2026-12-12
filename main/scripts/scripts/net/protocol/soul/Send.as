package net.protocol.soul
{
   import data.GameData;
   import data.soul.SoulModel;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import net.BufferFactory;
   import net.SendData;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.PKKingControl;
   import ui.soul.SoulControl;
   import ui.soul.soulForce.RollAbilityControl;
   import ui.soul.soulInfo.weaponSoul.SoulTreasureControl;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.soul.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function sendReqSoulList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5633);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendEquipSoulBall(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(5635);
         _loc4_.writeByte(param1);
         _loc4_.writeInt(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function sendSwitchSoul(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5637);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
         PKKingControl.getInstance().changingSoul = true;
      }
      
      public static function sendSoulLevelUpSkill(param1:int, param2:int, param3:int = 0) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(5644);
         _loc4_.writeByte(param1);
         _loc4_.writeByte(param2);
         _loc4_.writeByte(param3);
         SendData.sendGameData(_loc4_);
      }
      
      public static function sendSoulLevelDownSkill(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5738);
         _loc3_.writeByte(param1);
         _loc3_.writeByte(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendFeedSoulId(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5646);
         _loc3_.writeByte(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendUnlockSwitchSoul(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5650);
         _loc2_.writeByte(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendLockEquipSoulball(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5653);
         _loc3_.writeInt(param1);
         _loc3_.writeByte(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendUnLockEquipSoulball(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5655);
         _loc3_.writeInt(param1);
         _loc3_.writeByte(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendSealSoulBall(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5658);
         _loc2_.writeByte(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendSkillQuick(param1:int, param2:int, param3:int, param4:int = 0) : void
      {
         if(param1 > 4 || param1 < 1)
         {
            return;
         }
         if(param2 != 100 && (param2 < 11 || param2 > 16))
         {
            return;
         }
         if(param3 >= 3)
         {
            return;
         }
         var _loc6_:ByteArray = BufferFactory.createBufferEx(5662);
         _loc6_.writeByte(param1);
         _loc6_.writeByte(param2);
         _loc6_.writeByte(param3);
         SendData.sendGameData(_loc6_);
         var _loc5_:int = int(SoulModel.getInstance().getSoul(param1).ball.soulBallActiveSkill[param2 - 11]);
         if(param2 == 100)
         {
            _loc5_ = param4;
         }
         SoulModel.getInstance().updateSkill(param1,param3 + 2,_loc5_);
      }
      
      public static function extendSoulAbilit(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5663);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function aheadExtendShoul(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5665);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
         PromptControl.getInstance().debugText("申请魂力解放，Slot：" + param1 + ";rand:" + param2);
      }
      
      public static function requestClearAbility(param1:int, param2:int) : void
      {
         RollAbilityControl.g_itemId = param1;
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5671);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function changeSoulAbilit(param1:int, param2:Array) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5667);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2.length);
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < param2.length)
         {
            _loc3_.writeInt(param2[_loc4_]);
            _loc4_++;
         }
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestClearAbilityOffLine() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5673);
         SendData.sendGameData(_loc1_);
      }
      
      public static function addSoulForceExp(param1:int, param2:int, param3:int, param4:int = 0) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(1052);
         _loc5_.writeByte(param1);
         _loc5_.writeInt(param2);
         if(param3 > 99)
         {
            param3 = 99;
         }
         _loc5_.writeByte(param3);
         _loc5_.writeByte(param4);
         SendData.sendGameData(_loc5_);
      }
      
      public static function sendCloseRollSoulForce() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5675);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendChooseAbility(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5677);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendSwitchSoulInMultiSoulScene() : void
      {
         var _loc2_:int = 0;
         var _loc3_:ByteArray = null;
         var _loc4_:int = int(GameData.me.slotID);
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = (_loc4_ + _loc2_) % 4 + 1;
            if(SoulModel.getInstance().getSoul(_loc1_))
            {
               _loc3_ = BufferFactory.createBufferEx(5639);
               _loc3_.writeInt(_loc1_);
               SendData.sendGameData(_loc3_);
               return;
            }
            _loc2_++;
         }
      }
      
      public static function sendChangeSoulInMultiSoulScene(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5639);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendWeaponSoulLevelUp(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5716);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendInscriptionAddHole(param1:int, param2:Array) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(5718);
         _loc4_.writeInt(param1);
         _loc4_.writeInt(param2.length);
         for each(var _loc3_:int in param2)
         {
            _loc4_.writeInt(_loc3_);
         }
         SendData.sendGameData(_loc4_);
      }
      
      public static function sendInscriptionOpen(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5720);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendGetSpiritCompenstateData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1150);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetSpiritCompenstateReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1152);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendGetSoulTreasureData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1841);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendSoulTreasureSearch(param1:int, param2:String) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1843);
         _loc3_.writeInt(param1);
         _loc3_.writeUTF(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendSoulTreasureLogin() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1849);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendSoulTreasureOut(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1845);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function setSoulTreasureUseful(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1847);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function equipSoulTreasure(param1:int, param2:String) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5722);
         _loc3_.writeInt(param1);
         _loc3_.writeUTF(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function smeltSoulTreasure(param1:Dictionary) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1851);
         var _loc5_:int = 0;
         var _loc4_:int = int(_loc2_.position);
         _loc2_.writeInt(_loc5_);
         for each(var _loc3_:String in param1)
         {
            _loc2_.writeUTF(_loc3_);
            _loc5_++;
         }
         if(_loc5_ > 0)
         {
            _loc2_.position = _loc4_;
            _loc2_.writeInt(_loc5_);
            SendData.sendGameData(_loc2_);
            SoulTreasureControl.getInstance.createCacheSemltMaterial(param1);
         }
      }
      
      public static function levelUpSoulTreasure(param1:String) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5724);
         _loc2_.writeUTF(param1);
         SendData.sendGameData(_loc2_);
         SoulTreasureControl.getInstance.createCacheLevelUp(param1);
      }
      
      public static function getOldBarrackReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1853);
         SendData.sendGameData(_loc1_);
      }
      
      public static function makeGodSoulTreasure(param1:String) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1856);
         _loc2_.writeUTF(param1);
         SendData.sendGameData(_loc2_);
         SoulTreasureControl.getInstance.createCacheMakeGod(param1);
      }
      
      public static function sendSoulSkinUpdate() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1154);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendEquipSoulSkin(param1:int, param2:String) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1156);
         _loc3_.writeUTF(param2);
         _loc3_.writeByte(param1);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendSoulMaskStatus(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5790);
         _loc3_.writeShort(param1);
         _loc3_.writeShort(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendUnEquipSoulSkin(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1158);
         _loc2_.writeByte(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendSoulRebirth(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5728);
         _loc2_.writeInt(1);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendSoulRebirthSeal(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5730);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendSoulRebirthAddPoint(param1:Array) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5732);
         _loc3_.writeInt(1);
         _loc3_.writeInt(SoulModel.getInstance().curShowSoul.slotId);
         var _loc2_:int = 0;
         for(var _loc4_ in param1)
         {
            if(param1[_loc4_] && param1[_loc4_] > 0)
            {
               _loc2_ += 1;
            }
         }
         _loc3_.writeByte(_loc2_);
         for(_loc4_ in param1)
         {
            if(param1[_loc4_] && param1[_loc4_] > 0)
            {
               _loc3_.writeInt(_loc4_);
               _loc3_.writeInt(param1[_loc4_]);
            }
         }
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendGetExpBuff(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5734);
         _loc2_.writeByte(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendSoulSealData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30280);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendSoulSealLottery(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30282);
         _loc2_.writeShort(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendSoulSealExchange(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(30284);
         _loc5_.writeInt(param1);
         _loc5_.writeInt(param2);
         _loc5_.writeInt(param3);
         _loc5_.writeInt(param4);
         SendData.sendGameData(_loc5_);
      }
      
      public static function sendSoulResetPoint() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5736);
         _loc1_.writeInt(SoulModel.getInstance().curShowSoul.slotId);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendQuickEquipmentTreasure() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5940);
         _loc1_.writeInt(SoulModel.getInstance().curShowSoul.slotId);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendActiveComboHSkill(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5788);
         _loc2_.writeInt(SoulModel.getInstance().curShowSoul.slotId);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendBeastLevelUp(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(1174);
         _loc5_.writeByte(param1);
         _loc5_.writeInt(param2);
         _loc5_.writeInt(param3);
         _loc5_.writeInt(param4);
         _loc5_.writeInt(SoulControl.getInstance().beastSlot);
         SendData.sendGameData(_loc5_);
      }
      
      public static function sendBeastBroken(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1176);
         _loc3_.writeByte(param1);
         _loc3_.writeInt(param2);
         _loc3_.writeInt(SoulControl.getInstance().beastSlot);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendBeastRelease(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1178);
         _loc3_.writeByte(param1);
         _loc3_.writeInt(param2);
         _loc3_.writeInt(SoulControl.getInstance().beastSlot);
         SendData.sendGameData(_loc3_);
      }
      
      public static function sendBeastBattle(param1:int, param2:int, param3:int = 0) : void
      {
         var _loc4_:ByteArray = BufferFactory.createBufferEx(1190);
         _loc4_.writeByte(param1);
         _loc4_.writeInt(param2);
         if(param3 == 0)
         {
            _loc4_.writeInt(SoulControl.getInstance().beastSlot);
         }
         else
         {
            _loc4_.writeInt(param3);
         }
         SendData.sendGameData(_loc4_);
      }
      
      public static function sendUpdateDiyBag(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1204);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendUpdateDiyItem(param1:int, param2:int, param3:String, param4:int = 0) : void
      {
         var _loc5_:ByteArray = BufferFactory.createBufferEx(1206);
         _loc5_.writeByte(param1);
         _loc5_.writeInt(param2);
         _loc5_.writeUTF(param3);
         _loc5_.writeInt(param4);
         SendData.sendGameData(_loc5_);
      }
      
      public static function sendSoulExtendAbility(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5669);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

