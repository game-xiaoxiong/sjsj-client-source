package func.handBook.ui.soulCollect
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulSlotXmlData;
   import flash.utils.Dictionary;
   import func.handBook.ui.soulInfo.HandBookSoulRewardData;
   import utils.StringUtil;
   
   public class HandBookCollectControl
   {
      
      private static var g_instance:HandBookCollectControl;
      
      private var m_collectArr:Array;
      
      private var m_collectDic:Dictionary;
      
      private var m_ownArr:Array;
      
      public var show_soul:HandBookCollectData;
      
      private var m_soulRewardArr:Array;
      
      private var m_hallChooseArr:Array;
      
      private var m_hallChooseChange:Boolean = true;
      
      public function HandBookCollectControl()
      {
         super();
         initData();
      }
      
      public static function getInstance() : HandBookCollectControl
      {
         if(!g_instance)
         {
            g_instance = new HandBookCollectControl();
         }
         return g_instance;
      }
      
      public function chooseSoul(param1:int) : void
      {
         show_soul = m_collectDic[param1];
      }
      
      private function initData() : void
      {
         initCollectData();
         initXMLData();
      }
      
      private function initXMLData() : void
      {
         var _loc1_:HandBookSoulRewardData = null;
         var _loc3_:Array = null;
         var _loc6_:Array = null;
         var _loc5_:PropBaseData = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propHandbookSoulTask");
         m_soulRewardArr = [];
         for each(var _loc4_:Object in _loc2_)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc1_ = new HandBookSoulRewardData();
               _loc1_.TaskId = _loc4_["TaskId"];
               _loc3_ = StringUtil.extractStringToArray(_loc4_["RewardList"],";");
               _loc6_ = StringUtil.extractStringToIntArray(_loc3_[0]);
               _loc5_ = GameData.g_propList.getProp(_loc6_[0]);
               if(_loc5_)
               {
                  _loc5_.curHeapNum = _loc6_[1];
               }
               _loc1_.Reward = _loc5_;
               _loc1_.Description = _loc4_["Description"];
               m_soulRewardArr[_loc1_.TaskId] = _loc1_;
            }
         }
      }
      
      public function getSoulRewardByIndex(param1:int) : HandBookSoulRewardData
      {
         return m_soulRewardArr[param1];
      }
      
      private function initCollectData() : void
      {
         var _loc4_:int = 0;
         m_collectArr = [];
         m_ownArr = [];
         m_hallChooseArr = [];
         m_collectDic = new Dictionary();
         _loc4_ = 0;
         while(_loc4_ < 5)
         {
            m_collectArr[_loc4_] = [];
            m_hallChooseArr[_loc4_] = [];
            m_ownArr[_loc4_] = 0;
            _loc4_++;
         }
         var _loc1_:XML = Global.g_ResourcesManager.getResXML("propCatchSoul");
         var _loc3_:XMLList = _loc1_..item;
         for each(var _loc2_:XML in _loc3_)
         {
            parseOneXMLToData(_loc2_);
         }
         _loc4_ = 0;
         while(_loc4_ < 5)
         {
            (m_collectArr[_loc4_] as Array).sort(compare);
            _loc4_++;
         }
      }
      
      private function compare(param1:HandBookCollectData, param2:HandBookCollectData) : int
      {
         if(param1.soulStockOut != param2.soulStockOut)
         {
            return param2.soulStockOut - param1.soulStockOut;
         }
         if(param1.soulStage != param2.soulStage)
         {
            return param2.soulStage - param1.soulStage;
         }
         return param1.itemId - param2.itemId;
      }
      
      private function parseOneXMLToData(param1:XML) : void
      {
         var _loc4_:SoulSlotXmlData = null;
         var _loc3_:int = 0;
         var _loc2_:HandBookCollectData = new HandBookCollectData();
         _loc2_.itemId = param1.@SouID;
         _loc2_.soulStage = param1.@soulStage;
         _loc2_.soulSecret = StringUtil.extractStringToArray(param1.@soulSecret,";");
         if(int(param1.@Token) == 100)
         {
            _loc2_.soulStockOut = 0;
         }
         else
         {
            _loc2_.soulStockOut = 1;
         }
         if(_loc2_.itemId != 10010)
         {
            _loc4_ = GameData.g_soulKeyBox.getValue(_loc2_.itemId);
            _loc3_ = int(_loc4_.country);
            _loc2_.ball = GameData.g_propList.getProp(_loc2_.itemId);
            (m_hallChooseArr[0] as Array).push(_loc2_);
            (m_hallChooseArr[_loc3_] as Array).push(_loc2_);
            (m_collectArr[0] as Array).push(_loc2_);
            (m_collectArr[_loc3_] as Array).push(_loc2_);
            m_collectDic[_loc2_.itemId] = _loc2_;
         }
      }
      
      public function getDataBySoulId(param1:int) : HandBookCollectData
      {
         return m_collectDic[param1];
      }
      
      public function getHallChooseDataByNationAndIndex(param1:int, param2:int) : HandBookCollectData
      {
         if(m_hallChooseArr[param1])
         {
            if(m_hallChooseArr[param1][param2])
            {
               return m_hallChooseArr[param1][param2];
            }
         }
         return null;
      }
      
      public function getDataByNationAndIndex(param1:int, param2:int) : HandBookCollectData
      {
         if(m_collectArr[param1])
         {
            return m_collectArr[param1][param2];
         }
         return null;
      }
      
      public function getLengthByNation(param1:int) : int
      {
         if(m_collectArr[param1])
         {
            return (m_collectArr[param1] as Array).length;
         }
         return 0;
      }
      
      public function getOwnByNation(param1:int) : int
      {
         if(m_ownArr[param1])
         {
            return m_ownArr[param1];
         }
         return 0;
      }
      
      public function changeSoulTaskStatus(param1:int, param2:int, param3:int) : void
      {
         var _loc6_:SoulSlotXmlData = null;
         var _loc4_:int = 0;
         var _loc5_:Boolean = false;
         var _loc7_:HandBookCollectData = m_collectDic[param1];
         if(_loc7_)
         {
            if(!_loc7_.ownSoul && param3 > 0)
            {
               m_ownArr[0]++;
               _loc6_ = GameData.g_soulKeyBox.getValue(_loc7_.itemId);
               _loc4_ = int(_loc6_.country);
               m_ownArr[_loc4_]++;
            }
            _loc5_ = _loc7_.ownSoul;
            _loc7_.changeTask(param2,param3);
            if(_loc5_ != _loc7_.ownSoul)
            {
               m_hallChooseChange = true;
            }
         }
      }
      
      public function addOwnSoulNum(param1:int) : void
      {
         var _loc3_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(param1);
         var _loc2_:int = int(_loc3_.country);
         m_ownArr[_loc2_]++;
         m_ownArr[0]++;
      }
      
      public function sortHallChooseData() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            (m_hallChooseArr[_loc1_] as Array).sort(compareByOwn);
            _loc1_++;
         }
      }
      
      public function sortHallChooseData2() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            (m_hallChooseArr[_loc1_] as Array).sort(compareByOwn2);
            _loc1_++;
         }
      }
      
      private function compareByOwn(param1:HandBookCollectData, param2:HandBookCollectData) : int
      {
         if(param1.ownSoul && !param2.ownSoul)
         {
            return -1;
         }
         if(!param1.ownSoul && param2.ownSoul)
         {
            return 1;
         }
         return compare(param1,param2);
      }
      
      private function compareByOwn2(param1:HandBookCollectData, param2:HandBookCollectData) : int
      {
         if(param1.ownSoul && !param2.ownSoul)
         {
            return 1;
         }
         if(!param1.ownSoul && param2.ownSoul)
         {
            return -1;
         }
         return compare(param1,param2);
      }
   }
}

