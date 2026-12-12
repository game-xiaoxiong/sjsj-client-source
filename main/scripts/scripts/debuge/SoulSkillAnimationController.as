package debuge
{
   import cfg.Global;
   import data.GameData;
   import data.skill.SkillData;
   import data.soul.SoulSlotXmlData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import ui.newGuide.panel.GuideFlyItem;
   import ui.newGuide.panel.GuideSkillItem;
   import ui.newGuide.panel.GuideSoulSkillAnimation;
   import ui.prompt.PromptControl;
   
   public class SoulSkillAnimationController
   {
      
      private static var m_instance:SoulSkillAnimationController;
      
      private var m_skillAnimationVec:Vector.<GuideSoulSkillAnimation>;
      
      public function SoulSkillAnimationController()
      {
         super();
      }
      
      public static function get instance() : SoulSkillAnimationController
      {
         if(m_instance == null)
         {
            m_instance = new SoulSkillAnimationController();
         }
         return m_instance;
      }
      
      public function addSoulSkill() : void
      {
         var _loc3_:* = undefined;
         var _loc1_:* = null;
         var _loc2_:* = undefined;
         addSoulSkillMovie(10045,20210601,0,null,1,0);
      }
      
      public function addSoulSkillMovie(param1:int, param2:int, param3:int = 0, param4:DisplayObjectContainer = null, param5:int = 0, param6:int = 0) : void
      {
         if(param4 == null)
         {
            param4 = Global.g_SceneManager.getStoryLayer();
         }
         var _loc7_:GuideSoulSkillAnimation = getSoulSkillAnimation(param1,param2,param3,param5,param6);
         param4.addChild(_loc7_);
         _loc7_.start();
      }
      
      public function getSoulSkillAnimation(param1:int, param2:int = 0, param3:int = 0, param4:int = 0, param5:int = 0, param6:int = 0) : GuideSoulSkillAnimation
      {
         var _loc9_:int = param2 + param3;
         var _loc8_:Vector.<GuideSkillItem> = new Vector.<GuideSkillItem>();
         if(_loc9_)
         {
            getSerialGuideSkillItemVec(_loc9_,_loc8_);
         }
         return new GuideSoulSkillAnimation(param1,_loc8_,true,param4,param5,true,param6);
      }
      
      private function getRealSkillId(param1:int) : void
      {
      }
      
      public function getSerialGuideSkillItemVec(param1:int, param2:Vector.<GuideSkillItem>) : void
      {
         var _loc9_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:GuideSkillItem = null;
         var _loc4_:Vector.<GuideFlyItem> = undefined;
         var _loc5_:SkillData = null;
         var _loc7_:int = 0;
         var _loc8_:SkillData = GameData.g_skillAll.getSkill(param1);
         if(_loc8_)
         {
            _loc9_ = _loc8_.learnItem.skills;
            _loc6_ = 0;
            while(_loc6_ < _loc9_.length)
            {
               _loc3_ = new GuideSkillItem();
               _loc3_.setSkillData(_loc9_[_loc6_],1);
               _loc4_ = new Vector.<GuideFlyItem>();
               _loc5_ = GameData.g_skillAll.getSkill(_loc9_[_loc6_]);
               _loc7_ = 0;
               while(_loc7_ < _loc5_.skillItemid.length)
               {
                  if(_loc5_.skillItemid[_loc7_] != 0)
                  {
                     _loc4_.push(new GuideFlyItem(_loc5_.skillItemid[_loc7_],1,true,0,0,0,0));
                  }
                  _loc7_++;
               }
               _loc3_.setFlyItemVec(_loc4_);
               param2.push(_loc3_);
               _loc6_++;
            }
         }
      }
      
      private function checkIsReasonable(param1:int, param2:int, param3:int) : int
      {
         var _loc5_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(param1) as SoulSlotXmlData;
         var _loc6_:int = param2 + param3;
         var _loc4_:SkillData = GameData.g_skillAll.getSkill(_loc6_);
         if(_loc5_.activeSkills.indexOf(param2) == -1 && _loc5_.passiveSkills.indexOf(param2) == -1 && _loc5_.talentSkills.indexOf(param2) == -1 && _loc5_.awakeSkill != param2)
         {
            PromptControl.getInstance().debugText("技能" + param2 + "不属于武魂" + param1,1);
            return 1;
         }
         if(_loc4_ == null)
         {
            PromptControl.getInstance().debugText("技能" + param2 + "没有等级" + param3,1);
            return 2;
         }
         return 0;
      }
   }
}

