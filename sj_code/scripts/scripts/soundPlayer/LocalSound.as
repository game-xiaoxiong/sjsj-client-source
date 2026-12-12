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
   
   public class LocalSound extends EventDispatcher implements IResetResource
   {
      
      private var m_sound:Sound;
      
      private var m_channel:SoundChannel;
      
      private var m_name:String;
      
      private var m_volume:Number;
      
      private var m_loop:int;
      
      public function LocalSound()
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
         this.m_sound = Global.g_ResourcesManager.getLocalResource(param1,this);
         if(Boolean(this.m_sound))
         {
            this.m_channel = this.m_sound.play(0,param2);
            if(Boolean(this.m_channel))
            {
               _loc4_ = this.m_channel.soundTransform;
               _loc4_.volume = param3;
               this.m_channel.soundTransform = _loc4_;
               this.m_channel.addEventListener(Event.SOUND_COMPLETE,this.stopMusic);
            }
         }
      }
      
      public function setVolume(param1:Number = 0.05) : void
      {
         var _loc2_:SoundTransform = null;
         if(Boolean(this.m_channel))
         {
            _loc2_ = this.m_channel.soundTransform;
            _loc2_.volume = param1;
            this.m_channel.soundTransform = _loc2_;
         }
      }
      
      public function stopMusic(param1:Event) : void
      {
         if(param1 == null && Boolean(this.m_channel))
         {
            this.m_channel.stop();
         }
         if(Boolean(this.m_channel) && this.m_channel.hasEventListener(Event.SOUND_COMPLETE))
         {
            this.m_channel.removeEventListener(Event.SOUND_COMPLETE,this.stopMusic);
         }
      }
   }
}

