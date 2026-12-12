package control.data
{
   import cfg.Global;
   import data.medal.MedalData;
   import data.medal.MedalDegreeData;
   import data.medal.MedalDegreeLevelData;
   import data.medal.MedalItemData;
   import data.medal.MedalLevelData;
   import data.medal.MedalModel;
   
   public class DataMedalControl
   {
      
      private static var g_instance:DataMedalControl;
      
      private var m_medalList:Vector.<MedalData>;
      
      private var m_medalLevelList:Vector.<MedalLevelData>;
      
      private var m_medalItemList:Vector.<MedalItemData>;
      
      private var m_medalDegreeList:Vector.<MedalDegreeData>;
      
      private var m_medalDegreeLevelList:Vector.<MedalDegreeLevelData>;
      
      private var g_passMissRewardArr:Array;
      
      public function DataMedalControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
         initConfig();
         init();
      }
      
      public static function getInstance() : DataMedalControl
      {
         if(g_instance == null)
         {
            g_instance = new DataMedalControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         initMedalCFG();
      }
      
      private function initMedalCFG() : void
      {
         m_medalList = new Vector.<MedalData>();
         m_medalLevelList = new Vector.<MedalLevelData>();
         m_medalItemList = new Vector.<MedalItemData>();
         m_medalDegreeList = new Vector.<MedalDegreeData>();
         m_medalDegreeLevelList = new Vector.<MedalDegreeLevelData>();
         parseToMedal();
         parseToMedalItem();
         parseToDegree();
         parseToDegreeLevel();
      }
      
      private function parseToMedal() : void
      {
         var _loc2_:XML = null;
         var _loc1_:MedalData = null;
         var _loc4_:* = null;
         var _loc5_:XML = Global.g_ResourcesManager.getResXML("propAchieve");
         var _loc3_:XMLList = _loc5_..item;
         for each(_loc2_ in _loc3_)
         {
            _loc1_ = new MedalData();
            _loc1_.Id = _loc2_.@SN;
            _loc1_.name = _loc2_.@Name;
            _loc1_.desc = _loc2_.@Desc;
            _loc1_.mainName = _loc2_.@MainName;
            _loc1_.point = _loc2_.@Point;
            _loc1_.award = _loc2_.@Reward;
            _loc1_.type = _loc2_.@Type;
            _loc1_.prog = _loc2_.@Progress;
            _loc1_.icon = _loc2_.@MedalRes;
            m_medalList.push(_loc1_);
         }
         MedalModel.getInstance().updateMedal(m_medalList);
      }
      
      private function parseToMedalLevel() : void
      {
         var _loc2_:XML = null;
         var _loc1_:MedalLevelData = null;
         var _loc4_:* = null;
         var _loc5_:XML = Global.g_ResourcesManager.getResXML("propAchieveLevel");
         var _loc3_:XMLList = _loc5_..item;
         for each(_loc2_ in _loc3_)
         {
            _loc1_ = new MedalLevelData();
            _loc1_.Level = _loc2_.@AchieveLevel;
            _loc1_.mainId = _loc2_.@MainID;
            _loc1_.point = _loc2_.@Point;
            _loc1_.icon = _loc2_.@MedalRes;
            _loc1_.award = _loc2_.@Reward;
            m_medalLevelList.push(_loc1_);
         }
         MedalModel.getInstance().updateMedalLevel(m_medalLevelList);
      }
      
      private function parseToMedalItem() : void
      {
         var _loc2_:XML = null;
         var _loc1_:MedalItemData = null;
         var _loc4_:* = null;
         var _loc5_:XML = Global.g_ResourcesManager.getResXML("propMedal");
         var _loc3_:XMLList = _loc5_..item;
         for each(_loc2_ in _loc3_)
         {
            _loc1_ = new MedalItemData();
            _loc1_.id = _loc2_.@MedalId;
            _loc1_.type = _loc2_.@Type;
            _loc1_.name = _loc2_.@Name;
            _loc1_.level = _loc2_.@Level;
            _loc1_.point = _loc2_.@HonorValue;
            _loc1_.icon = _loc2_.@ResId;
            _loc1_.desc = _loc2_.@Desc;
            _loc1_.award = _loc2_.@Reward;
            m_medalItemList.push(_loc1_);
         }
         MedalModel.getInstance().updateMedalItem(m_medalItemList);
      }
      
      private function parseToDegree() : void
      {
         var _loc2_:XML = null;
         var _loc1_:MedalDegreeData = null;
         var _loc4_:* = null;
         var _loc5_:XML = Global.g_ResourcesManager.getResXML("propAchieveDegree");
         var _loc3_:XMLList = _loc5_..item;
         for each(_loc2_ in _loc3_)
         {
            _loc1_ = new MedalDegreeData();
            _loc1_.Id = _loc2_.@SN;
            _loc1_.name = _loc2_.@Name;
            _loc1_.point = _loc2_.@Point;
            _loc1_.prog = _loc2_.@Progress;
            _loc1_.desc = _loc2_.@Desc;
            _loc1_.goType = _loc2_.@goType;
            _loc1_.goParam = _loc2_.@GoParam;
            _loc1_.sort = _loc2_.@Sort;
            m_medalDegreeList.push(_loc1_);
         }
         MedalModel.getInstance().updateMedalDegree(m_medalDegreeList);
      }
      
      private function parseToDegreeLevel() : void
      {
         var _loc2_:XML = null;
         var _loc1_:MedalDegreeLevelData = null;
         var _loc4_:* = null;
         var _loc5_:XML = Global.g_ResourcesManager.getResXML("propAchieveDegreeLevel");
         var _loc3_:XMLList = _loc5_..item;
         for each(_loc2_ in _loc3_)
         {
            _loc1_ = new MedalDegreeLevelData();
            _loc1_.Id = _loc2_.@SN;
            _loc1_.type = _loc2_.@RewardType;
            _loc1_.name = _loc2_.@MainID;
            _loc1_.level = _loc2_.@AchieveDegreeLevel;
            _loc1_.point = _loc2_.@Point;
            _loc1_.period = _loc2_.@Period;
            _loc1_.award = _loc2_.@Reward;
            _loc1_.res = _loc2_.@Res;
            m_medalDegreeLevelList.push(_loc1_);
         }
         MedalModel.getInstance().updateMedalDegreeLevel(m_medalDegreeLevelList);
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propPassMissReward");
         g_passMissRewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_passMissRewardArr.push(_loc2_);
            }
         }
      }
      
      public function getRewardDataByPassId(param1:int, param2:int) : Object
      {
         if(!g_passMissRewardArr)
         {
            initConfig();
         }
         for each(var _loc3_:Object in g_passMissRewardArr)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               if(param1 == int(_loc3_["PassId"]) && param2 == int(_loc3_["Type"]))
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
   }
}

