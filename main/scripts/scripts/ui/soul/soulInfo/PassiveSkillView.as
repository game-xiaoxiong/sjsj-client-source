package ui.soul.soulInfo
{
   import data.GameData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_absGrid;
   
   public class PassiveSkillView extends F_displayPlugin
   {
      
      private var m_mainView:MovieClip;
      
      private var m_passiveVect:Vector.<F_absGrid>;
      
      public function PassiveSkillView(param1:MovieClip)
      {
         super(param1);
         m_mainView = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         var _loc3_:F_absGrid = null;
         var _loc2_:String = null;
         m_passiveVect = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            _loc2_ = "fla_mcSkillSlot" + _loc1_.toString();
            _loc3_ = new F_absGrid(_loc1_,m_mainView[_loc2_]);
            m_passiveVect.push(_loc3_);
            _loc1_++;
         }
      }
      
      public function openInit() : void
      {
         var _loc2_:int = 0;
         var _loc3_:SkillData = null;
         var _loc1_:int = 0;
         var _loc4_:Array = SoulModel.getInstance().curShowSoul.ball.soulBallPassiveSkill;
         _loc2_ = 0;
         while(_loc2_ < _loc4_.length)
         {
            _loc1_ = int(_loc4_[_loc2_]);
            _loc3_ = GameData.g_skillAll.getSkill(_loc1_);
            if(_loc3_)
            {
               _loc3_.father = 0;
               if(_loc3_.level > 0)
               {
                  _loc3_.move = true;
               }
               else
               {
                  _loc3_.move = false;
               }
               m_passiveVect[_loc2_].addOrUpdateIcon(_loc3_,6);
            }
            _loc2_++;
         }
      }
   }
}

