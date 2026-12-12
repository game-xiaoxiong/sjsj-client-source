package data.boss
{
   import boss.SpriterSet;
   import cfg.Global;
   import data.boss.config.BigBossAction;
   import data.boss.config.BigBossPartInfo;
   import data.boss.config.BigBossSkill;
   import utils.StringUtil;
   
   public class BossConfig
   {
      
      private static var g_instance:BossConfig;
      
      private var m_actionList:Array;
      
      private var m_skillList:Array;
      
      private var m_monInfo:Array;
      
      private var m_spriterSetList:Array;
      
      public function BossConfig()
      {
         super();
         initData();
      }
      
      public static function getInstance() : BossConfig
      {
         if(!g_instance)
         {
            g_instance = new BossConfig();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         m_actionList = [];
         m_skillList = [];
         m_monInfo = [];
         m_spriterSetList = [];
      }
      
      public function getAction(param1:int) : BigBossAction
      {
         var _loc5_:Array = null;
         if(m_actionList[param1])
         {
            return m_actionList[param1];
         }
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propBossAction");
         var _loc3_:Object = _loc2_[param1];
         if(!_loc3_)
         {
            return null;
         }
         var _loc4_:BigBossAction = new BigBossAction();
         _loc4_.id = param1;
         _loc4_.monId = _loc3_["monId"];
         _loc4_.animationId = _loc3_["animationId"];
         _loc4_.positionX = _loc3_["positionX"];
         _loc4_.positionY = _loc3_["positionY"];
         _loc4_.offsetX = _loc3_["offsetX"];
         _loc4_.offsetY = _loc3_["offsetY"];
         _loc4_.scaleX = _loc3_["scaleX"];
         _loc4_.scaleY = _loc3_["scaleY"];
         _loc4_.beginTime = _loc3_["beginTime"];
         _loc4_.endTime = _loc3_["endTime"];
         _loc4_.defaultPlaySpeed = _loc3_["playSpeed"];
         if(_loc3_["hurtCube"] == "")
         {
            _loc4_.rangX = -1;
            _loc4_.rangY = -1;
            _loc4_.rangZ = -1;
         }
         else
         {
            _loc5_ = StringUtil.extractStringToIntArray(_loc3_["hurtCube"]);
            _loc4_.rangX = _loc5_[0];
            _loc4_.rangY = _loc5_[1];
            _loc4_.rangZ = _loc5_[2];
         }
         m_actionList[param1] = _loc4_;
         return _loc4_;
      }
      
      public function getSkillInfo(param1:int) : BigBossSkill
      {
         if(m_skillList[param1])
         {
            return m_skillList[param1];
         }
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propBossSkill");
         var _loc3_:Object = _loc2_[param1];
         if(!_loc3_)
         {
            return null;
         }
         var _loc4_:BigBossSkill = new BigBossSkill();
         _loc4_.skillId = _loc3_["skillId"];
         _loc4_.monId = _loc3_["monId"];
         _loc4_.prepareList = StringUtil.extractStringToArrayInArray(_loc3_["prepareList"]);
         _loc4_.releaseList = StringUtil.extractStringToArrayInArray(_loc3_["releaseList"]);
         m_skillList[param1] = _loc4_;
         return _loc4_;
      }
      
      public function getMonInfo(param1:int) : BigBossPartInfo
      {
         if(m_monInfo[param1])
         {
            return m_monInfo[param1];
         }
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propBossPartInfo");
         var _loc3_:Object = _loc2_[param1];
         if(!_loc3_)
         {
            return null;
         }
         var _loc4_:BigBossPartInfo = new BigBossPartInfo();
         _loc4_.monId = param1;
         _loc4_.commandMon = _loc3_["commandMon"];
         _loc4_.defaultAction = _loc3_["defaultAction"];
         _loc4_.deadAction = _loc3_["deadAction"];
         _loc4_.flaName = _loc3_["flaName"];
         _loc4_.xmlName = _loc3_["xmlName"];
         _loc4_.entityId = _loc3_["entityId"];
         _loc4_.filterPart = StringUtil.extractStringToArrayWithoutEmpty(_loc3_["filterPart"]);
         m_monInfo[param1] = _loc4_;
         return _loc4_;
      }
      
      public function getSpriterSet(param1:String) : SpriterSet
      {
         if(m_spriterSetList[param1])
         {
            return m_spriterSetList[param1];
         }
         var _loc2_:SpriterSet = new SpriterSet(Global.g_ResourcesManager.getResXML(param1));
         m_spriterSetList[param1] = _loc2_;
         return _loc2_;
      }
   }
}

