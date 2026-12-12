package control.data
{
   import cfg.Global;
   import data.map.MonsterAI;
   import data.map.MonsterInfo;
   import flash.external.ExternalInterface;
   import flash.utils.Dictionary;
   import utils.StringUtil;
   
   public class DataMonsterControl
   {
      
      private static var g_instance:DataMonsterControl;
      
      private var m_map:Dictionary;
      
      private var m_monAIMap:Dictionary;
      
      public function DataMonsterControl()
      {
         super();
         if(Boolean(g_instance))
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : DataMonsterControl
      {
         if(g_instance == null)
         {
            g_instance = new DataMonsterControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         this.m_map = new Dictionary();
         this.m_monAIMap = new Dictionary();
      }
      
      public function getMonAI(param1:int) : MonsterAI
      {
         if(this.m_monAIMap[param1] != undefined)
         {
            return this.m_monAIMap[param1] as MonsterAI;
         }
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:MonsterAI = null;
         _loc2_ = Global.g_ResourcesManager.getResXMLObject("propMonAI");
         _loc3_ = _loc2_["MI_" + param1];
         if(_loc3_ == null)
         {
            return null;
         }
         _loc4_ = new MonsterAI();
         _loc4_.monId = param1;
         _loc4_.name = String(_loc3_.MonName);
         _loc4_.traceTime = int(_loc3_.TrackTime);
         _loc4_.avoidTime = int(_loc3_.AvoidTime);
         _loc4_.attackTime = int(_loc3_.AttackTime);
         _loc4_.escapeTime = int(_loc3_.EscapeTime);
         _loc4_.priorSkillList = StringUtil.extractStringToNumberArray(_loc3_.priorSkillID);
         _loc4_.comboSkillList = StringUtil.extractStringToArrayArr(_loc3_.comboSkillList);
         this.m_monAIMap[param1] = _loc4_;
         return _loc4_;
      }
      
      public function getMonInfo(param1:int) : MonsterInfo
      {
         if(this.m_map[param1] != undefined)
         {
            return this.m_map[param1] as MonsterInfo;
         }
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:MonsterInfo = null;
         _loc2_ = Global.g_ResourcesManager.getResXMLObject("propMon");
         _loc3_ = _loc2_[param1];
         if(_loc3_ == null)
         {
            return null;
         }
         _loc4_ = new MonsterInfo();
         _loc4_.id = param1;
         _loc4_.classId = int(_loc3_.MonRes);
         _loc4_.name = String(_loc3_.MonName);
         _loc4_.title = String(_loc3_.MonTitle);
         _loc4_.filterType = int(_loc3_.FilterType);
         _loc4_.hasAppearAct = int(_loc3_.hasAppearAct);
         _loc4_.appearEffect = _loc3_.appearEffect;
         _loc4_.appearTalk = String(_loc3_.AppearTalk);
         _loc4_.atkTalk = String(_loc3_.AtkTalk);
         _loc4_.idleTalk = String(_loc3_.IdleTalk);
         _loc4_.dieTalk = String(_loc3_.DieTalk);
         _loc4_.bossType = int(_loc3_.MonBossType);
         _loc4_.hitHeight = int(_loc3_.hitHeight);
         _loc4_.avatarResource = int(_loc3_.AvatarResource);
         _loc4_.staticDir = int(_loc3_.StaticDir);
         _loc4_.monType = int(_loc3_.BBID);
         _loc4_.lastTime = Number(_loc3_.lastTime);
         _loc4_.isEscape = int(_loc3_.Survial);
         _loc4_.xRange = int(_loc3_.xRange);
         _loc4_.yRange = int(_loc3_.yRange);
         _loc4_.maxHpBar = int(_loc3_.maxHpBar);
         _loc4_.openPage = int(_loc3_.openPage);
         _loc4_.clientAI = int(_loc3_.ClientAI) == 1;
         if(ExternalInterface.available && Boolean(String(_loc3_.BeName)))
         {
            _loc4_.beClientAI = true;
            _loc4_.bahaviacTreeName = String(_loc3_.BeName);
         }
         if(_loc4_.clientAI || _loc4_.beClientAI)
         {
            _loc4_.skillList = StringUtil.extractStringToNumberArray(_loc3_.SkillList);
         }
         this.m_map[param1] = _loc4_;
         return _loc4_;
      }
   }
}

