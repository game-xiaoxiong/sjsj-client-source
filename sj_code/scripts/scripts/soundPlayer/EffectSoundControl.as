package soundPlayer
{
   import animation.ITween;
   import control.TweenControl;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   
   public class EffectSoundControl extends EventDispatcher implements ITween
   {
      
      private static var m_instance:EffectSoundControl;
      
      private const m_maxNum:int = 3;
      
      private var m_globalVolume:Number;
      
      private var m_normal:Array;
      
      private var m_baTi:Array;
      
      private var m_sounds:Array;
      
      private var m_playing:Array;
      
      private var m_volume:Number;
      
      private var m_open:Boolean;
      
      private var m_soundNum:int;
      
      private var m_soundCDDic:Dictionary;
      
      private var m_cd:int;
      
      public function EffectSoundControl()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : EffectSoundControl
      {
         if(!m_instance)
         {
            m_instance = new EffectSoundControl();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         this.m_soundNum = 0;
         this.m_sounds = [];
         this.m_normal = [];
         this.m_baTi = [];
         this.m_playing = [];
         this.m_globalVolume = 0.5;
         this.m_open = true;
         this.m_cd = 30;
         this.m_soundCDDic = new Dictionary();
         TweenControl.getInstance().addTween(this);
      }
      
      public function addNormalHit() : void
      {
         var _loc1_:int = 0;
         if(this.m_normal.length >= 3 && this.m_normal.length < 25)
         {
            (this.m_normal[this.m_normal.length - 3] as EffectSound).setVolume(0.5 * this.m_globalVolume);
            if(this.m_normal.length >= 12)
            {
               (this.m_normal[this.m_normal.length - 12] as EffectSound).setVolume(0.3 * this.m_globalVolume);
            }
         }
         else if(this.m_normal.length >= 25)
         {
            (this.m_normal[0] as EffectSound).stopMusic(null);
         }
         this.addEffectSound("Hit_Normal",SoundTypeConfig.HIT_NORMAL);
      }
      
      public function addBaTiHit() : void
      {
         if(this.m_baTi.length >= 3)
         {
            (this.m_baTi[0] as EffectSound).stopMusic(null);
         }
         this.addEffectSound("Hit_BaTi",SoundTypeConfig.HIT_BATI);
      }
      
      public function openOrCloseMusic(param1:Boolean) : void
      {
         this.m_open = param1;
      }
      
      public function addEffectSound(param1:String, param2:int = 0, param3:int = 1) : EffectSound
      {
         var _loc4_:int = 0;
         var _loc5_:EffectSound = null;
         if(this.m_open == false || param1 == "")
         {
            return null;
         }
         if(Boolean(this.m_soundCDDic[param1]))
         {
            return null;
         }
         this.m_soundCDDic[param1] = this.m_cd;
         _loc4_ = this.m_soundNum - this.m_sounds.length;
         if(_loc4_ > 5)
         {
            _loc4_ = 5;
         }
         else if(_loc4_ < 0)
         {
            _loc4_ = 0;
         }
         this.m_volume = this.m_globalVolume * (0.48 + 0.8 / (_loc4_ * 2 + 2));
         if(this.m_sounds.length == 0)
         {
            ++this.m_soundNum;
            _loc5_ = new EffectSound();
         }
         else
         {
            _loc5_ = this.m_sounds.pop();
         }
         switch(param2)
         {
            case SoundTypeConfig.HIT_NORMAL:
               this.m_normal.push(_loc5_);
               break;
            case SoundTypeConfig.HIT_BATI:
               this.m_baTi.push(_loc5_);
               break;
            case SoundTypeConfig.ACT_SOUND:
         }
         _loc5_.playSound(param1,param3,this.m_volume);
         return _loc5_;
      }
      
      public function recycle(param1:EffectSound) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_normal.length)
         {
            if(this.m_normal[_loc2_] == param1)
            {
               this.m_normal.splice(param1,1);
               break;
            }
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.m_baTi.length)
         {
            if(this.m_baTi[_loc2_] == param1)
            {
               this.m_baTi.splice(param1,1);
               break;
            }
            _loc2_++;
         }
         this.m_sounds.push(param1);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         for(_loc2_ in this.m_soundCDDic)
         {
            _loc3_ = int(this.m_soundCDDic[_loc2_]);
            _loc3_ -= param1;
            this.m_soundCDDic[_loc2_] = _loc3_;
            if(_loc3_ < 0)
            {
               delete this.m_soundCDDic[_loc2_];
            }
         }
      }
      
      public function destroy() : void
      {
      }
   }
}

