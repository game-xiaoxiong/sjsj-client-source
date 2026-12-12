package data
{
   import cfg.Global;
   import data.soul.CatchData;
   import flash.utils.Dictionary;
   
   public class CatchSoulData
   {
      
      private static var g_instance:CatchSoulData;
      
      private var m_soulList:Vector.<CatchData>;
      
      private var m_soulArr:Dictionary;
      
      private var m_soulIdList:Array;
      
      public var m_timeDes:String = "";
      
      public var m_max_stage:int = 3;
      
      public function CatchSoulData()
      {
         super();
         if(Boolean(g_instance))
         {
            throw new Error("CatchSoulData是单例");
         }
         this.init();
      }
      
      public static function getInstance() : CatchSoulData
      {
         if(!g_instance)
         {
            g_instance = new CatchSoulData();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         this.m_soulList = new Vector.<CatchData>();
         this.m_soulArr = new Dictionary();
         this.parseToCatchData();
      }
      
      private function parseToCatchData() : void
      {
         var _loc3_:XML = null;
         var _loc4_:CatchData = null;
         var _loc5_:String = null;
         var _loc1_:XML = Global.g_ResourcesManager.getResXML("propCatchSoul");
         var _loc2_:XMLList = _loc1_..item;
         this.m_soulIdList = [];
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new CatchData();
            _loc4_.sceneID = _loc3_.@SenceID;
            _loc4_.slotID = _loc3_.@SN;
            _loc4_.itemId = _loc3_.@SouID;
            _loc4_.level = _loc3_.@Level;
            _loc4_.IdName = _loc3_.@IdName;
            _loc4_.avatar = _loc3_.@Soulmodel;
            _loc4_.Dialogue = _loc3_.@Dialogue;
            _loc5_ = _loc3_.@Probability;
            _loc4_.probability = _loc3_.@Probability;
            _loc4_.token = _loc3_.@Token;
            _loc4_.x = _loc3_.@X;
            _loc4_.y = _loc3_.@Y;
            _loc4_.evaluation = 0;
            _loc4_.soulStage = _loc3_.@soulStage;
            if(_loc4_.soulStage == 4)
            {
               this.m_max_stage = 4;
               if(this.m_timeDes == "")
               {
                  this.m_timeDes = _loc3_.@TimeDes;
               }
            }
            if(_loc4_.itemId != 10010)
            {
               this.m_soulList.push(_loc4_);
            }
            this.m_soulArr[_loc4_.itemId] = _loc4_;
            this.m_soulIdList.push(_loc4_.itemId);
         }
         this.sortList();
      }
      
      public function getSoulIdList() : Array
      {
         return this.m_soulIdList;
      }
      
      private function sortList() : void
      {
         this.m_soulList.sort(this.compareTask);
      }
      
      private function compareTask(param1:CatchData, param2:CatchData) : int
      {
         return param1.slotID - param2.slotID;
      }
      
      public function getList() : Vector.<CatchData>
      {
         return this.m_soulList;
      }
      
      public function getCatchDataBySoulId(param1:int) : CatchData
      {
         return this.m_soulArr[param1];
      }
   }
}

