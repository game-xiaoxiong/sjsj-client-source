package utils
{
   import com.adobe.serialization.json.JSON;
   import control.buff.IBuff;
   import control.buff.IBuffContainer;
   import control.map.MapControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.PlayerData;
   import data.ServerList;
   import flash.events.Event;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestHeader;
   import flash.net.URLVariables;
   import flash.utils.Dictionary;
   import func.PKRace.PKMD5;
   
   public class BattleUtils
   {
      
      private static var m_index:int = 1001;
      
      private static var moveX:int;
      
      private static var moveY:int;
      
      private static var warCount:int = 0;
      
      private static var moveCount:int = 0;
      
      private static var warContent:String = "";
      
      private static var moveContent:String = "";
      
      private static var m_skillAttack:Array = [];
      
      public function BattleUtils()
      {
         super();
      }
      
      public static function resetData() : void
      {
         m_index = 1001;
         m_skillAttack = [];
      }
      
      private static function createWarContent(param1:Array) : void
      {
         var _loc2_:String = com.adobe.serialization.json.JSON.encode(param1);
         if(warContent != "")
         {
            warContent += "\n" + _loc2_;
         }
         else
         {
            warContent += _loc2_;
         }
         warCount = warCount + 1;
         if(warCount == 50)
         {
            sendWarContent();
         }
      }
      
      private static function createMoveContent(param1:Array) : void
      {
         var _loc2_:String = com.adobe.serialization.json.JSON.encode(param1);
         if(moveContent != "")
         {
            moveContent += "\n" + _loc2_;
         }
         else
         {
            moveContent += _loc2_;
         }
         moveCount = moveCount + 1;
         if(moveCount == 30)
         {
            sendMoveContent();
         }
      }
      
      public static function sendWarContent() : void
      {
         if(warCount > 0)
         {
            send("WheelBattle",warContent);
            warContent = "";
            warCount = 0;
         }
      }
      
      public static function sendMoveContent() : void
      {
         if(moveCount > 0)
         {
            send("WheelMove",moveContent);
            moveContent = "";
            moveCount = 0;
         }
      }
      
      public static function send(param1:String, param2:String = "") : void
      {
         var _loc6_:String = param2;
         var _loc4_:URLVariables = new URLVariables();
         _loc4_.json = _loc6_;
         var _loc3_:URLRequest = new URLRequest("http://log.catearsgame.com/game/bulk/" + param1);
         var _loc7_:String = PKMD5.hash(_loc6_ + "db43639a06d562bc195e923fc312d8d1");
         _loc3_.requestHeaders = new Array(new URLRequestHeader("Content-Type","application/x-ndjson"),new URLRequestHeader("gameCode","sjsj"),new URLRequestHeader("sign",_loc7_));
         _loc3_.data = _loc6_;
         _loc3_.method = "POST";
         var _loc5_:URLLoader = new URLLoader();
         _loc5_.addEventListener("complete",onURLLoaderCompleteEvent);
         _loc5_.addEventListener("ioError",onURLLoaderErrorEvent);
         _loc5_.addEventListener("diskError",onURLLoaderErrorEvent);
         _loc5_.addEventListener("networkError",onURLLoaderErrorEvent);
         _loc5_.addEventListener("verifyError",onURLLoaderErrorEvent);
         _loc5_.addEventListener("securityError",onURLLoaderErrorEvent);
         _loc5_.load(_loc3_);
      }
      
      private static function onURLLoaderCompleteEvent(param1:Event) : void
      {
         var _loc2_:XML = new XML(param1.target.data);
         trace(_loc2_);
      }
      
      private static function onURLLoaderErrorEvent(param1:Event) : void
      {
         trace("onURLLoaderErrorEvent");
      }
      
      private static function dumpObject(param1:*, param2:String = "") : void
      {
         var _loc3_:* = undefined;
         for(var _loc4_:String in param1)
         {
            _loc3_ = param1[_loc4_];
            if(_loc3_ != null && typeof _loc3_ == "object")
            {
               trace(param2 + _loc4_ + ": {");
               dumpObject(_loc3_,param2 + "  ");
               trace(param2 + "}");
            }
            else
            {
               trace(param2 + _loc4_ + ": " + _loc3_);
            }
         }
      }
      
      public static function cerateMoveData(param1:int) : void
      {
         var _loc3_:PlayerData = null;
         var _loc2_:Array = null;
         if(RoomControl.getInstance().checkInWheelRoom() || RoomControl.getInstance().checkInSendReportRoom())
         {
            _loc3_ = GameData.me;
            if(_loc3_)
            {
               if(_loc3_.x != moveX || _loc3_.y != moveY)
               {
                  _loc2_ = new Array({
                     "serverid":ServerList.lineId,
                     "fightType":RoomControl.getInstance().stateData.roomType,
                     "fightid":ServerList.gameserToken,
                     "mapid":MapControl.getInstance().mapData.id,
                     "status":param1,
                     "uroleid":_loc3_.id,
                     "soulId":_loc3_.soulID,
                     "account":GameData.me.account,
                     "pos":"{" + _loc3_.x + "," + _loc3_.y + "," + _loc3_.h + "}",
                     "time":DateManage.getInstance().getReportTime().time,
                     "server":CommonUtils.getServerDesc()
                  });
                  createMoveContent(_loc2_);
                  moveX = _loc3_.x;
                  moveY = _loc3_.y;
               }
            }
         }
      }
      
      public static function createData(param1:int, param2:int, param3:int = 0) : void
      {
      }
      
      public static function createShootData(param1:int, param2:int, param3:int = 0) : void
      {
      }
      
      public static function createHitData(param1:int, param2:int) : void
      {
      }
      
      private static function getCost(param1:int, param2:int) : String
      {
         var _loc3_:String = "{";
         if(param2 > 0)
         {
            switch(param1 - 1)
            {
               case 0:
               case 1:
                  _loc3_ += "MP," + param2;
                  break;
               case 2:
               case 3:
               case 4:
                  _loc3_ += "HP," + param2;
            }
         }
         return _loc3_ + "}";
      }
      
      private static function getRest(param1:int, param2:int) : String
      {
         var _loc3_:String = "{";
         if(param2 > 0)
         {
            switch(param1 - 1)
            {
               case 0:
               case 1:
                  _loc3_ += "MP," + GameData.me.MP;
                  break;
               case 2:
               case 3:
               case 4:
                  _loc3_ += "HP," + GameData.me.HP;
            }
         }
         return _loc3_ + "}";
      }
      
      private static function getBuffList(param1:PlayerData) : String
      {
         var _loc3_:Dictionary = null;
         var _loc4_:IBuff = null;
         var _loc5_:String = "{";
         var _loc2_:IBuffContainer = param1.buffContainer;
         if(_loc2_)
         {
            _loc3_ = param1.buffContainer.getAllBuff();
         }
         if(_loc3_)
         {
            for each(_loc4_ in _loc3_)
            {
               if(_loc4_ && _loc4_.data)
               {
                  _loc5_ += _loc4_.data.id.toString() + ",";
               }
            }
         }
         return _loc5_ + "}";
      }
      
      private static function getAttackId(param1:int, param2:*) : String
      {
         var _loc3_:int = 0;
         if(m_skillAttack[param1])
         {
            _loc3_ = int(m_skillAttack[param1]);
            if(param2 == 1 || param2 == 3)
            {
               _loc3_ += 1;
               m_skillAttack[param1] = _loc3_;
            }
         }
         else
         {
            _loc3_ = m_index;
            m_skillAttack[param1] = _loc3_;
         }
         return _loc3_.toString();
      }
      
      private static function getSkillFlyItem(param1:Array) : String
      {
         var _loc2_:int = 0;
         var _loc3_:String = "{";
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ += param1[_loc2_].toString();
            if(_loc2_ < param1.length - 1)
            {
               _loc3_ += ",";
            }
            _loc2_++;
         }
         return _loc3_ + "}";
      }
   }
}

