package ui.drums
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.ui.Keyboard;
   import soundPlayer.EffectSoundControl;
   import soundPlayer.SoundTypeConfig;
   import uiComponent.movieClip.F_movieClip;
   
   public class AbsDrums extends F_movieClip
   {
      
      public static var PlayDrums:String = "PlayDrums";
      
      private var m_preFrame:int;
      
      private var m_clickCount:int;
      
      private var m_count:int;
      
      public function AbsDrums(param1:MovieClip)
      {
         super(param1);
         this.initEvent();
      }
      
      private function initEvent() : void
      {
         addFrameScript(12,this.onPlayTheDrums);
         addFrameScript(25,this.onPlayTheDrums);
         addFrameScript(8,this.onPlayMusic);
         addFrameScript(21,this.onPlayMusic);
      }
      
      public function openInit() : void
      {
         this.m_clickCount = 0;
         rate = 0;
         m_isPlay = true;
         Global.g_Stage.addEventListener(KeyboardEvent.KEY_UP,this.onKeyDown);
      }
      
      private function onMouseClickDrums(param1:Event = null) : void
      {
         ++this.m_clickCount;
         if(this.m_clickCount > 13)
         {
            this.m_clickCount = 13;
         }
         rate = 29 * this.m_clickCount;
         if(m_isPlay == true)
         {
            play();
         }
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
         if(param1.keyCode != Keyboard.SPACE)
         {
            return;
         }
         this.onMouseClickDrums();
      }
      
      private function onPlayTheDrums() : void
      {
         --this.m_clickCount;
         ++this.m_count;
         rate = 29 * this.m_clickCount;
         if(this.m_clickCount < 0)
         {
            this.m_clickCount = 0;
            rate = 0;
         }
         this.handlerCount();
      }
      
      private function onPlayMusic() : void
      {
         EffectSoundControl.getInstance().addEffectSound("PlayDrums",SoundTypeConfig.ACT_SOUND);
      }
      
      override public function refresh(param1:int) : void
      {
         super.refresh(param1);
      }
      
      private function handlerCount() : void
      {
         dispatchEvent(new Event(PlayDrums));
      }
      
      override public function destroy() : void
      {
         super.destroy();
         stop();
         Global.g_Stage.removeEventListener(KeyboardEvent.KEY_UP,this.onKeyDown);
      }
   }
}

