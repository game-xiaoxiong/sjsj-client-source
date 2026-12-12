package func.tenguCity.ui
{
   import control.TimeManage;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.tenguCity.TenguCityModule;
   import func.tenguCity.data.TenguCityConfigData;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import utils.ColorTool;
   import utils.DisplayTool;
   
   public class TenguBuildingUI
   {
      
      public static const STATUS_RECOVER:int = 5;
      
      public static const STATUS_NEXT:int = 4;
      
      public static const STATUS_CAPTURE:int = 3;
      
      public static const STATUS_ATTACKING:int = 2;
      
      public static const STATUS_WAIT:int = 1;
      
      private var m_content:MovieClip;
      
      private var m_mcFire:MovieClip;
      
      private var m_mcProgressBar:MovieClip;
      
      private var m_mcAttacking:MovieClip;
      
      private var m_mcMainPart:MovieClip;
      
      private var m_status:int = 0;
      
      private var m_index:int;
      
      private var m_mcCapture:MovieClip;
      
      private var m_progressBlockX:int;
      
      private var m_ProgressBlockY:int;
      
      private var m_mcProgressBlock:MovieClip;
      
      public function TenguBuildingUI(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_mcFire = m_content["fla_mcFire"];
         m_mcAttacking = m_content["fla_mcAttacking"];
         m_mcProgressBar = m_content["fla_mcProgressBar"];
         m_mcProgressBar.visible = false;
         m_mcMainPart = m_content["fla_mcClick"];
         m_mcProgressBlock = m_mcProgressBar["fla_mcProgressBlock"];
         m_mcCapture = m_content["fla_mcCapture"];
         m_progressBlockX = m_mcProgressBlock.x;
         m_content.addEventListener("click",onBuildingClick);
      }
      
      public function get content() : MovieClip
      {
         return m_content;
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      protected function onBuildingClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         switch(m_status - 1)
         {
            case 0:
               PromptControl.getInstance().debugText("乖乖，前面还没打呢");
               break;
            case 1:
               AdventureMapContorl.getInstance().openToPass(TenguCityModule.getInstance().tenguCityData.passId);
               break;
            case 2:
               PromptControl.getInstance().debugText("已攻陷");
               break;
            case 3:
               _loc3_ = TenguCityModule.getInstance().tenguCityData.nextTime;
               _loc4_ = "勇敢的小武将，副本将在\n" + _loc3_ + "开启";
               _loc2_ = new PromptMsgCanCallBack(_loc4_,"提示",3);
               _loc2_.yesLabel = "确定";
               PromptWindowControl.getInstance().prompt(_loc2_);
               PromptControl.getInstance().debugText("未到开启时间");
               break;
            case 4:
               AdventureMapContorl.getInstance().openToPass(TenguCityModule.getInstance().tenguCityData.passId);
         }
      }
      
      public function get status() : int
      {
         return m_status;
      }
      
      private function defaultStatus() : void
      {
         m_mcFire.visible = false;
         m_mcAttacking.visible = false;
         m_content.buttonMode = false;
         m_mcProgressBar.visible = false;
         m_mcCapture.visible = false;
         TimeManage.getInstance().remove(updateProgress);
      }
      
      public function set status(param1:int) : void
      {
         m_status = param1;
         defaultStatus();
         switch(m_status - 1)
         {
            case 0:
               break;
            case 1:
               DisplayTool.playMovieClip(m_mcAttacking);
               m_mcAttacking.visible = true;
               m_mcAttacking.filters = [];
               m_content.buttonMode = true;
               if(TenguCityModule.getInstance().tenguCityData.timeStatus != 3)
               {
                  m_mcFire.visible = true;
                  m_mcProgressBar.visible = true;
                  updateProgress();
                  TimeManage.getInstance().add(60000,updateProgress);
               }
               break;
            case 2:
               m_mcCapture.visible = true;
               break;
            case 3:
               m_content.buttonMode = true;
               m_mcAttacking.visible = true;
               DisplayTool.stopMovieClip(m_mcAttacking);
               m_mcAttacking.filters = ColorTool.FILTER_GREY_COLOR;
               break;
            case 4:
               m_content.buttonMode = true;
               m_mcAttacking.visible = true;
         }
      }
      
      private function updateProgress() : void
      {
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(m_status == 2)
         {
            _loc5_ = TenguCityModule.getInstance().tenguCityData.progressId;
            _loc1_ = TenguCityConfigData.getInstance().getProgressDicById(_loc5_).startProgress;
            _loc4_ = TenguCityConfigData.getInstance().getProgressDicById(_loc5_).endProgress;
            _loc2_ = TenguCityModule.getInstance().tenguCityData.progressValue;
            _loc3_ = 92 * (_loc2_ - _loc1_) / (_loc4_ - _loc1_);
            m_mcProgressBlock.x = m_progressBlockX + _loc3_;
         }
      }
   }
}

