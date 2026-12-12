package control.compete
{
   import cfg.Global;
   import control.room.RoomControl;
   import data.GameData;
   import event.LocalEvent;
   import ui.prompt.PromptControl;
   import ui.room.PK2.PK2ChannelCompete;
   import ui.room.PK2.PK2ChannelControler;
   import ui.room.pk3.PK3ChannelControler;
   import utils.HashMap;
   
   public class CompeteChannelDataControl
   {
      
      public static const CHANNEL_NUM:int = 3;
      
      private static var g_typeToIndex:Array;
      
      private static var g_instance:CompeteChannelDataControl;
      
      public static const MODE_NAME:Array = ["新手频道","初级频道","高级频道","决斗王","决斗王","80级场","角斗场"];
      
      public static const ALL_COMPETE_CHANNEL:Array = [[1,2,3,18,49,54],[50,51,9],[40],[26,27,28]];
      
      public static const ROOM_TYPE_ARR:Array = [0,1,2,3];
      
      public static const ROOM_ARENA_TYPE_ARR:Array = [0,19,20,21,22];
      
      private var m_soulChannelMap:HashMap;
      
      private var m_soulGroupVec:Vector.<Array>;
      
      private var m_soulGroupVec1:Vector.<Array>;
      
      private var m_dataArr:Array;
      
      private var m_xml:Object;
      
      public function CompeteChannelDataControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("CompeteChannelDataControl是单例");
         }
         m_dataArr = [];
         init();
         initTime();
      }
      
      public static function typeToIndex(param1:int) : int
      {
         var _loc2_:int = 0;
         if(!g_typeToIndex)
         {
            g_typeToIndex = [];
            _loc2_ = 0;
            while(_loc2_ < ROOM_TYPE_ARR.length)
            {
               g_typeToIndex[ROOM_TYPE_ARR[_loc2_]] = _loc2_;
               _loc2_++;
            }
         }
         return g_typeToIndex[param1];
      }
      
      public static function getInstance() : CompeteChannelDataControl
      {
         if(!g_instance)
         {
            g_instance = new CompeteChannelDataControl();
         }
         return g_instance;
      }
      
      public function getSoulArrByGroup(param1:int, param2:int) : Array
      {
         if(param2 > 50)
         {
            return m_soulGroupVec[param1] as Array;
         }
         return m_soulGroupVec1[param1] as Array;
      }
      
      public function getCurrentPkKingChannel() : int
      {
         return getChannelBySoul(GameData.me.soulID,GameData.me.level);
      }
      
      public function getChannelBySoulInArena(param1:int) : int
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         for each(var _loc4_:Object in m_xml)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               if(_loc4_["Params"] == 1)
               {
                  _loc2_ = _loc4_["AllowSouls"];
                  _loc3_ = _loc2_.split(",");
                  _loc5_ = 0;
                  while(_loc5_ < _loc3_.length)
                  {
                     if(param1 == _loc3_[_loc5_])
                     {
                        return int(_loc4_["ChannelId"]);
                     }
                     _loc5_++;
                  }
               }
            }
         }
         return null;
      }
      
      public function GroupSoulArrInArena() : Array
      {
         var _loc1_:String = null;
         var _loc2_:Array = null;
         var _loc4_:Array = [];
         for each(var _loc3_:Object in m_xml)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               if(_loc3_["Params"] == 1)
               {
                  _loc1_ = _loc3_["AllowSouls"];
                  _loc2_ = _loc1_.split(",");
                  i = 0;
                  while(i < _loc2_.length)
                  {
                     _loc2_[i] = int(_loc2_[i]);
                     i = Number(i) + 1;
                  }
                  _loc4_.push(_loc2_);
               }
            }
         }
         return _loc4_;
      }
      
      public function getGroupSoulArrBySoulId(param1:int, param2:int) : Array
      {
         var _loc4_:int = 0;
         var _loc6_:Array = GroupSoulArrInArena();
         var _loc3_:Array = [];
         var _loc5_:int;
         switch((_loc5_ = this.getChannelBySoulInArena(param2)) - 19)
         {
            case 0:
               _loc3_ = _loc6_[0];
               _loc4_ = 0;
               break;
            case 1:
               _loc3_ = _loc6_[1];
               _loc4_ = 1;
               break;
            case 2:
               _loc3_ = _loc6_[2];
               _loc4_ = 2;
         }
         if(param1 == _loc4_)
         {
            return _loc3_;
         }
         return _loc6_[param1];
      }
      
      public function getChannelBySoul(param1:int, param2:int) : int
      {
         var _loc3_:int = 0;
         var _loc4_:Array = m_soulChannelMap.getValue(param1);
         if(RoomControl.getInstance().panelType == 12)
         {
            return _loc4_[2];
         }
         if(_loc4_)
         {
            if(param2 <= 50)
            {
               return _loc4_[0];
            }
            return _loc4_[1];
         }
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            PromptControl.getInstance().debugText(param1 + "该武魂没有配到决斗王频道里！！！",1);
            _loc3_++;
         }
         return 0;
      }
      
      public function init() : void
      {
         m_xml = Global.g_ResourcesManager.getResXMLObject("propChannel");
         update();
      }
      
      public function initTime() : void
      {
         Global.g_LocalEvents.addEventListener("TIME_CHANGE_DEBUG",onTimeChange);
      }
      
      private function onTimeChange(param1:LocalEvent) : void
      {
         update();
      }
      
      public function update() : void
      {
         var _loc3_:Object = null;
         var _loc4_:CompeteChannelData = null;
         var _loc1_:Array = null;
         if(!m_xml)
         {
            init();
         }
         m_soulChannelMap = new HashMap();
         m_soulGroupVec = new Vector.<Array>();
         m_soulGroupVec1 = new Vector.<Array>();
         for each(_loc3_ in m_xml)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = new CompeteChannelData(_loc3_);
               m_dataArr[_loc4_.channel] = _loc4_;
               if(_loc4_.isPKKing)
               {
                  if(_loc4_.type == 1)
                  {
                     if(_loc4_.maxSoulLevel == 100)
                     {
                        m_soulGroupVec.push(_loc4_.soulsAllowArr);
                     }
                     else
                     {
                        m_soulGroupVec1.push(_loc4_.soulsAllowArr);
                     }
                  }
                  for each(var _loc2_:int in _loc4_.soulsAllowArr)
                  {
                     _loc1_ = m_soulChannelMap.getValue(_loc2_);
                     if(!_loc1_)
                     {
                        _loc1_ = [];
                     }
                     if(_loc4_.arrParams[0] == 1)
                     {
                        if(_loc4_.channel != ROOM_ARENA_TYPE_ARR[4])
                        {
                           _loc1_[2] = _loc4_.channel;
                        }
                     }
                     else if(_loc4_.maxSoulLevel == 100)
                     {
                        _loc1_[1] = _loc4_.channel;
                     }
                     else if(_loc4_.maxSoulLevel == 50)
                     {
                        _loc1_[0] = _loc4_.channel;
                     }
                     m_soulChannelMap.put(_loc2_,_loc1_);
                  }
               }
            }
         }
      }
      
      public function getChannelMaxLevel(param1:int) : int
      {
         if(m_dataArr[param1])
         {
            return (m_dataArr[param1] as CompeteChannelData).maxLevel;
         }
         return 0;
      }
      
      public function getChannelMinLevel(param1:int) : int
      {
         if(m_dataArr[param1])
         {
            return (m_dataArr[param1] as CompeteChannelData).minLevel;
         }
         return 101;
      }
      
      public function getChannelInfo(param1:int) : String
      {
         if(m_dataArr[param1])
         {
            return (m_dataArr[param1] as CompeteChannelData).channelInfo;
         }
         return " ";
      }
      
      public function getChannelData(param1:int) : CompeteChannelData
      {
         return m_dataArr[param1] as CompeteChannelData;
      }
      
      public function checkCanEnter(param1:int) : Boolean
      {
         var _loc2_:CompeteChannelData = null;
         if(m_dataArr[param1])
         {
            _loc2_ = m_dataArr[param1];
            if(GameData.me.competeLevel < _loc2_.minLevel || GameData.me.competeLevel > _loc2_.maxLevel)
            {
               return false;
            }
            if(_loc2_.checkIsOpen() == false)
            {
               return false;
            }
            return true;
         }
         return false;
      }
      
      public function curSoulCanEnter(param1:int) : Boolean
      {
         var _loc2_:CompeteChannelData = null;
         if(m_dataArr[param1])
         {
            _loc2_ = m_dataArr[param1];
            return _loc2_.checkSoulLevel(GameData.me.level);
         }
         return false;
      }
      
      public function getChannelIdBySelectIndex(param1:int, param2:int) : int
      {
         var _loc3_:int = 0;
         if(param1 - 1 < ALL_COMPETE_CHANNEL.length && param2 - 1 < ALL_COMPETE_CHANNEL[param1 - 1].length)
         {
            _loc3_ = int(ALL_COMPETE_CHANNEL[param1 - 1][param2 - 1]);
         }
         else
         {
            _loc3_ = -1;
         }
         switch(_loc3_ - 32)
         {
            case 0:
            case 4:
            case 8:
               _loc3_ += GameData.me.country - 1;
         }
         return _loc3_;
      }
      
      public function getFirstPK2Room() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(PK2ChannelCompete.checkIsOpen())
         {
            return PK2ChannelControler.CHANNEL_ARR[3];
         }
         _loc1_ = 1;
         while(_loc1_ < PK2ChannelControler.CHANNEL_ARR.length)
         {
            _loc2_ = int(PK2ChannelControler.CHANNEL_ARR[_loc1_]);
            if(this.checkCanEnter(_loc2_) && curSoulCanEnter(_loc2_))
            {
               return _loc2_;
            }
            _loc1_++;
         }
         return PK2ChannelControler.CHANNEL_ARR[0];
      }
      
      public function getFirstPK3Room() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc1_ = 1;
         while(_loc1_ < PK3ChannelControler.CHANNEL_ARR.length)
         {
            _loc2_ = int(PK3ChannelControler.CHANNEL_ARR[_loc1_]);
            if(this.checkCanEnter(_loc2_) && curSoulCanEnter(_loc2_))
            {
               return _loc2_;
            }
            _loc1_++;
         }
         return PK3ChannelControler.CHANNEL_ARR[1];
      }
      
      public function getDefaultIndex(param1:int) : int
      {
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         loop2:
         switch(param1 - 1)
         {
            case 0:
               _loc3_ = 1;
               while(_loc3_ < ALL_COMPETE_CHANNEL[0].length)
               {
                  _loc6_ = int(ALL_COMPETE_CHANNEL[0][_loc3_]);
                  if(GameData.me.competeLevel >= getChannelMinLevel(_loc6_) && GameData.me.competeLevel <= getChannelMaxLevel(_loc6_))
                  {
                     return _loc3_ + 1;
                  }
                  _loc3_++;
               }
               break;
            case 1:
            case 2:
               _loc4_ = [101];
               _loc5_ = 0;
               while(true)
               {
                  if(_loc5_ >= ALL_COMPETE_CHANNEL[param1 - 1].length)
                  {
                     break loop2;
                  }
                  _loc6_ = int(ALL_COMPETE_CHANNEL[param1 - 1][_loc5_]);
                  _loc2_ = int(GameData.me.level);
                  if(_loc2_ < _loc4_[_loc5_])
                  {
                     break;
                  }
                  _loc5_++;
               }
               if(_loc5_ - 1 < 0)
               {
                  return 1;
               }
               return _loc5_;
         }
         return 1;
      }
   }
}

