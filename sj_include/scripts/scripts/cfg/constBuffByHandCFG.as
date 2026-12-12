package cfg
{
   public class constBuffByHandCFG
   {
      
      public static const BUFF_LIMETE_MOVE_JUMP:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMETE_MOVE_JUMP");
      
      public static const BUFF_LIMETE_MJ_WHEN_SKILL:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMETE_MJ_WHEN_SKILL");
      
      public static const BUFF_LIMIT_SWITCH_MAP:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_SWITCH_MAP");
      
      public static const BUFF_LIMIT_GUIDE_EXCEPT:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_GUIDE_EXCEPT");
      
      public static const BUFF_LIMIT_GUIDE:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_GUIDE");
      
      public static const BUFF_LIMIT_GUIDE_INSTANCE:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_GUIDE_INSTANCE");
      
      public static const BUFF_LIMIT_WHEN_START_RIDE:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_WHEN_START_RIDE");
      
      public static const BUFF_LIMIT_ON_HOOK:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_ON_HOOK");
      
      public static const BUFF_LIMIT_CHOOSE_MAP_DIFFICULT:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_CHOOSE_MAP_DIFFICULT");
      
      public static const BUFF_LIMIT_INSTANCE_DAILOG:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_INSTANCE_DAILOG");
      
      public static const BUFF_GUIDE_ENTER_SPACE:constBuffByHandCFG = new constBuffByHandCFG("BUFF_GUIDE_ENTER_SPACE");
      
      public static const BUFF_NPC_DIALOGURE:constBuffByHandCFG = new constBuffByHandCFG("BUFF_NPC_DIALOGURE");
      
      public static const BUFF_CLICK_MONSTER:constBuffByHandCFG = new constBuffByHandCFG("BUFF_CLICK_MONSTER");
      
      public static const BUFF_MOUSE_IS_DRAGGING:constBuffByHandCFG = new constBuffByHandCFG("BUFF_MOUSE_IS_DRAGGING");
      
      public static const BUFF_LIMIT_SKILL_WHEN_PK:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_SKILL_WHEN_PK");
      
      public static const BUFF_LIMIT_ACTION_WHEN_PK:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_ACTION_WHEN_PK");
      
      public static const BUFF_LIMIT_ACTION_WHEN_AUDIENCE:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_ACTION_WHEN_AUDIENCE");
      
      public static const BUFF_REFRESH_XY_WHEN_PK:constBuffByHandCFG = new constBuffByHandCFG("BUFF_REFRESH_XY_WHEN_PK");
      
      public static const BUFF_LIMIT_SWITCH_ALL_MAP:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_SWITCH_ALL_MAP");
      
      public static const BUFF_LIMIT_NEW_GUIDE_AUTO_WALK:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_NEW_GUIDE_AUTO_WALK");
      
      public static const BUFF_LIMIT_NEW_GUIDE_KEY_MOVE:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_NEW_GUIDE_KEY_MOVE");
      
      public static const BUFF_LIMIT_NEW_GUIDE_ALL:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_NEW_GUIDE_ALL");
      
      public static const BUFF_LIMIT_MOVE_WHENOPENCHEST:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_MOVE_WHENOPENCHEST");
      
      public static const BUFF_LIMIT_MOVE_ON_MAP_OPEN:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_MOVE_ON_MAP_OPEN");
      
      public static const BUFF_LIMIT_MOVE_ON_SOUL_CHANGE_ANIMATION:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_MOVE_ON_SOUL_CHANGE_ANIMATION");
      
      public static const BUFF_LIMIT_ACTION_WHEN_MOVETOSTOP:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_ACTION_WHEN_MOVETOSTOP");
      
      public static const BUFF_LIMIT_ALL_ACTION:constBuffByHandCFG = new constBuffByHandCFG("BUFF_LIMIT_ALL_ACTION");
      
      private var type:String;
      
      public function constBuffByHandCFG(param1:String)
      {
         super();
         this.type = param1;
      }
      
      public function toString() : String
      {
         return this.type;
      }
   }
}

