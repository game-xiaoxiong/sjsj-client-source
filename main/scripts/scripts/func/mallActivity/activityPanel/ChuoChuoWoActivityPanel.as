package func.mallActivity.activityPanel
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mallActivity.IMallActivityPanel;
   import func.mallActivity.MallMainViewControl;
   import ui.commonComponent.CommonMouseZoom;
   
   public class ChuoChuoWoActivityPanel implements IMallActivityPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_mcTouxiang:MovieClip;
      
      private var m_txtLeaveTime:TextField;
      
      private var m_mcGun:MovieClip;
      
      private var m_mouseZoom:CommonMouseZoom;
      
      private var m_visible:Boolean;
      
      public function ChuoChuoWoActivityPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_mcTouxiang = m_content["fla_touXiang"];
         m_txtLeaveTime = m_content["fla_leaveScrachTimes_txt"];
         m_txtLeaveTime.mouseEnabled = false;
         m_mcGun = Global.g_ResourcesManager.getResForDisObj("Fla_ChuoChuoGun_Mall") as MovieClip;
         m_mcGun.gotoAndStop(1);
         m_mouseZoom = new CommonMouseZoom(m_mcTouxiang,m_mcGun,false);
         m_mcTouxiang.addEventListener("click",onMouseClick);
         m_mcTouxiang.addEventListener("mouseDown",onMouseDown);
         m_mcTouxiang.addEventListener("mouseUp",onMouseUp);
      }
      
      protected function onMouseUp(param1:MouseEvent) : void
      {
         m_mcGun.gotoAndStop(1);
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         m_mcGun.gotoAndStop(2);
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_visible = param1;
         m_content.visible = param1;
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().closeMallMainView();
      }
      
      public function refresh() : void
      {
         if(!this.m_content.visible)
         {
            return;
         }
      }
   }
}

