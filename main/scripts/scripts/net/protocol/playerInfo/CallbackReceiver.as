package net.protocol.playerInfo
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.compete.CompeteModule;
   import data.GameData;
   import data.PlayerData;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import func.barracks.data.GodCampIconOtherData;
   import net.Gateway;
   import ui.otherPlayerInfo.OtherPlayerInfoControl;
   import ui.profile.RoleInfoManager;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.playerInfo.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(816,receivePlayerBasicInfo);
         Gateway.register(817,receivePlayerSoulInfo);
         Gateway.register(290,receivePlayerExpLimitUp);
         Gateway.register(818,receivePlayerMedalInfo);
      }
      
      public static function receivePlayerMedalInfo(param1:ByteArray) : void
      {
         OtherPlayerInfoControl.getInstance().resetMedalData(param1);
      }
      
      public static function receivePlayerBasicInfo(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         _loc7_ = 0;
         var _loc5_:String = null;
         var _loc15_:int = 0;
         trace("收到了playerBasicInfo!!!");
         var _loc9_:int = param1.readInt();
         trace("pid为:",_loc9_);
         if(_loc9_ <= 0)
         {
            trace("playerBasicInfo 中收到的pid不是正数，没有找到玩家");
            return;
         }
         var _loc14_:int = param1.readInt();
         _loc6_ = int(param1.readUnsignedByte());
         if(_loc6_ == 0)
         {
            trace("playerBasicInfo 中属性为空");
            return;
         }
         var _loc11_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc6_)
         {
            _loc8_ = param1.readShort();
            _loc2_ = param1.readInt();
            _loc11_.push([_loc8_,_loc2_]);
            _loc7_++;
         }
         var _loc13_:String = ByteArrayUtils.readString(param1);
         var _loc12_:String = ByteArrayUtils.readString(param1);
         _loc6_ = param1.readInt();
         var _loc10_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc6_)
         {
            _loc5_ = param1.readUTF();
            _loc15_ = param1.readInt();
            _loc10_.push([_loc5_,_loc15_]);
            _loc7_++;
         }
         var _loc4_:GodCampIconOtherData = new GodCampIconOtherData(param1);
         var _loc3_:Array = [];
         _loc3_.push(_loc13_,_loc11_);
         _loc3_.push(_loc12_,_loc11_);
         OtherPlayerInfoControl.getInstance().resetPlayerData(_loc9_,_loc11_,_loc14_,_loc13_,_loc4_,_loc12_,_loc10_);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("RECEIVE_BASIC_INFO",_loc3_));
      }
      
      private static function readSoulData(param1:ByteArray) : SoulSlotData
      {
         var _loc3_:SoulSlotData = new SoulSlotData();
         _loc3_.slotId = param1.readByte();
         var _loc2_:String = param1.readUTF();
         _loc3_.ball = ByteArrayUtils.readGoodsInfo(param1);
         _loc3_.ball.treasureItem = ByteArrayUtils.readOtherTreasureItem(param1);
         _loc3_.mentalMethodScore = param1.readInt();
         _loc3_.ball.specId = _loc2_;
         _loc3_.itemId = _loc3_.ball.itemId;
         return _loc3_;
      }
      
      public static function receivePlayerSoulInfo(param1:ByteArray) : void
      {
         var _loc2_:PlayerData = null;
         trace("收到了playerSoulInfo!!!");
         var _loc4_:int = param1.readInt();
         trace("pid是:",_loc4_);
         if(_loc4_ <= 0)
         {
            trace("pid不是正数:",_loc4_);
            return;
         }
         var _loc3_:SoulSlotData = readSoulData(param1);
         OtherPlayerInfoControl.getInstance().resetSoulInfo(_loc4_,_loc3_);
         if(staticCFG.isPkMode)
         {
            _loc2_ = GameData.g_playerList.getPlayer(_loc4_);
            if(_loc2_)
            {
               _loc2_.currentSlotData = _loc3_;
               if(!CompeteModule.getInstance().hasShowOrbmentSkill)
               {
                  _loc2_.currentSlotData.ball.orbmentSkill = _loc2_.currentOrbmentSkill;
               }
               else
               {
                  _loc2_.currentOrbmentSkill = _loc2_.currentSlotData.ball.orbmentSkill;
               }
               RoleInfoManager.updateOtherOrbmentInfo(_loc2_);
            }
         }
         CompeteModule.getInstance().getSlotInfo(_loc4_,_loc3_);
      }
      
      public static function receivePlayerExpLimitUp(param1:ByteArray) : void
      {
         var _loc2_:uint = param1.readUnsignedInt();
         var _loc3_:uint = uint(GameData.me.maxExp);
         if(_loc2_ > _loc3_)
         {
         }
         GameData.me.maxExp = _loc2_;
      }
      
      public static function receivePlayerSportsInfo(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
      }
   }
}

