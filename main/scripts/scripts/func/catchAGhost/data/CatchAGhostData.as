package func.catchAGhost.data
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import utils.HashMap;
   
   public class CatchAGhostData
   {
      
      public static const STATUS_GOT:int = 1;
      
      public static const STATUS_NOTGET:int = 0;
      
      private var m_leftStep:int;
      
      private var m_numSymbol:int;
      
      private var m_gridFlagArr:Array;
      
      private var m_curArea:int;
      
      private var m_curMapId:int;
      
      private var m_exchangeStatusDic:Dictionary;
      
      private var m_indexToAvatarIdDic:Dictionary;
      
      private var m_curGhostNumMap:HashMap = new HashMap();
      
      private var m_totalGhostNumMap:HashMap = new HashMap();
      
      private var m_curMapArr:Array;
      
      private var m_curExistAvatarArr:Array = [];
      
      private var m_isInMap:Boolean;
      
      private var m_ghostNumHashMap:HashMap;
      
      private var m_goldConsumeNum:int;
      
      private var m_exchangeHashMap:HashMap;
      
      private var m_clientStep:int;
      
      private var m_exchangePoint:Point;
      
      private var m_isProtocalReady:Boolean = false;
      
      public var m_exchangeNum:int;
      
      public function CatchAGhostData()
      {
         super();
         m_indexToAvatarIdDic = new Dictionary();
         m_indexToAvatarIdDic[1] = 30209;
         m_indexToAvatarIdDic[2] = 30210;
         m_indexToAvatarIdDic[3] = 30211;
         m_indexToAvatarIdDic[4] = 30212;
         m_indexToAvatarIdDic[5] = 12177;
         m_indexToAvatarIdDic[6] = 12178;
         m_indexToAvatarIdDic[7] = 12179;
         m_indexToAvatarIdDic[8] = 12180;
      }
      
      public function get isProtocalReady() : Boolean
      {
         return m_isProtocalReady;
      }
      
      public function set isProtocalReady(param1:Boolean) : void
      {
         m_isProtocalReady = param1;
      }
      
      public function get exchangePoint() : Point
      {
         return m_exchangePoint;
      }
      
      public function set exchangePoint(param1:Point) : void
      {
         m_exchangePoint = param1;
      }
      
      public function get clientStep() : int
      {
         return m_clientStep;
      }
      
      public function set clientStep(param1:int) : void
      {
         m_clientStep = param1;
      }
      
      public function get exchangeHashMap() : HashMap
      {
         return m_exchangeHashMap;
      }
      
      public function set exchangeHashMap(param1:HashMap) : void
      {
         m_exchangeHashMap = param1;
      }
      
      public function get goldConsumeNum() : int
      {
         return m_goldConsumeNum;
      }
      
      public function set goldConsumeNum(param1:int) : void
      {
         m_goldConsumeNum = param1;
      }
      
      public function getAvatarNum(param1:int) : int
      {
         if(m_ghostNumHashMap && m_ghostNumHashMap.getValue(param1))
         {
            return m_ghostNumHashMap.getValue(param1);
         }
         return 0;
      }
      
      public function set ghostNumHashMap(param1:HashMap) : void
      {
         m_ghostNumHashMap = param1;
      }
      
      public function get isInMap() : Boolean
      {
         return m_isInMap;
      }
      
      public function set isInMap(param1:Boolean) : void
      {
         m_isInMap = param1;
      }
      
      public function get curExistAvatarArr() : Array
      {
         return m_curExistAvatarArr;
      }
      
      public function get curMapArr() : Array
      {
         return m_curMapArr;
      }
      
      public function set curMapArr(param1:Array) : void
      {
         var _loc2_:int = 0;
         m_curMapArr = param1;
         m_totalGhostNumMap.clear();
         m_curExistAvatarArr = [];
         _loc2_ = 0;
         while(_loc2_ < m_curMapArr.length)
         {
            if(m_curMapArr[_loc2_] != 0)
            {
               if(m_totalGhostNumMap.getValue(m_curMapArr[_loc2_]) == null)
               {
                  m_totalGhostNumMap.put(m_curMapArr[_loc2_],1);
                  m_curExistAvatarArr.push(m_curMapArr[_loc2_]);
               }
               else
               {
                  m_totalGhostNumMap.put(m_curMapArr[_loc2_],m_totalGhostNumMap.getValue(m_curMapArr[_loc2_]) + 1);
               }
            }
            _loc2_++;
         }
      }
      
      public function set curGhostNumMap(param1:HashMap) : void
      {
         m_curGhostNumMap = param1;
      }
      
      public function get indexToAvatarIdDic() : Dictionary
      {
         return m_indexToAvatarIdDic;
      }
      
      public function get curArea() : int
      {
         return m_curArea;
      }
      
      public function set curArea(param1:int) : void
      {
         if(m_curArea != param1)
         {
            m_curArea = param1;
         }
      }
      
      public function get curMapId() : int
      {
         return m_curMapId;
      }
      
      public function set curMapId(param1:int) : void
      {
         m_curMapId = param1;
      }
      
      public function get gridFlagArr() : Array
      {
         return m_gridFlagArr;
      }
      
      public function set gridFlagArr(param1:Array) : void
      {
         m_gridFlagArr = param1;
         resetGhostNumMap();
      }
      
      public function get numSymbol() : int
      {
         return m_numSymbol;
      }
      
      public function set numSymbol(param1:int) : void
      {
         m_numSymbol = param1;
      }
      
      public function get leftStep() : int
      {
         return m_leftStep;
      }
      
      public function set leftStep(param1:int) : void
      {
         m_leftStep = param1;
      }
      
      public function getAvatarId(param1:int) : int
      {
         var _loc2_:int = int(m_curMapArr[param1 - 1]);
         return m_indexToAvatarIdDic[_loc2_];
      }
      
      public function getTotalNumInMap(param1:int) : int
      {
         return m_totalGhostNumMap.getValue(param1);
      }
      
      private function resetGhostNumMap() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         m_curGhostNumMap.clear();
         _loc1_ = 0;
         while(_loc1_ < m_gridFlagArr.length)
         {
            _loc2_ = int(m_curMapArr[m_gridFlagArr[_loc1_] - 1]);
            if(_loc2_ != 0)
            {
               if(m_curGhostNumMap.getValue(_loc2_))
               {
                  m_curGhostNumMap.put(_loc2_,m_curGhostNumMap.getValue(_loc2_) + 1);
               }
               else
               {
                  m_curGhostNumMap.put(_loc2_,1);
               }
            }
            _loc1_++;
         }
      }
      
      public function getCurGhostNum(param1:int) : int
      {
         if(m_curGhostNumMap.getValue(param1) == null)
         {
            return 0;
         }
         return m_curGhostNumMap.getValue(param1);
      }
      
      public function checkExchangeTimeEnable(param1:int) : Boolean
      {
         if(m_exchangeHashMap && m_exchangeHashMap.getValue(param1) != null && m_exchangeHashMap.getValue(param1) == 1)
         {
            return false;
         }
         return true;
      }
      
      public function checkExchangeTimeEnable1(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         if(m_exchangeHashMap && m_exchangeHashMap.getValue(param1) != null)
         {
            _loc2_ = int(m_exchangeHashMap.getValue(param1));
            m_exchangeNum = _loc2_;
            return _loc2_;
         }
         m_exchangeNum = 0;
         return 0;
      }
      
      public function checkEnterEnable(param1:int) : Boolean
      {
         var _loc2_:AreaConfigDataItem = AreaConfigData.getInstance().getItem(param1);
         if(numSymbol >= _loc2_.cost)
         {
            return true;
         }
         return false;
      }
   }
}

