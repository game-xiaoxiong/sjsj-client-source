package ui.achieve.base
{
   import cfg.Global;
   import control.AchieveAniControl;
   import data.medal.MedalData;
   import data.medal.MedalModel;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Timer;
   import ui.WindowNotClose;
   import uiComponent.text.F_label;
   import utils.DisplayTool;
   
   public class AchieveAni extends WindowNotClose
   {
      
      private var m_panel:MovieClip;
      
      private var m_id:int;
      
      private var m_nameVal:String;
      
      private var m_num:int;
      
      private var m_movie:MovieClip;
      
      private var m_timer:Timer;
      
      private var m_frm:MovieClip;
      
      private var m_frm1:MovieClip;
      
      private var m_name:F_label;
      
      private var m_pnt:F_label;
      
      public function AchieveAni()
      {
         super();
         m_timer = new Timer(1000,1);
      }
      
      public function openInit(param1:int, param2:int) : void
      {
         m_id = param1;
         m_num = param2;
         initUI();
         initListerner();
      }
      
      private function initUI() : void
      {
         m_panel = Global.g_ResourcesManager.getResForDisObj("SJ_getMedal") as MovieClip;
         m_panel.x += 385;
         m_panel.y += 200;
         m_frm = m_panel["fla_mcFrm"]["fla_mcFrm2"];
         m_frm1 = m_panel["fla_mcFrm"];
         m_name = new F_label(m_frm["fla_textName"]);
         m_pnt = new F_label(m_frm["fla_textPnt"]);
         var _loc2_:String = "最爱神将Lv1";
         var _loc1_:MedalData = MedalModel.getInstance().getMed(m_id);
         if(_loc1_ != null)
         {
            m_nameVal = MedalModel.getInstance().getMed(m_id).name;
         }
         else
         {
            m_nameVal = _loc2_;
         }
         m_name.text = m_nameVal;
         m_pnt.text = m_num.toString();
         updateIcons();
         addElement(m_panel);
         hideAni();
         m_panel.addEventListener("complete",onClose);
         play();
      }
      
      private function updateIcons() : void
      {
      }
      
      private function initListerner() : void
      {
         m_timer.addEventListener("complete",onClose);
         m_panel.addEventListener("click",onClose);
      }
      
      private function removeListerner() : void
      {
         m_timer.removeEventListener("complete",onClose);
         m_panel.removeEventListener("click",onClose);
      }
      
      private function onClose(param1:Event = null) : void
      {
         hideAni();
         AchieveAniControl.getInstance().closePanel();
      }
      
      private function onCloseBtnClick(param1:MouseEvent) : void
      {
         AchieveAniControl.getInstance().closePanel();
      }
      
      public function hideAni() : void
      {
         m_frm1.gotoAndStop(1);
         m_frm1.visible = false;
      }
      
      public function play() : void
      {
         m_frm1.addFrameScript(m_frm1.totalFrames - 1,onClose);
         m_frm1.gotoAndPlay(1);
         m_frm1.visible = true;
         update();
      }
      
      public function update() : void
      {
         m_name.text = m_nameVal;
         m_pnt.text = m_num.toString();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListerner();
         DisplayTool.stopMovieClip(m_panel);
      }
   }
}

