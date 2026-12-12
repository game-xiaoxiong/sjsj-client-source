package func.mission.gradualTask
{
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import func.mission.MissionData;
   import func.mission.MissionModule;
   import uiComponent.text.F_label;
   
   public class GradualTaskItem
   {
      
      private var m_content:MovieClip;
      
      private var m_data:MissionData;
      
      private var m_bitmapFunc:ResetBitmap;
      
      private var m_txtDescribe:F_label;
      
      public function GradualTaskItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_content.buttonMode = true;
         m_content.addEventListener("click",onJumpToModule);
         m_txtDescribe = new F_label(m_content["fla_txtDescribe"] as TextField);
         var _loc1_:TextFormat = m_txtDescribe.textField.defaultTextFormat;
         _loc1_.underline = true;
         _loc1_.bold = true;
         m_txtDescribe.textField.defaultTextFormat = _loc1_;
         m_bitmapFunc = new ResetBitmap();
         (m_content["fla_mcIconHolder"] as MovieClip).addChild(m_bitmapFunc);
      }
      
      private function onJumpToModule(param1:MouseEvent) : void
      {
         if(!m_data)
         {
            return;
         }
         MissionModule.getInstance().showTaskInfo(m_data.taskId);
      }
      
      public function set data(param1:MissionData) : void
      {
         m_data = param1;
         if(param1)
         {
            m_content.visible = true;
            if(param1.headPic == "")
            {
               m_bitmapFunc.getBitmapDataByStr("Fla_ZhaoYun_Png");
            }
            else
            {
               m_bitmapFunc.getBitmapDataByStr(param1.headPic);
            }
            m_txtDescribe.text = param1.taskName;
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

