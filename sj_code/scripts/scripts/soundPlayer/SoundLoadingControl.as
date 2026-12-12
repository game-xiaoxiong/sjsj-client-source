package soundPlayer
{
   import control.load.msg.ProxyMsgLocalSound;
   import event.LocalEvent;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.media.Sound;
   import flash.net.FileFilter;
   import flash.net.FileReference;
   import flash.net.URLRequest;
   
   public class SoundLoadingControl
   {
      
      private static var g_instance:SoundLoadingControl;
      
      public function SoundLoadingControl()
      {
         super();
      }
      
      public static function getInstance() : SoundLoadingControl
      {
         if(!g_instance)
         {
            g_instance = new SoundLoadingControl();
         }
         return g_instance;
      }
      
      public function browseFile() : void
      {
         var _loc1_:FileReference = new FileReference();
         _loc1_.addEventListener(Event.SELECT,this.selectHandler);
         var _loc2_:FileFilter = new FileFilter("Sound: (*.mp3)","*.mp3");
         _loc1_.browse([_loc2_]);
      }
      
      public function selectHandler(param1:Event) : void
      {
         var _loc2_:FileReference = param1.target as FileReference;
         _loc2_.removeEventListener(Event.SELECT,this.selectHandler);
         var _loc3_:Sound = new Sound();
         _loc3_.addEventListener(Event.COMPLETE,this.onLoadComplete);
         _loc3_.addEventListener(IOErrorEvent.IO_ERROR,this.onIOError);
         _loc3_.load(new URLRequest("C:/sj_games/resource/sound/" + _loc2_.name));
      }
      
      private function onLoadComplete(param1:Event) : void
      {
         var _loc2_:Sound = param1.target as Sound;
         var _loc3_:ProxyMsgLocalSound = new ProxyMsgLocalSound();
         _loc3_.name = _loc2_.url;
         _loc3_.param = _loc3_.name;
         _loc3_.complete(_loc2_);
         var _loc4_:LocalSound = new LocalSound();
         _loc4_.playSound(_loc2_.url,1,1);
      }
      
      private function onIOError(param1:LocalEvent) : void
      {
      }
   }
}

