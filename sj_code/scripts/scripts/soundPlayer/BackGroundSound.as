package soundPlayer
{
   import cfg.staticCFG;
   import flash.events.EventDispatcher;
   import utils.StringUtil;
   
   public class BackGroundSound extends EventDispatcher
   {
      
      private static var m_instance:BackGroundSound;
      
      private var m_bgVolume:Number;
      
      private var m_musicGroup:BackGroundMusicGroup;
      
      private var m_musicList:Array;
      
      private var m_currentMusic:Array;
      
      private var m_isOpen:Boolean;
      
      private var m_arrPanelMusicList:Object;
      
      public function BackGroundSound()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例出错");
         }
         this.init();
      }
      
      public static function getInstance() : BackGroundSound
      {
         if(!m_instance)
         {
            m_instance = new BackGroundSound();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         this.m_bgVolume = 1;
         this.m_isOpen = true;
         this.m_musicList = new Array();
         this.m_arrPanelMusicList = new Object();
      }
      
      public function openOrCloseMusic(param1:Boolean) : void
      {
         if(this.m_isOpen == param1)
         {
            return;
         }
         this.m_isOpen = param1;
         if(Boolean(this.m_musicGroup))
         {
            this.m_musicGroup.isPlay = this.m_isOpen;
         }
      }
      
      public function playMusic(param1:String) : void
      {
         if(!this.m_musicGroup)
         {
            this.m_musicGroup = new BackGroundMusicGroup();
            this.m_musicGroup.isPlay = this.m_isOpen;
         }
         else
         {
            this.m_musicGroup.stopPlay();
         }
         var _loc2_:Array = StringUtil.extractStringToArray(param1);
         this.m_musicGroup.playBackGoundMusic(_loc2_);
         this.m_musicList.push(param1);
         this.hasPanelMusic();
      }
      
      public function stopMusic(param1:String) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         _loc2_ = this.m_musicList.length - 1;
         while(_loc2_ >= 0)
         {
            if(this.m_musicList[_loc2_] == param1)
            {
               this.m_musicList.splice(_loc2_,1);
               break;
            }
            _loc2_--;
         }
         if(this.m_musicList.length != 0)
         {
            _loc3_ = StringUtil.extractStringToArray(this.m_musicList[this.m_musicList.length - 1]);
            this.m_musicGroup.playBackGoundMusic(_loc3_);
         }
      }
      
      public function stopAllMusic() : void
      {
      }
      
      public function setBGVolume(param1:Number) : void
      {
         if(this.m_bgVolume == param1)
         {
            return;
         }
      }
      
      public function destroy() : void
      {
      }
      
      public function playPanelMusic(param1:String) : void
      {
         var _loc4_:Array = null;
         if(!this.m_musicGroup)
         {
            this.m_musicGroup = new BackGroundMusicGroup();
            this.m_musicGroup.isPlay = this.m_isOpen;
         }
         else
         {
            this.m_musicGroup.stopPlay();
         }
         var _loc2_:int = int(staticCFG.currentFightArea);
         if(this.m_arrPanelMusicList.hasOwnProperty(_loc2_))
         {
            this.m_arrPanelMusicList[_loc2_].push(param1);
         }
         else
         {
            _loc4_ = new Array();
            _loc4_.push(param1);
            this.m_arrPanelMusicList[_loc2_] = _loc4_;
         }
         var _loc3_:Array = StringUtil.extractStringToArray(param1);
         this.m_musicGroup.playBackGoundMusic(_loc3_);
      }
      
      private function hasPanelMusic() : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc1_:int = int(staticCFG.currentFightArea);
         if(this.m_arrPanelMusicList.hasOwnProperty(_loc1_))
         {
            _loc3_ = this.m_arrPanelMusicList[_loc1_];
            if(_loc3_.length > 0)
            {
               _loc2_ = _loc3_[_loc3_.length - 1];
            }
         }
         if(_loc2_ != null && _loc2_ != "")
         {
            if(!this.m_musicGroup)
            {
               this.m_musicGroup = new BackGroundMusicGroup();
               this.m_musicGroup.isPlay = this.m_isOpen;
            }
            else
            {
               this.m_musicGroup.stopPlay();
            }
            _loc4_ = StringUtil.extractStringToArray(_loc2_);
            this.m_musicGroup.playBackGoundMusic(_loc4_);
         }
      }
      
      public function stopPanelMusic(param1:String) : void
      {
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:int = int(staticCFG.currentFightArea);
         if(this.m_arrPanelMusicList.hasOwnProperty(_loc3_))
         {
            _loc4_ = this.m_arrPanelMusicList[_loc3_];
            _loc2_ = _loc4_.length - 1;
            while(_loc2_ >= 0)
            {
               if(_loc4_[_loc2_] == param1)
               {
                  _loc4_.splice(_loc2_,1);
                  break;
               }
               _loc2_--;
            }
            if(_loc4_.length != 0)
            {
               _loc5_ = StringUtil.extractStringToArray(_loc4_[_loc4_.length - 1]);
               this.m_musicGroup.playBackGoundMusic(_loc5_);
            }
            else
            {
               this.stopMusic("");
            }
            return;
         }
      }
      
      public function stopAllPanelMusic() : void
      {
         var _loc1_:int = 0;
         _loc1_ = this.m_arrPanelMusicList.length - 1;
         while(_loc1_ >= 0)
         {
            this.m_arrPanelMusicList.splice(_loc1_,1);
            _loc1_--;
         }
      }
   }
}

