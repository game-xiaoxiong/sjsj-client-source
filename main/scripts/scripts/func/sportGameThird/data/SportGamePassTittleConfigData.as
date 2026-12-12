package func.sportGameThird.data
{
   import cfg.Global;
   import data.GameData;
   import data.PlayerData;
   import flash.utils.Dictionary;
   
   public class SportGamePassTittleConfigData
   {
      
      private static var m_iInstance:SportGamePassTittleConfigData;
      
      private var m_dicTittle:Dictionary;
      
      private var m_dicTop:Dictionary;
      
      private var m_dicNation:Dictionary;
      
      private var m_arrOthers:Array;
      
      private var m_arrSpy:Array;
      
      public var m_iGetId:int;
      
      public function SportGamePassTittleConfigData()
      {
         var _loc2_:SportGamePassTittleConfigDataItem = null;
         var _loc4_:Object = null;
         var _loc3_:int = 0;
         super();
         m_dicTittle = new Dictionary();
         m_dicTop = new Dictionary();
         m_dicNation = new Dictionary();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propPassTitle");
         for each(_loc4_ in _loc1_)
         {
            if(!(_loc4_ && !(_loc4_ is String)))
            {
               continue;
            }
            _loc2_ = new SportGamePassTittleConfigDataItem(_loc4_);
            switch(_loc2_.TittleType - 2)
            {
               case 0:
                  m_dicTittle[_loc2_.TittleID] = _loc2_;
                  break;
               case 1:
                  m_dicTop[_loc2_.SportsNation] = _loc2_;
                  m_dicTittle[_loc2_.TittleID] = _loc2_;
            }
         }
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            m_dicNation[_loc3_] = new Dictionary();
            _loc3_++;
         }
      }
      
      public static function getInstance() : SportGamePassTittleConfigData
      {
         if(!m_iInstance)
         {
            m_iInstance = new SportGamePassTittleConfigData();
         }
         return m_iInstance;
      }
      
      public function GetPassTittle(param1:int) : SportGamePassTittleConfigDataItem
      {
         var _loc2_:int = 0;
         if(param1 == -1)
         {
            _loc2_ = int(GameData.me.country);
            if(_loc2_ == 0)
            {
               _loc2_ = 1;
            }
            return m_dicTop[_loc2_];
         }
         return m_dicTittle[param1];
      }
      
      public function GetTopTitle(param1:int) : SportGamePassTittleConfigDataItem
      {
         return m_dicTop[param1];
      }
      
      public function setPlayerData(param1:int, param2:int, param3:PlayerData) : void
      {
         m_dicNation[param1][param2] = param3;
      }
      
      public function getNationScore(param1:int) : int
      {
         var _loc2_:int = (m_dicTop[param1] as SportGamePassTittleConfigDataItem).SportsNaxtionMaxCnt;
         if(!m_dicNation[param1][_loc2_])
         {
            return (m_dicTop[param1] as SportGamePassTittleConfigDataItem).SportsScore;
         }
         return (m_dicNation[param1][_loc2_] as PlayerData).sportTotalScore;
      }
      
      public function getTopPlayerByRank(param1:int, param2:int) : PlayerData
      {
         return m_dicNation[param1][param2];
      }
      
      public function clearOtherPlayer() : void
      {
         m_arrOthers = [];
      }
      
      public function pushOtherPlayer(param1:PlayerData) : void
      {
         m_arrOthers.push(param1);
      }
      
      public function getOtherPlayer() : Array
      {
         return m_arrOthers;
      }
      
      public function clearSpyPlayer() : void
      {
         m_arrSpy = [];
      }
      
      public function pushSpyPlayer(param1:PlayerData) : void
      {
         m_arrSpy.push(param1);
      }
      
      public function getSpyPlayer() : Array
      {
         return m_arrSpy;
      }
   }
}

