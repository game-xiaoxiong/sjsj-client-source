package ui.worldBoss
{
   import control.worldBoss.WorldBossControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class WorldBossTomb
   {
      
      private var m_content:MovieClip;
      
      public function WorldBossTomb(param1:MovieClip)
      {
         super();
         m_content = param1;
         (m_content["fla_txtTalk"] as TextField).mouseEnabled = false;
         (m_content["fla_mcBackGround"] as MovieClip).mouseEnabled = false;
         (m_content["fla_txtTalk"] as TextField).visible = false;
         (m_content["fla_mcBackGround"] as MovieClip).visible = false;
         (m_content["fla_btnTomb"] as SimpleButton).addEventListener("click",onClickTomb);
         (m_content["fla_btnTomb"] as SimpleButton).addEventListener("mouseOver",onShowTombDesc);
         (m_content["fla_btnTomb"] as SimpleButton).addEventListener("mouseOut",onHideTombDesc);
      }
      
      private function onClickTomb(param1:MouseEvent) : void
      {
         if(!WorldBossControl.getInstance().bossData.isFinish)
         {
            PromptControl.getInstance().autoDestroyText("战鬼王将于12:50复活，一定要再次把他击败。");
            return;
         }
         PromptControl.getInstance().autoDestroyText("战鬼王已被击败，明天12:50将卷土重来。");
      }
      
      private function onShowTombDesc(param1:MouseEvent) : void
      {
         var _loc2_:Date = DateManage.getInstance().getCheckedTime();
         if(WorldBossControl.getInstance().bossData.isFinish)
         {
            (m_content["fla_txtTalk"] as TextField).text = "战鬼王已被击败，明天12:50将卷土重来。";
         }
         else
         {
            (m_content["fla_txtTalk"] as TextField).text = "战鬼王正在积蓄力量，他将在今天12:50复活。";
         }
         (m_content["fla_txtTalk"] as TextField).visible = true;
         (m_content["fla_mcBackGround"] as MovieClip).visible = true;
      }
      
      private function onHideTombDesc(param1:MouseEvent) : void
      {
         (m_content["fla_txtTalk"] as TextField).visible = false;
         (m_content["fla_mcBackGround"] as MovieClip).visible = false;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

