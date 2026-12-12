package ui.story
{
   import data.DataStorySkillAnimationControl;
   import ui.newGuide.panel.GuideSkillItem;
   import ui.story.animation.StorySkillAnimation;
   
   public class StoryAnimationControl
   {
      
      private static var g_instance:StoryAnimationControl;
      
      public var m_itemArray:Array;
      
      public var m_skillSoulArr:Array;
      
      public function StoryAnimationControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("StoryAnimationControl是单例");
         }
         init();
      }
      
      public static function getInstance() : StoryAnimationControl
      {
         if(!g_instance)
         {
            g_instance = new StoryAnimationControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         m_itemArray = [];
         this.m_skillSoulArr = [];
      }
      
      public function play(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:XML = null;
         trace("play：",param1);
         this.clearItemArray();
         var _loc4_:Array = param1.split(",");
         trace("得到的list:",_loc4_);
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            trace("播放动画：",int(_loc4_[_loc3_]));
            _loc2_ = StoryDataControl.getInstance().getAnimation(int(_loc4_[_loc3_]));
            m_itemArray[_loc3_] = new StoryAnimationItem(_loc2_);
            _loc3_++;
         }
      }
      
      public function playSkill(param1:String) : void
      {
         var _loc2_:Array = param1.split(";");
         this.playSkillByArray(_loc2_);
      }
      
      public function playSkillByArray(param1:Array) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc5_:Vector.<GuideSkillItem> = undefined;
         var _loc4_:StorySkillAnimation = null;
         this.clearSoulArray();
         for each(_loc2_ in param1)
         {
            if(_loc2_ != "")
            {
               _loc3_ = _loc2_.split(",");
               _loc5_ = DataStorySkillAnimationControl.getInstance().getSkillItem(int(_loc3_[1]),int(_loc3_[2]));
               _loc4_ = new StorySkillAnimation(int(_loc3_[0]),_loc5_);
               _loc4_.start();
               this.m_skillSoulArr.push(_loc4_);
            }
         }
      }
      
      private function clearItemArray() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_itemArray.length)
         {
            if(m_itemArray[_loc1_])
            {
               (m_itemArray[_loc1_] as StoryAnimationItem).destroy();
            }
            _loc1_++;
         }
         m_itemArray = [];
      }
      
      private function clearSoulArray() : void
      {
         var _loc1_:StorySkillAnimation = null;
         trace("清除武魂技能列表");
         for each(_loc1_ in this.m_skillSoulArr)
         {
            _loc1_.destroy();
         }
         this.m_skillSoulArr = [];
      }
      
      public function clear() : void
      {
         this.clearItemArray();
         this.clearSoulArray();
      }
   }
}

