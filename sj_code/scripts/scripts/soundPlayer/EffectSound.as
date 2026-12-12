package soundPlayer
{
   import cfg.Global;
   import control.load.IProxyMsg;
   import control.load.IResetResource;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   
   public class EffectSound extends EventDispatcher implements IResetResource
   {
      
      private var m_sound:Sound;
      
      private var m_backgroundMusic:SoundChannel;
      
      private var m_name:String;
      
      private var m_volume:Number;
      
      private var m_loop:int;
      
      public function EffectSound()
      {
         super();
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         this.playSound(this.m_name,this.m_loop,this.m_volume);
      }
      
      public function playSound(param1:String, param2:int, param3:Number) : void
      {
         var _loc4_:SoundTransform = null;
         this.m_name = param1;
         this.m_loop = param2;
         this.m_volume = param3;
         this.m_sound = Global.g_ResourcesManager.getSound(param1,this);
         if(Boolean(this.m_sound))
         {
            this.m_backgroundMusic = this.m_sound.play(0,param2);
            if(Boolean(this.m_backgroundMusic))
            {
               _loc4_ = this.m_backgroundMusic.soundTransform;
               _loc4_.volume = param3;
               this.m_backgroundMusic.soundTransform = _loc4_;
               this.m_backgroundMusic.addEventListener(Event.SOUND_COMPLETE,this.stopMusic);
            }
            else
            {
               EffectSoundControl.getInstance().recycle(this);
            }
         }
         else
         {
            EffectSoundControl.getInstance().recycle(this);
         }
      }
      
      public function setVolume(param1:Number = 0.05) : void
      {
         var _loc2_:SoundTransform = null;
         if(Boolean(this.m_backgroundMusic))
         {
            _loc2_ = this.m_backgroundMusic.soundTransform;
            _loc2_.volume = param1;
            this.m_backgroundMusic.soundTransform = _loc2_;
         }
      }
      
      public function stopMusic(param1:Event) : void
      {
         if(param1 == null && Boolean(this.m_backgroundMusic))
         {
            this.m_backgroundMusic.stop();
         }
         if(Boolean(this.m_backgroundMusic) && this.m_backgroundMusic.hasEventListener(Event.SOUND_COMPLETE))
         {
            this.m_backgroundMusic.removeEventListener(Event.SOUND_COMPLETE,this.stopMusic);
         }
         EffectSoundControl.getInstance().recycle(this);
      }
   }
}

