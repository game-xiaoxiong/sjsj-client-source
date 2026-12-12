package ui.story
{
   import control.player.RolePlayerControl;
   import data.GameData;
   import flash.display.MovieClip;
   import render.role.Player;
   
   public class StoryAddGuideToPlayerControl
   {
      
      private static var g_instance:StoryAddGuideToPlayerControl;
      
      private var m_keyButton:StoryShowKeyButton;
      
      public function StoryAddGuideToPlayerControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("StoryAddGuideToPlayer是单例");
         }
         init();
      }
      
      public static function getInstance() : StoryAddGuideToPlayerControl
      {
         if(!g_instance)
         {
            g_instance = new StoryAddGuideToPlayerControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
      }
      
      public function showCollectProgress(param1:MovieClip) : void
      {
         var _loc2_:Player = RolePlayerControl.getInstance().getPlayer(GameData.g_id) as Player;
         if(!_loc2_)
         {
            return;
         }
         _loc2_.addProgress(param1);
      }
      
      public function removeCollectProgress() : void
      {
         var _loc1_:Player = RolePlayerControl.getInstance().getPlayer(GameData.g_id) as Player;
         if(!_loc1_)
         {
            return;
         }
         _loc1_.removeProgress();
      }
      
      public function showPlayerGuide(param1:int) : void
      {
         var _loc2_:Player = RolePlayerControl.getInstance().getPlayer(GameData.g_id) as Player;
         if(!_loc2_)
         {
            return;
         }
         _loc2_.removeGuide();
         if(!m_keyButton)
         {
            m_keyButton = new StoryShowKeyButton(param1);
         }
         else
         {
            m_keyButton.changeMode(param1);
         }
         _loc2_.addGuide(m_keyButton);
      }
      
      public function clear() : void
      {
         var _loc1_:Player = RolePlayerControl.getInstance().getPlayer(GameData.g_id) as Player;
         if(!_loc1_)
         {
            return;
         }
         _loc1_.removeGuide();
      }
   }
}

