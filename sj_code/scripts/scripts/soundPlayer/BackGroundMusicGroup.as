package soundPlayer
{
   import animation.ITween;
   import cfg.Global;
   import control.TimeManage;
   import control.TweenControl;
   import control.load.IProxyMsg;
   import control.load.IResetResource;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   
   public class BackGroundMusicGroup extends EventDispatcher implements ITween, IResetResource
   {
      
      private var m_preLoad:Array;
      
      private var m_resGroup:Array;
      
      private var m_sound:Sound;
      
      private var m_currSound:String;
      
      private var m_loadSound:String;
      
      private var m_open:Boolean;
      
      private var m_isPlay:Boolean;
      
      private var m_delayTime:int;
      
      private var m_musicChannel:SoundChannel;
      
      private var m_orgVolume:Number;
      
      private var m_toVolume:Number;
      
      private var m_volumeStep:Number;
      
      private var m_bgVolume:Number;
      
      private var m_len:int;
      
      private var m_complete:Boolean;
      
      public function BackGroundMusicGroup()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.m_complete = true;
         this.m_open = true;
         this.m_isPlay = false;
         this.m_bgVolume = 0.38;
         this.m_volumeStep = 0.015;
         this.m_delayTime = 100;
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         if(!this.m_sound)
         {
            this.m_sound = Global.g_ResourcesManager.getSound(this.m_loadSound,this);
            if(Boolean(this.m_sound))
            {
               this.startPlay();
            }
         }
         this.loadNextSound();
      }
      
      private function loadNextSound() : void
      {
         if(this.m_preLoad.indexOf(this.m_loadSound) != -1)
         {
            this.m_preLoad.splice(this.m_preLoad.indexOf(this.m_loadSound),1);
            this.m_resGroup.push(this.m_loadSound);
         }
         if(this.m_preLoad.length > 0)
         {
            this.m_loadSound = this.m_preLoad[int(this.m_preLoad.length * Math.random())];
            this.m_sound = Global.g_ResourcesManager.getSound(this.m_loadSound,this);
            if(Boolean(this.m_sound))
            {
               this.loadNextSound();
            }
         }
      }
      
      public function set isPlay(param1:Boolean) : void
      {
         this.m_isPlay = param1;
         if(this.m_isPlay && Boolean(this.m_sound))
         {
            this.startPlay();
         }
         else if(this.m_isPlay == false)
         {
            this.stopPlay();
         }
      }
      
      public function playBackGoundMusic(param1:Array, param2:int = 1800) : void
      {
         if(Boolean(this.m_musicChannel))
         {
            this.m_musicChannel.removeEventListener(Event.SOUND_COMPLETE,this.onMusicCompleted);
            this.m_musicChannel.stop();
         }
         this.m_preLoad = param1;
         this.m_resGroup = new Array();
         this.m_loadSound = param1[int(param1.length * Math.random())];
         this.m_currSound = this.m_loadSound;
         this.m_sound = Global.g_ResourcesManager.getSound(this.m_loadSound,this);
         if(Boolean(this.m_sound))
         {
            this.startPlay();
            this.loadNextSound();
         }
      }
      
      private function startPlay() : void
      {
         if(this.m_isPlay == false)
         {
            return;
         }
         this.playCurrentMusic();
         this.setVolume(0.1,0);
         this.setVolume(this.m_bgVolume);
      }
      
      private function playCurrentMusic() : void
      {
         if(this.m_isPlay == false)
         {
            return;
         }
         if(!this.m_sound)
         {
            return;
         }
         if(Boolean(this.m_musicChannel))
         {
            this.m_musicChannel.removeEventListener(Event.SOUND_COMPLETE,this.onMusicCompleted);
            this.m_musicChannel.stop();
         }
         this.m_musicChannel = this.m_sound.play(0,1);
         if(!this.m_musicChannel)
         {
            TimeManage.getInstance().add(this.m_delayTime,this.startPlay);
            return;
         }
         this.m_musicChannel.addEventListener(Event.SOUND_COMPLETE,this.onMusicCompleted);
         this.setVolume(this.m_bgVolume,0);
      }
      
      private function onMusicCompleted(param1:Event) : void
      {
         this.m_musicChannel.removeEventListener(Event.SOUND_COMPLETE,this.onMusicCompleted);
         this.playNextSound();
      }
      
      private function playNextSound() : void
      {
         if(this.m_resGroup.length == 0)
         {
            return;
         }
         this.m_currSound = this.m_resGroup[int(this.m_resGroup.length * Math.random())];
         this.m_sound = Global.g_ResourcesManager.getSound(this.m_currSound);
         if(!this.m_sound)
         {
            throw Error("居然没有~~太坑爹了");
         }
         this.playCurrentMusic();
      }
      
      public function stopPlay() : void
      {
         TweenControl.getInstance().removeTween(this);
         if(!this.m_musicChannel)
         {
            return;
         }
         this.m_musicChannel.removeEventListener(Event.SOUND_COMPLETE,this.onMusicCompleted);
         this.m_musicChannel.soundTransform.volume = 0;
         this.m_musicChannel.stop();
         this.setCompleted();
      }
      
      private function setVolume(param1:Number, param2:Number = 1800) : void
      {
         var _loc3_:SoundTransform = null;
         if(!this.m_musicChannel)
         {
            return;
         }
         _loc3_ = this.m_musicChannel.soundTransform;
         if(param2 == 0)
         {
            _loc3_.volume = param1;
            this.m_musicChannel.soundTransform = _loc3_;
            this.setCompleted();
         }
         else
         {
            this.m_orgVolume = this.m_musicChannel.soundTransform.volume;
            this.m_toVolume = param1;
            this.m_complete = false;
            TweenControl.getInstance().addTween(this);
         }
      }
      
      public function get complete() : Boolean
      {
         return this.m_complete;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:SoundTransform = null;
         if(this.m_complete == true || !this.m_musicChannel)
         {
            this.setCompleted();
         }
         _loc2_ = this.m_musicChannel.soundTransform;
         if(this.m_toVolume - _loc2_.volume >= this.m_volumeStep)
         {
            _loc2_.volume += this.m_volumeStep;
         }
         else if(_loc2_.volume - this.m_toVolume >= this.m_volumeStep)
         {
            _loc2_.volume -= this.m_volumeStep;
         }
         else
         {
            _loc2_.volume = this.m_toVolume;
         }
         this.m_musicChannel.soundTransform = _loc2_;
         if(_loc2_.volume == this.m_toVolume)
         {
            this.setCompleted();
         }
      }
      
      private function setCompleted() : void
      {
         this.m_complete = true;
         TweenControl.getInstance().removeTween(this);
         if(!this.m_musicChannel)
         {
            return;
         }
         if(this.m_musicChannel.soundTransform.volume == 0 && this.m_isPlay == false)
         {
            this.m_musicChannel.stop();
         }
      }
      
      public function destroy() : void
      {
         if(Boolean(this.m_musicChannel))
         {
            this.m_musicChannel.removeEventListener(Event.SOUND_COMPLETE,this.onMusicCompleted);
            this.m_musicChannel.stop();
         }
      }
   }
}

