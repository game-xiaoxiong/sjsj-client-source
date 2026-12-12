package data
{
   import cfg.Global;
   import ui.newGuide.panel.GuideFlyItem;
   import ui.newGuide.panel.GuideSkillItem;
   import ui.prompt.PromptControl;
   
   public class DataStorySkillAnimationControl
   {
      
      private static var g_instance:DataStorySkillAnimationControl;
      
      private var m_skillArr:Array;
      
      private var m_flyItemArr:Array;
      
      public function DataStorySkillAnimationControl()
      {
         super();
         if(g_instance)
         {
            throw Error("DataStorySkillAnimationControl是单例");
         }
         this.initSkillFlyItem();
         this.initStorySkillAnimation();
      }
      
      public static function getInstance() : DataStorySkillAnimationControl
      {
         if(!g_instance)
         {
            g_instance = new DataStorySkillAnimationControl();
         }
         return g_instance;
      }
      
      private function initStorySkillAnimation() : void
      {
         var _loc2_:Object = null;
         var _loc1_:Object = null;
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("StorySoulSkill");
         m_skillArr = [];
         for each(_loc2_ in _loc1_)
         {
            if(!(_loc2_ is String))
            {
               m_skillArr[int(_loc2_.id)] = this.readSkill(_loc2_);
            }
         }
      }
      
      private function readSkill(param1:Object) : GuideSkillItem
      {
         var _loc12_:Array = null;
         var _loc4_:String = null;
         var _loc14_:Vector.<GuideFlyItem> = undefined;
         var _loc9_:int = 0;
         var _loc6_:GuideFlyItem = null;
         var _loc15_:int = int(param1.id);
         var _loc7_:int = int(param1.type);
         var _loc2_:int = int(param1.skillId);
         var _loc8_:int = int(param1.lastTime);
         var _loc3_:int = int(param1.dir);
         var _loc10_:int = int(param1.desX);
         var _loc11_:int = int(param1.desY);
         var _loc5_:String = param1.flyItem;
         var _loc13_:GuideSkillItem = new GuideSkillItem(_loc7_,_loc2_,_loc8_,_loc3_,_loc10_,_loc11_);
         if(_loc5_ != "")
         {
            _loc12_ = _loc5_.split(",");
            _loc14_ = new Vector.<GuideFlyItem>();
            for each(_loc4_ in _loc12_)
            {
               _loc9_ = int(_loc4_);
               _loc6_ = this.getFlyItem(_loc9_);
               if(_loc6_)
               {
                  _loc14_.push(_loc6_);
               }
               else
               {
                  PromptControl.getInstance().debugText("出现BulletId不存在:" + _loc9_);
               }
            }
            _loc13_.setFlyItemVec(_loc14_);
         }
         return _loc13_;
      }
      
      public function getSkillItem(param1:int, param2:int) : Vector.<GuideSkillItem>
      {
         var _loc4_:int = 0;
         var _loc3_:Vector.<GuideSkillItem> = new Vector.<GuideSkillItem>();
         _loc4_ = param1;
         while(_loc4_ <= param2)
         {
            if(this.m_skillArr[_loc4_])
            {
               _loc3_.push(this.m_skillArr[_loc4_]);
            }
            else
            {
               PromptControl.getInstance().debugText("出现SkillId不存在:" + _loc4_);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function initSkillFlyItem() : void
      {
         var _loc2_:Object = null;
         var _loc1_:Object = null;
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("StorySkillFlyItem");
         this.m_flyItemArr = [];
         for each(_loc2_ in _loc1_)
         {
            if(!(_loc2_ is String))
            {
               m_flyItemArr[_loc2_.id] = this.readFlyItem(_loc2_);
            }
         }
      }
      
      private function readFlyItem(param1:Object) : GuideFlyItem
      {
         var _loc4_:int = int(param1.flyItemId);
         var _loc2_:int = int(param1.dir);
         var _loc5_:int = int(param1.desX);
         var _loc7_:int = int(param1.desY);
         var _loc6_:int = int(param1.desH);
         return new GuideFlyItem(_loc4_,_loc2_,true,0,_loc6_,_loc5_,_loc7_);
      }
      
      private function getFlyItem(param1:int) : GuideFlyItem
      {
         return this.m_flyItemArr[param1];
      }
   }
}

