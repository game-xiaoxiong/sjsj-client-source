package func.anniversary.handBookTask
{
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import utils.ColorTool;
   
   public class AnniversaryOneHandBookTask
   {
      
      private var m_content:MovieClip;
      
      private var m_data:AnniversaryHandBookTaskData;
      
      private var m_btnBackGround:SimpleButton;
      
      private var m_mcIconHolder:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_mcReward:MovieClip;
      
      public function AnniversaryOneHandBookTask(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_btnBackGround = m_content["fla_btnBackGround"] as SimpleButton;
         m_btnBackGround.addEventListener("click",onClickIcon);
         m_mcIconHolder = m_content["fla_mcSoulHolder"] as MovieClip;
         m_soulAvatar = new ResetBitmap();
         m_mcIconHolder.addChild(m_soulAvatar);
         m_mcIconHolder.mouseEnabled = false;
         m_mcIconHolder.mouseChildren = false;
         m_mcReward = m_content["fla_mcReward"] as MovieClip;
         m_mcReward.mouseEnabled = false;
         m_mcReward.mouseChildren = false;
      }
      
      private function onClickIcon(param1:MouseEvent) : void
      {
         if(m_data)
         {
            AnniversaryHandBookControl.getInstance().chooseOneTask(m_data.taskId);
         }
      }
      
      public function setData(param1:AnniversaryHandBookTaskData) : void
      {
         if(param1)
         {
            m_soulAvatar.getBitmapDataByStr(param1.avatarName);
         }
         else
         {
            m_soulAvatar.bitmapData = null;
         }
         resetData(param1);
      }
      
      public function resetData(param1:AnniversaryHandBookTaskData) : void
      {
         m_data = param1;
         if(param1)
         {
            switch(param1.subTask.state - 1)
            {
               case 0:
                  m_mcIconHolder.filters = [];
                  m_mcReward.visible = true;
                  break;
               case 1:
                  m_mcIconHolder.filters = [];
                  m_mcReward.visible = false;
                  break;
               default:
                  m_mcIconHolder.filters = ColorTool.FILTER_GREY_COLOR;
                  m_mcReward.visible = false;
            }
         }
         else
         {
            m_mcIconHolder.filters = ColorTool.FILTER_GREY_COLOR;
            m_mcReward.visible = false;
         }
      }
   }
}

