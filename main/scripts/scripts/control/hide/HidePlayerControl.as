package control.hide
{
   import cfg.*;
   import control.prompt.*;
   import control.prompt.message.*;
   import data.*;
   import flash.utils.*;
   
   public final class HidePlayerControl
   {
      
      private static var g_instance:HidePlayerControl;
      
      private var m_dic:Dictionary;
      
      public function HidePlayerControl()
      {
         super();
         if(g_instance)
         {
            throw Error("error!!");
         }
         init();
      }
      
      public static function getInstance() : HidePlayerControl
      {
         if(!g_instance)
         {
            g_instance = new HidePlayerControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         m_dic = new Dictionary();
      }
      
      public function promptHidePlayerMsg() : void
      {
         if(!staticCFG.bPlayerShow)
         {
            return;
         }
         if(m_dic[GameData.me.mapID] == 1)
         {
            return;
         }
         var _loc1_:AbsPromptMessage = new PromptMsgHidePlayers();
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      public function pushCurMapDonotHidePlayer() : void
      {
         m_dic[GameData.me.mapID] = 1;
      }
      
      public function closeHideWindowBySwitchMap() : void
      {
         PromptWindowControl.getInstance().removePromptsByPromptMessage(PromptMsgHidePlayers);
      }
   }
}

