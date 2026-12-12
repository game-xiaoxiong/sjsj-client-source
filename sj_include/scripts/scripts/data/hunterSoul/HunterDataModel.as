package data.hunterSoul
{
   import cfg.Global;
   import cfg.constCFG;
   import control.data.DataSoulAvatarControl;
   import flash.utils.Dictionary;
   import utils.HashMap;
   import utils.StringUtil;
   
   public class HunterDataModel
   {
      
      private static var m_instance:HunterDataModel;
      
      public static const HUNTER_SOUL_NORMAL:int = 0;
      
      public static const HUNTER_SOUL_FORBIDDEN:int = 1;
      
      public static const HUNTER_SOUL_SPEED:int = 2;
      
      private var m_palaceID:int;
      
      private var m_lockCallback:Function;
      
      private var m_lockSoulArr:HashMap;
      
      private var m_soulList:Array;
      
      private var m_sceneList:Array;
      
      private var m_soulDic:Array;
      
      private var m_soulPass:Array;
      
      private var m_selectedSoulId:int;
      
      private var m_from:int = 0;
      
      public function HunterDataModel()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : HunterDataModel
      {
         if(!m_instance)
         {
            m_instance = new HunterDataModel();
         }
         return m_instance;
      }
      
      public function get from() : int
      {
         return this.m_from;
      }
      
      public function set from(param1:int) : void
      {
         this.m_from = param1;
      }
      
      public function set lockCallback(param1:Function) : void
      {
         this.m_lockCallback = param1;
      }
      
      public function lockMudHorse(param1:Boolean = true) : void
      {
         this.lockSomeBody(10027,true);
      }
      
      public function lockSomeBody(param1:int, param2:Boolean) : void
      {
         this.m_lockSoulArr.put(param1,param2);
         if(this.m_lockCallback != null)
         {
            this.m_lockCallback();
         }
      }
      
      public function get lockSoulArr() : HashMap
      {
         return this.m_lockSoulArr;
      }
      
      public function set lockSoulArr(param1:HashMap) : void
      {
         this.m_lockSoulArr = param1;
      }
      
      public function get selectedPalaceID() : int
      {
         return this.m_palaceID;
      }
      
      public function set selectedPalaceID(param1:int) : void
      {
         this.m_palaceID = param1;
      }
      
      public function get selectedSoulId() : int
      {
         return this.m_selectedSoulId;
      }
      
      public function set selectedSoulId(param1:int) : void
      {
         this.m_selectedSoulId = param1;
      }
      
      public function setPalaceAndType(param1:int, param2:int = 0, param3:int = 0) : void
      {
         this.m_palaceID = param1;
         this.m_selectedSoulId = param2;
         this.m_from = param3;
      }
      
      public function checkSoulIsLock(param1:int) : Boolean
      {
         var _loc2_:HashMap = this.m_lockSoulArr;
         if(Boolean(_loc2_.getValue(param1)) && _loc2_.getValue(param1) == true)
         {
            return true;
         }
         return false;
      }
      
      public function getDic(param1:int) : Dictionary
      {
         return this.m_soulDic[param1];
      }
      
      public function getList(param1:int) : Vector.<HunterData>
      {
         return this.m_soulList[param1];
      }
      
      public function getHunterDataBySceneId(param1:int) : HunterData
      {
         return this.m_sceneList[param1];
      }
      
      public function getHunterDataBySoulId(param1:int) : HunterData
      {
         return this.m_soulDic[HUNTER_SOUL_NORMAL][param1];
      }
      
      public function getSelectedData() : HunterData
      {
         return this.m_soulDic[this.m_palaceID][this.m_selectedSoulId];
      }
      
      public function getHunterDataByPassId(param1:int) : HunterData
      {
         return this.m_soulPass[param1];
      }
      
      public function updateHunterRes(param1:Dictionary, param2:Dictionary) : void
      {
         var _loc3_:String = null;
         var _loc4_:HunterData = null;
         for(_loc3_ in param1)
         {
            _loc4_ = this.m_sceneList[_loc3_];
            _loc4_.passRes = param1[_loc3_];
            if(param2[_loc3_] == 0)
            {
               _loc4_.enable = true;
            }
            else
            {
               _loc4_.enable = false;
            }
         }
      }
      
      private function init() : void
      {
         this.m_soulList = [];
         this.m_sceneList = [];
         this.m_soulDic = [];
         this.m_soulPass = [];
         this.m_selectedSoulId = 0;
         this.parseToHunterData();
         this.m_lockSoulArr = new HashMap();
      }
      
      private function parseToHunterData() : void
      {
         var _loc3_:XML = null;
         var _loc4_:HunterData = null;
         var _loc5_:int = 0;
         var _loc1_:XML = Global.g_ResourcesManager.getResXML("propHunterSoul");
         var _loc2_:XMLList = _loc1_..item;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new HunterData();
            _loc4_.palaceID = _loc3_.@HunterType;
            _loc4_.sceneID = _loc3_.@SenceID;
            _loc5_ = int(_loc3_.@SN);
            _loc4_.slotID = _loc5_ % 100;
            _loc4_.pageID = int(_loc5_ / 100) + 1;
            _loc4_.itemId = _loc3_.@SouID;
            _loc4_.level = _loc3_.@Level;
            _loc4_.degree = _loc3_.@Degree;
            _loc4_.state = _loc3_.@State;
            _loc4_.degree = _loc3_.@Degree;
            _loc4_.passID = _loc3_.@PassID;
            _loc4_.avatar = DataSoulAvatarControl.getInstance().getSoulAvata(_loc4_.itemId);
            _loc4_.openCondition = StringUtil.extractStringToArray(_loc3_.@preCon,";");
            _loc4_.canChangeSoul = int(_loc3_.@canChangeSoul) == 1;
            _loc4_.rewardRule = _loc3_.@RewardRule;
            _loc4_.soulTalk = _loc3_.@ShowTimeTalk;
            if(!this.m_soulList[_loc4_.palaceID])
            {
               this.m_soulList[_loc4_.palaceID] = new Vector.<HunterData>();
            }
            this.m_soulList[_loc4_.palaceID].push(_loc4_);
            if(!this.m_soulDic[_loc4_.palaceID])
            {
               this.m_soulDic[_loc4_.palaceID] = new Dictionary();
            }
            this.m_soulDic[_loc4_.palaceID][_loc4_.itemId] = _loc4_;
            this.m_sceneList[_loc4_.sceneID] = _loc4_;
            if(_loc4_.passID != 800000)
            {
               this.m_soulPass[_loc4_.passID] = _loc4_;
            }
            if(_loc4_.palaceID == 2)
            {
               constCFG.SPEED_COMPETE_ROOM_TYPE.push(_loc4_.passID);
            }
         }
      }
      
      public function getSpeedDataBySoulId(param1:int) : HunterData
      {
         return this.m_soulDic[HUNTER_SOUL_SPEED][param1];
      }
      
      public function getSpeedDataByPassId(param1:int) : HunterData
      {
         var _loc3_:HunterData = null;
         var _loc2_:Dictionary = this.m_soulDic[HUNTER_SOUL_SPEED];
         for each(_loc3_ in _loc2_)
         {
            if(param1 == _loc3_.passID)
            {
               return _loc3_;
            }
         }
         return null;
      }
   }
}

