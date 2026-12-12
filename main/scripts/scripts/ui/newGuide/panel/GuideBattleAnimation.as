package ui.newGuide.panel
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.Event;
   import utils.DisplayTool;
   import wx.core.UIComponent;
   
   public class GuideBattleAnimation extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      public function GuideBattleAnimation()
      {
         super();
         initName();
         this.addChild(this.m_content);
         this.closeByEsc = false;
      }
      
      private function initName() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_BattleAnimation_Mc") as MovieClip;
      }
      
      override public function show() : void
      {
         super.show();
         m_content.gotoAndPlay(1);
         m_content.addFrameScript(m_content.totalFrames - 1,onPlayOver);
      }
      
      private function onPlayOver() : void
      {
         this.over();
      }
      
      private function over() : void
      {
         DisplayTool.stopMovieClip(this.m_content);
         this.hide();
         this.dispatchEvent(new Event("complete"));
      }
   }
}

