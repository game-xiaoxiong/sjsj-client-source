package newFunc.starNightDance
{
   import cfg.Global;
   import flash.display.MovieClip;
   import ui.newGuide.panel.Monster4StoryAnimation;
   
   public class StarNightDanceItem
   {
      
      private var m_index:int;
      
      private var m_content:MovieClip;
      
      private var m_monsterAnimation:Monster4StoryAnimation;
      
      public function StarNightDanceItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_monsterAnimation = new Monster4StoryAnimation();
         m_content.addChild(m_monsterAnimation);
      }
      
      public function updateAnimation(param1:*, param2:*) : void
      {
         var _loc5_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:Object = Global.g_ResourcesManager.getResXMLObject("propStarNightDance");
         if(param2 == m_index)
         {
            for each(_loc5_ in _loc4_)
            {
               if(_loc5_ && !(_loc5_ is String))
               {
                  if(param1 == int(_loc5_["SoulId"]))
                  {
                     _loc3_ = int(_loc5_["CName"]);
                     break;
                  }
               }
            }
         }
         if(_loc3_ > 0)
         {
            this.m_monsterAnimation.resetMonster(_loc3_,1,10000);
            this.m_monsterAnimation.visible = true;
         }
         else
         {
            this.m_monsterAnimation.visible = false;
         }
      }
   }
}

