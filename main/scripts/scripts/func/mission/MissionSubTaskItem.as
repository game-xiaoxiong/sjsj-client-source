package func.mission
{
   import control.load.ResetBitmap;
   import data.newTask.NewSubTaskData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class MissionSubTaskItem
   {
      
      private var m_content:MovieClip;
      
      private var m_btnQianWang1:F_button;
      
      private var m_txtShu:F_label;
      
      private var m_txtWenZi:F_label;
      
      private var m_tempData:NewSubTaskData;
      
      private var m_taskId:int;
      
      private var m_mcSubTaskIcon:MovieClip;
      
      private var m_resetBitmap:ResetBitmap;
      
      private var m_origionY:Number;
      
      public function MissionSubTaskItem(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_btnQianWang1 = new F_button(m_content["fla_btnQianWang1"] as SimpleButton);
         m_btnQianWang1.visible = false;
         m_txtShu = new F_label(m_content["fla_txtShu"] as TextField);
         m_txtWenZi = new F_label(m_content["fla_txtWenZi"] as TextField);
         m_mcSubTaskIcon = m_content["fla_mcSubTaskIcon"] as MovieClip;
         m_resetBitmap = new ResetBitmap();
         m_mcSubTaskIcon.addChild(m_resetBitmap);
         m_origionY = m_txtShu.y;
         m_btnQianWang1.addEventListener("click",onClick);
      }
      
      public function showData(param1:NewSubTaskData, param2:int) : void
      {
         m_taskId = param2;
         m_tempData = param1;
         this.m_txtWenZi.text = param1.describe;
         var _loc3_:int = param1.progress;
         if(_loc3_ > param1.totalProgress)
         {
            _loc3_ = param1.totalProgress;
         }
         this.m_txtShu.text = _loc3_ + "/" + param1.totalProgress;
         this.visible = true;
         switch(m_tempData.type)
         {
            case 0:
               this.m_txtShu.visible = true;
               m_btnQianWang1.visible = false;
               this.m_txtShu.y = this.m_origionY + 15;
               break;
            default:
               this.m_txtShu.visible = false;
               this.m_txtShu.y = this.m_origionY;
               m_btnQianWang1.visible = true;
         }
         if(param1.iconPic && param1.iconPic != "")
         {
            m_resetBitmap.getBitmapDataByStr(param1.iconPic);
         }
         else
         {
            m_resetBitmap.getBitmapDataByStr("icon_0");
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(MissionModule.getInstance().missionJumpModule(this.m_tempData,this.m_taskId))
         {
            MissionModule.getInstance().closeTaskInfo();
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

